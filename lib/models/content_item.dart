class WordItem {
  const WordItem({
    required this.id,
    required this.categoryId,
    required this.textAr,
    required this.textEn,
    required this.isBuiltIn,
  });

  final int id;
  final int categoryId;
  final String textAr;
  final String textEn;
  final bool isBuiltIn;

  factory WordItem.fromMap(Map<String, dynamic> map) {
    return WordItem(
      id: map['id'] as int,
      categoryId: map['category_id'] as int,
      textAr: map['text_ar'] as String,
      textEn: map['text_en'] as String? ?? '',
      isBuiltIn: (map['is_builtin'] as int) == 1,
    );
  }
}

class ImageItem {
  const ImageItem({
    required this.id,
    required this.categoryId,
    required this.assetPath,
    required this.localPath,
    required this.isBuiltIn,
  });

  final int id;
  final int categoryId;
  final String assetPath;
  final String localPath;
  final bool isBuiltIn;

  String get displayPath => localPath.isNotEmpty ? localPath : assetPath;

  factory ImageItem.fromMap(Map<String, dynamic> map) {
    return ImageItem(
      id: map['id'] as int,
      categoryId: map['category_id'] as int,
      assetPath: map['asset_path'] as String? ?? '',
      localPath: map['local_path'] as String? ?? '',
      isBuiltIn: (map['is_builtin'] as int) == 1,
    );
  }
}
