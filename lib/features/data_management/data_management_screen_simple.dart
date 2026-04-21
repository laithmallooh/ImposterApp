import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

import '../../core/providers/app_providers.dart';
import '../../models/category.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/party_background.dart';

class DeleteDialogs {
  static Future<bool> showDeleteCategoryDialog(BuildContext context, Category category) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Category'),
        content: Text('Are you sure you want to delete "${category.nameAr}"? This will also delete all words and images in this category.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  static Future<bool> showDeleteWordDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Word'),
        content: const Text('Are you sure you want to delete this word?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  static Future<bool> showDeleteImageDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Image'),
        content: const Text('Are you sure you want to delete this image?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}

class DataManagementScreen extends ConsumerStatefulWidget {
  const DataManagementScreen({super.key});

  @override
  ConsumerState<DataManagementScreen> createState() => _DataManagementScreenState();
}

class _DataManagementScreenState extends ConsumerState<DataManagementScreen> {
  String tab = 'words';

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;
    final categories = tab == 'words'
        ? (ref.watch(wordCategoriesProvider).valueOrNull ?? [])
        : (ref.watch(imageCategoriesProvider).valueOrNull ?? []);
    return Scaffold(
      appBar: AppBar(title: const Text('Database Management')),
      body: PartyBackground(
        child: SafeArea(
          child: Padding(
          padding: EdgeInsets.all(isSmallPhone ? 12 : 16),
          child: Column(
            children: [
              AppCard(
                padding: const EdgeInsets.all(10),
                child: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'words', label: Text('Words')),
                    ButtonSegment(value: 'images', label: Text('Images')),
                  ],
                  selected: {tab},
                  onSelectionChanged: (v) => setState(() => tab = v.first),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (_, i) => _CategoryTile(category: categories[i], contentType: tab),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Add Category',
                      icon: Icons.add_circle_outline_rounded,
                      onPressed: () => _showAddCategoryDialog(context),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      label: 'Import',
                      icon: Icons.upload_file,
                      onPressed: () => _showImportDialog(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }

  Future<void> _showAddCategoryDialog(BuildContext context) async {
    final c = TextEditingController();
    final navigator = Navigator.of(context);
    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Category'),
        content: TextField(controller: c, decoration: const InputDecoration(labelText: 'Category Name')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              if (c.text.trim().isNotEmpty) {
                await ref.read(contentRepositoryProvider).addCategory(nameAr: c.text.trim(), contentType: tab);
                ref.invalidate(wordCategoriesProvider);
                ref.invalidate(imageCategoriesProvider);
              }
              if (mounted) navigator.pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _showImportDialog(BuildContext context) async {
    if (tab == 'words') {
      // Import words JSON
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      
      if (result == null || result.files.single.path == null) return;

      final filePath = result.files.single.path!;
      final file = File(filePath);
      
      try {
        final content = await file.readAsString(encoding: utf8);
        final jsonData = jsonDecode(content) as Map<String, dynamic>;

        if (!jsonData.containsKey('categories')) {
          _showErrorDialog(context, 'Invalid JSON format. Missing "categories" key.');
          return;
        }

        final categories = jsonData['categories'] as Map<String, dynamic>;
        int totalCategories = 0;
        int totalWords = 0;

        for (final entry in categories.entries) {
          final categoryName = entry.key.toString().trim();
          if (categoryName.isEmpty) continue;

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

          if (words.isEmpty) continue;

          // Add category
          await ref.read(contentRepositoryProvider).addCategory(
            nameAr: categoryName,
            contentType: 'words',
          );

          // Get the newly created category ID
          final allCategories = await ref.read(contentRepositoryProvider).getCategories('words');
          final newCategory = allCategories.where((c) => c.nameAr == categoryName).first;

          // Add words
          for (final word in words) {
            await ref.read(contentRepositoryProvider).addWord(
              categoryId: newCategory.id,
              textAr: word,
            );
          }

          totalCategories++;
          totalWords += words.length;
        }

        _showSuccessDialog(context, 'Import Successful', 
          'Categories imported: $totalCategories\nWords imported: $totalWords');

        ref.invalidate(wordCategoriesProvider);
      } catch (e) {
        _showErrorDialog(context, 'Failed to parse JSON file: $e');
      }
    } else {
      _showErrorDialog(context, 'Image import is not yet implemented. Please use the Images tab to add images manually.');
    }
  }

  void _showSuccessDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Import Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends ConsumerWidget {
  const _CategoryTile({required this.category, required this.contentType});
  final Category category;
  final String contentType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ExpansionTile(
        title: Text(category.nameAr),
        subtitle: Text(category.isBuiltIn ? 'Built-in' : 'Custom'),
        trailing: category.isBuiltIn
            ? null
            : IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  final confirmed = await DeleteDialogs.showDeleteCategoryDialog(context, category);
                  if (confirmed) {
                    await ref.read(contentRepositoryProvider).deleteCategory(category.id);
                    ref.invalidate(wordCategoriesProvider);
                    ref.invalidate(imageCategoriesProvider);
                  }
                },
              ),
        children: [
          if (contentType == 'words')
            _WordEditor(categoryId: category.id)
          else
            _ImageEditor(categoryId: category.id),
        ],
      ),
    );
  }
}

class _WordEditor extends ConsumerWidget {
  const _WordEditor({required this.categoryId});
  final int categoryId;
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final words = ref.watch(allWordsProvider(categoryId)).valueOrNull ?? [];
    final controller = TextEditingController();
    return Column(
      children: [
        ...words.take(6).map((w) => ListTile(
              title: Text(w.textAr),
              trailing: w.isBuiltIn
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final confirmed = await DeleteDialogs.showDeleteWordDialog(context);
                        if (confirmed) {
                          await ref.read(contentRepositoryProvider).deleteWord(w.id);
                          ref.invalidate(allWordsProvider(categoryId));
                        }
                      },
                    ),
            )),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(child: TextField(controller: controller, decoration: const InputDecoration(labelText: 'New word'))),
              IconButton(
                icon: const Icon(Icons.add_circle),
                onPressed: () async {
                  if (controller.text.trim().isNotEmpty) {
                    await ref.read(contentRepositoryProvider).addWord(categoryId: categoryId, textAr: controller.text.trim());
                    ref.invalidate(allWordsProvider(categoryId));
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ImageEditor extends ConsumerWidget {
  const _ImageEditor({required this.categoryId});
  final int categoryId;

  Widget _buildImageThumbnail(String imagePath, bool isBuiltIn) {
    // Only show thumbnails for manually added images (not built-in)
    if (!isBuiltIn && imagePath.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.file(
          File(imagePath),
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.broken_image, color: Colors.grey, size: 20);
          },
        ),
      );
    } else {
      // For built-in images, show no thumbnail
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = ref.watch(allImagesProvider(categoryId)).valueOrNull ?? [];
    return Column(
      children: [
        ...images.take(6).map((i) => ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _buildImageThumbnail(i.displayPath, i.isBuiltIn),
              ),
              title: Text(i.displayPath.split('/').last),
              subtitle: i.isBuiltIn ? const Text('Built-in') : const Text('Custom'),
              trailing: i.isBuiltIn
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () async {
                        final confirmed = await DeleteDialogs.showDeleteImageDialog(context);
                        if (confirmed) {
                          await ref.read(contentRepositoryProvider).deleteImage(i.id);
                          ref.invalidate(allImagesProvider(categoryId));
                        }
                      },
                    ),
            )),
        TextButton.icon(
          onPressed: () async {
            final path = await pickImagePath(ref);
            if (path != null) {
              await ref.read(contentRepositoryProvider).addImage(categoryId: categoryId, localPath: path);
              ref.invalidate(allImagesProvider(categoryId));
            }
          },
          icon: const Icon(Icons.photo_library),
          label: const Text('Add image from gallery'),
        ),
      ],
    );
  }
}
