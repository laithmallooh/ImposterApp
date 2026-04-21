import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import '../../models/category.dart';
import '../../services/bulk_import_service.dart';
import '../../services/bulk_image_import_service.dart';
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
      final filePath = await ref.read(bulkImportServiceProvider).pickJsonFile();
      if (filePath == null) return;

      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Importing...'),
            ],
          ),
        ),
      );

      try {
        final result = await ref.read(bulkImportServiceProvider).importFromJson(filePath);
        
        // Close loading dialog
        Navigator.pop(context);

        // Show result dialog
        await showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(result.success ? 'Import Successful' : 'Import Failed'),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (result.success) ...[
                    Text('Categories imported: ${result.categoriesImported}'),
                    Text('Words imported: ${result.wordsImported}'),
                  ] else
                    Text('Error: ${result.error}'),
                  if (result.hasErrors) ...[
                    const SizedBox(height: 16),
                    const Text('Errors:', style: TextStyle(fontWeight: FontWeight.bold)),
                    ...result.errors.map((error) => Text('· $error')),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );

        // Refresh the data
        ref.invalidate(wordCategoriesProvider);
      } catch (e) {
        // Close loading dialog
        Navigator.pop(context);
        
        // Show error dialog
        await showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Import Error'),
            content: Text('An error occurred during import: $e'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } else {
      // Import images
      await _showImageImportDialog(context);
    }
  }

  Future<void> _showImageImportDialog(BuildContext context) async {
    final choice = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Import Images'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Import JSON file'),
              subtitle: const Text('Select JSON file with image paths'),
              leading: const Icon(Icons.description),
              onTap: () => Navigator.pop(context, 'json'),
            ),
            ListTile(
              title: const Text('Import folder'),
              subtitle: const Text('Select folder with image subdirectories'),
              leading: const Icon(Icons.folder),
              onTap: () => Navigator.pop(context, 'folder'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );

    if (choice == null) return;

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 16),
            Text('Importing images...'),
          ],
        ),
      ),
    );

    try {
      BulkImageImportResult result;
      
      if (choice == 'json') {
        final filePath = await ref.read(bulkImageImportServiceProvider).pickJsonFile();
        if (filePath == null) {
          Navigator.pop(context);
          return;
        }
        result = await ref.read(bulkImageImportServiceProvider).importImagesFromJson(filePath);
      } else {
        final folderPath = await ref.read(bulkImageImportServiceProvider).pickImageFolder();
        if (folderPath == null) {
          Navigator.pop(context);
          return;
        }
        result = await ref.read(bulkImageImportServiceProvider).importImagesFromFolder(folderPath);
      }
      
      // Close loading dialog
      Navigator.pop(context);

      // Show result dialog
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(result.success ? 'Import Successful' : 'Import Failed'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (result.success) ...[
                  Text('Categories imported: ${result.categoriesImported}'),
                  Text('Images imported: ${result.imagesImported}'),
                ] else
                  Text('Error: ${result.error}'),
                if (result.hasErrors) ...[
                  const SizedBox(height: 16),
                  const Text('Errors:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ...result.errors.map((error) => Text('· $error')),
                ],
                if (result.hasWarnings) ...[
                  const SizedBox(height: 16),
                  const Text('Warnings:', style: TextStyle(fontWeight: FontWeight.bold)),
                  ...result.warnings.map((warning) => Text('· $warning')),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );

      // Refresh the data
      ref.invalidate(imageCategoriesProvider);
    } catch (e) {
      // Close loading dialog
      Navigator.pop(context);
      
      // Show error dialog
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Import Error'),
          content: Text('An error occurred during import: $e'),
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
