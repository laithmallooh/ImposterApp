import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../repositories/content_repository.dart';
import '../../core/providers/app_providers.dart';

class BulkImageImportService {
  BulkImageImportService(this._contentRepository);
  final ContentRepository _contentRepository;

  Future<String?> pickJsonFile() async {
    if (kIsWeb) return null;

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    return result?.files.single.path;
  }

  Future<String?> pickZipFile() async {
    if (kIsWeb) return null;

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip'],
    );

    return result?.files.single.path;
  }

  Future<String?> pickImageFolder() async {
    if (kIsWeb) return null;

    String? selectedDirectory = await FilePicker.platform.getDirectoryPath();
    return selectedDirectory;
  }

  Future<BulkImageImportResult> importImagesFromJson(String jsonPath) async {
    try {
      final file = File(jsonPath);
      if (!await file.exists()) {
        return BulkImageImportResult(
          success: false,
          error: 'JSON file not found',
        );
      }

      final content = await file.readAsString(encoding: utf8);
      final jsonData = jsonDecode(content) as Map<String, dynamic>;

      if (!jsonData.containsKey('image_categories')) {
        return BulkImageImportResult(
          success: false,
          error: 'Invalid JSON format. Missing "image_categories" key.',
        );
      }

      final imageCategories = jsonData['image_categories'] as Map<String, dynamic>;
      int totalCategories = 0;
      int totalImages = 0;
      List<String> errors = [];
      List<String> warnings = [];

      for (final entry in imageCategories.entries) {
        try {
          final categoryName = entry.key.toString().trim();
          if (categoryName.isEmpty) {
            errors.add('Empty category name found');
            continue;
          }

          final categoryData = entry.value as Map<String, dynamic>;
          final folder = categoryData['folder']?.toString() ?? categoryName;
          final imagesData = categoryData['images'] as List<dynamic>?;
          
          if (imagesData == null || imagesData.isEmpty) {
            warnings.add('No images found for category: $categoryName');
            continue;
          }

          // Get the base directory (where JSON file is located)
          final jsonDir = file.parent;
          final imageFolder = Directory(p.join(jsonDir.path, folder));

          // Add image category
          await _contentRepository.addCategory(
            nameAr: categoryName,
            contentType: 'images',
          );

          // Get the newly created category ID
          final allCategories = await _contentRepository.getCategories('images');
          final newCategory = allCategories.where((c) => c.nameAr == categoryName).first;

          // Process each image
          for (final imageData in imagesData) {
            final imageName = imageData.toString().trim();
            if (imageName.isEmpty) continue;

            final imagePath = p.join(imageFolder.path, imageName);
            final imageFile = File(imagePath);

            if (!await imageFile.exists()) {
              errors.add('Image file not found: $imagePath');
              continue;
            }

            // Validate image
            final validation = _validateImage(imageFile);
            if (!validation.isValid) {
              errors.add('Invalid image $imageName: ${validation.error}');
              continue;
            }

            if (validation.hasWarning) {
              warnings.add('Image $imageName: ${validation.warning}');
            }

            // Add image to database
            await _contentRepository.addImage(
              categoryId: newCategory.id,
              localPath: imagePath,
            );

            totalImages++;
          }

          totalCategories++;

        } catch (e) {
          errors.add('Error processing image category "${entry.key}": $e');
        }
      }

      return BulkImageImportResult(
        success: true,
        categoriesImported: totalCategories,
        imagesImported: totalImages,
        errors: errors,
        warnings: warnings,
      );

    } catch (e) {
      return BulkImageImportResult(
        success: false,
        error: 'Failed to process JSON file: $e',
      );
    }
  }

  Future<BulkImageImportResult> importImagesFromFolder(String folderPath) async {
    try {
      final folder = Directory(folderPath);
      if (!await folder.exists()) {
        return BulkImageImportResult(
          success: false,
          error: 'Folder not found',
        );
      }

      int totalCategories = 0;
      int totalImages = 0;
      List<String> errors = [];
      List<String> warnings = [];

      // Get all subdirectories (categories)
      final subdirs = await folder.list().where((entity) => entity is Directory).cast<Directory>().toList();

      for (final subdir in subdirs) {
        try {
          final categoryName = p.basename(subdir.path);
          
          // Add image category
          await _contentRepository.addCategory(
            nameAr: categoryName,
            contentType: 'images',
          );

          // Get the newly created category ID
          final allCategories = await _contentRepository.getCategories('images');
          final newCategory = allCategories.where((c) => c.nameAr == categoryName).first;

          // Get all image files in the subdirectory
          final imageFiles = await subdir
              .list()
              .where((entity) => entity is File && _isImageFile(entity.path))
              .cast<File>()
              .toList();

          for (final imageFile in imageFiles) {
            // Validate image
            final validation = _validateImage(imageFile);
            if (!validation.isValid) {
              errors.add('Invalid image ${p.basename(imageFile.path)}: ${validation.error}');
              continue;
            }

            if (validation.hasWarning) {
              warnings.add('Image ${p.basename(imageFile.path)}: ${validation.warning}');
            }

            // Add image to database
            await _contentRepository.addImage(
              categoryId: newCategory.id,
              localPath: imageFile.path,
            );

            totalImages++;
          }

          totalCategories++;

        } catch (e) {
          errors.add('Error processing folder "${p.basename(subdir.path)}": $e');
        }
      }

      return BulkImageImportResult(
        success: true,
        categoriesImported: totalCategories,
        imagesImported: totalImages,
        errors: errors,
        warnings: warnings,
      );

    } catch (e) {
      return BulkImageImportResult(
        success: false,
        error: 'Failed to process folder: $e',
      );
    }
  }

  ImageValidation _validateImage(File imageFile) {
    final fileName = p.basename(imageFile.path);
    final extension = p.extension(fileName).toLowerCase();
    
    // Check file extension
    if (!_supportedFormats.contains(extension)) {
      return ImageValidation(
        isValid: false,
        error: 'Unsupported format: $extension',
      );
    }

    // Check file size (5MB limit)
    final fileSize = imageFile.lengthSync();
    if (fileSize > 5 * 1024 * 1024) {
      return ImageValidation(
        isValid: false,
        error: 'File too large: ${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB',
      );
    }

    // Warnings
    String? warning;
    if (fileSize > 500 * 1024) {
      warning = 'Large file size: ${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB (recommended < 500KB)';
    }

    return ImageValidation(
      isValid: true,
      warning: warning,
    );
  }

  bool _isImageFile(String filePath) {
    final extension = p.extension(filePath).toLowerCase();
    return _supportedFormats.contains(extension);
  }

  static const _supportedFormats = ['.jpg', '.jpeg', '.png', '.webp'];
}

class ImageValidation {
  const ImageValidation({
    required this.isValid,
    this.error,
    this.warning,
  });

  final bool isValid;
  final String? error;
  final String? warning;

  bool get hasWarning => warning != null;
}

class BulkImageImportResult {
  const BulkImageImportResult({
    required this.success,
    this.categoriesImported = 0,
    this.imagesImported = 0,
    this.error,
    this.errors = const [],
    this.warnings = const [],
  });

  final bool success;
  final int categoriesImported;
  final int imagesImported;
  final String? error;
  final List<String> errors;
  final List<String> warnings;

  bool get hasErrors => errors.isNotEmpty;
  bool get hasWarnings => warnings.isNotEmpty;
}

final bulkImageImportServiceProvider = Provider<BulkImageImportService>((ref) {
  return BulkImageImportService(ref.read(contentRepositoryProvider));
});
