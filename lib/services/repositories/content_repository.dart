import 'package:sqflite/sqflite.dart';

import '../../models/category.dart';
import '../../models/content_item.dart';
import '../db/database_service.dart';

class ContentRepository {
  ContentRepository(this._dbService);
  final DatabaseService _dbService;

  Future<Database> get _db => _dbService.database;

  Future<List<Category>> getCategories(String contentType) async {
    final maps = await (await _db).query(
      'categories',
      where: 'content_type = ?',
      whereArgs: [contentType],
      orderBy: 'name_ar ASC',
    );
    return maps.map(Category.fromMap).toList();
  }

  Future<List<WordItem>> getWords({int? categoryId}) async {
    final maps = await (await _db).query(
      'word_items',
      where: categoryId == null ? null : 'category_id = ?',
      whereArgs: categoryId == null ? null : [categoryId],
    );
    return maps.map(WordItem.fromMap).toList();
  }

  Future<List<ImageItem>> getImages({int? categoryId}) async {
    final maps = await (await _db).query(
      'image_items',
      where: categoryId == null ? null : 'category_id = ?',
      whereArgs: categoryId == null ? null : [categoryId],
    );
    return maps.map(ImageItem.fromMap).toList();
  }

  Future<void> addCategory({
    required String nameAr,
    required String contentType,
  }) async {
    await (await _db).insert('categories', {
      'name_ar': nameAr,
      'name_en': '',
      'content_type': contentType,
      'is_builtin': 0,
    });
  }

  Future<void> deleteCategory(int id) async {
    await (await _db).delete('word_items', where: 'category_id=?', whereArgs: [id]);
    await (await _db)
        .delete('image_items', where: 'category_id=?', whereArgs: [id]);
    await (await _db).delete('categories', where: 'id=?', whereArgs: [id]);
  }

  Future<void> addWord({
    required int categoryId,
    required String textAr,
  }) async {
    await (await _db).insert('word_items', {
      'category_id': categoryId,
      'text_ar': textAr,
      'text_en': '',
      'is_builtin': 0,
    });
  }

  Future<void> deleteWord(int id) async {
    await (await _db).delete('word_items', where: 'id=?', whereArgs: [id]);
  }

  Future<void> addImage({
    required int categoryId,
    String assetPath = '',
    String localPath = '',
  }) async {
    await (await _db).insert('image_items', {
      'category_id': categoryId,
      'asset_path': assetPath,
      'local_path': localPath,
      'is_builtin': 0,
    });
  }

  Future<void> deleteImage(int id) async {
    await (await _db).delete('image_items', where: 'id=?', whereArgs: [id]);
  }
}
