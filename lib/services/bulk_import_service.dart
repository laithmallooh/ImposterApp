import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/content_repository.dart';
import '../../core/providers/app_providers.dart';

class BulkImportService {
  BulkImportService(this._contentRepository);
  final ContentRepository _contentRepository;

  Future<String?> pickJsonFile() async {
    if (kIsWeb) {
      // For web, we'll need to handle differently
      return null;
    }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null && result.files.single.path != null) {
      return result.files.single.path!;
    }
    return null;
  }

  Future<BulkImportResult> importFromJson(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return BulkImportResult(
          success: false,
          error: 'File not found',
        );
      }

      final content = await file.readAsString(encoding: utf8);
      final jsonData = jsonDecode(content) as Map<String, dynamic>;

      if (!jsonData.containsKey('categories')) {
        return BulkImportResult(
          success: false,
          error: 'Invalid JSON format. Missing "categories" key.',
        );
      }

      final categories = jsonData['categories'] as Map<String, dynamic>;
      int totalCategories = 0;
      int totalWords = 0;
      List<String> errors = [];

      for (final entry in categories.entries) {
        try {
          final categoryName = entry.key.toString().trim();
          if (categoryName.isEmpty) {
            errors.add('Empty category name found');
            continue;
          }

          final wordsData = entry.value;
          List<String> words = [];

          if (wordsData is List) {
            words = wordsData.map((e) => e.toString().trim()).where((w) => w.isNotEmpty).toList();
          } else if (wordsData is Map && wordsData.containsKey('words')) {
            final wordsList = wordsData['words'] as List?;
            if (wordsList != null) {
              words = wordsList.map((e) => e.toString().trim()).where((w) => w.isNotEmpty).toList();
            }
          }

          if (words.isEmpty) {
            errors.add('No valid words found for category: $categoryName');
            continue;
          }

          // Add category
          await _contentRepository.addCategory(
            nameAr: categoryName,
            contentType: 'words',
          );

          // Get the newly created category ID (this is a simplified approach)
          // In a real implementation, you'd want to get the actual ID
          final allCategories = await _contentRepository.getCategories('words');
          final newCategory = allCategories.where((c) => c.nameAr == categoryName).first;

          // Add words
          for (final word in words) {
            await _contentRepository.addWord(
              categoryId: newCategory.id,
              textAr: word,
            );
          }

          totalCategories++;
          totalWords += words.length;

        } catch (e) {
          errors.add('Error processing category "${entry.key}": $e');
        }
      }

      return BulkImportResult(
        success: true,
        categoriesImported: totalCategories,
        wordsImported: totalWords,
        errors: errors,
      );

    } catch (e) {
      return BulkImportResult(
        success: false,
        error: 'Failed to parse JSON file: $e',
      );
    }
  }
}

class BulkImportResult {
  const BulkImportResult({
    required this.success,
    this.categoriesImported = 0,
    this.wordsImported = 0,
    this.error,
    this.errors = const [],
  });

  final bool success;
  final int categoriesImported;
  final int wordsImported;
  final String? error;
  final List<String> errors;

  bool get hasErrors => errors.isNotEmpty;
}

final bulkImportServiceProvider = Provider<BulkImportService>((ref) {
  return BulkImportService(ref.read(contentRepositoryProvider));
});
