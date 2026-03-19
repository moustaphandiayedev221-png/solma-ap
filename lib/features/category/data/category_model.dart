/// Modèle catégorie (aligné sur la table Supabase categories).
/// Application en français uniquement.
class CategoryModel {
  static String _pickName(Map<String, dynamic> j) {
    if (j['name_fr'] != null && (j['name_fr'] as String).isNotEmpty) {
      return j['name_fr'] as String;
    }
    return j['name'] as String? ?? '';
  }

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: _pickName(json),
      slug: json['slug'] as String,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );
  }
  const CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    this.sortOrder = 0,
  });

  final String id;
  final String name;
  final String slug;
  final int sortOrder;
}
