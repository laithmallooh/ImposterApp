class Category {
  const Category({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.contentType,
    required this.isBuiltIn,
  });

  final int id;
  final String nameAr;
  final String nameEn;
  final String contentType;
  final bool isBuiltIn;

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as int,
      nameAr: map['name_ar'] as String,
      nameEn: map['name_en'] as String? ?? '',
      contentType: map['content_type'] as String,
      isBuiltIn: (map['is_builtin'] as int) == 1,
    );
  }
}
