/// Section produit (popular, tenues-africaines, sacs-a-main, sports).
/// Le nom affiché et l'ordre sont configurables via l'admin.
/// Application en français uniquement.
class SectionModel {
  static String _pickDisplayName(Map<String, dynamic> j) {
    // L'app est en FR 100% et l'app admin ne met à jour que `display_name`.
    // On évite donc d'utiliser `display_name_fr` (qui peut contenir des anciennes valeurs),
    // pour garantir que les titres affichés viennent bien de la donnée de base.
    final v = j['display_name'];
    if (v is String && v.isNotEmpty) return v;
    final fr = j['display_name_fr'];
    if (fr is String && fr.isNotEmpty) return fr;
    return '';
  }

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: json['id'] as String,
      key: json['key'] as String,
      displayName: _pickDisplayName(json),
      displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
    );
  }
  const SectionModel({
    required this.id,
    required this.key,
    required this.displayName,
    required this.displayOrder,
  });

  final String id;
  final String key;
  final String displayName;
  final int displayOrder;
}
