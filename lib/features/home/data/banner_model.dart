import 'package:flutter/material.dart';

/// Modèle bannière (aligné sur la table Supabase banners).
/// Application en français uniquement (title_fr, cta_text_fr, etc.).
class BannerModel {
  static String? _pickFr(Map<String, dynamic> j, String fallbackKey, String frKey) {
    if (j[frKey] != null && (j[frKey] as String).isNotEmpty) {
      return j[frKey] as String;
    }
    final v = j[fallbackKey];
    return v != null ? v as String : null;
  }

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    final title = _pickFr(json, 'title', 'title_fr') ?? json['title'] as String? ?? '';
    final subtitle = _pickFr(json, 'subtitle', 'subtitle_fr');
    final accentText = _pickFr(json, 'accent_text', 'accent_text_fr');
    final ctaText = _pickFr(json, 'cta_text', 'cta_text_fr') ??
        json['cta_text'] as String? ??
        'Acheter';
    return BannerModel(
      id: json['id'] as String,
      title: title,
      subtitle: subtitle,
      imageUrl: json['image_url'] as String,
      linkUrl: json['link_url'] as String?,
      accentText: accentText,
      accentValue: json['accent_value'] as String?,
      ctaText: ctaText,
      gradientStart: json['gradient_start'] as String?,
      gradientEnd: json['gradient_end'] as String?,
      watermark: json['watermark'] as String?,
      tagline: json['tagline'] as String?,
      accentColor: json['accent_color'] as String?,
      shoeAngle: (json['shoe_angle'] as num?)?.toDouble() ?? -0.25,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isActive: json['is_active'] as bool? ?? true,
    );
  }
  const BannerModel({
    required this.id,
    required this.title,
    this.subtitle,
    required this.imageUrl,
    this.linkUrl,
    this.accentText,
    this.accentValue,
    this.ctaText = 'Acheter',
    this.gradientStart,
    this.gradientEnd,
    this.watermark,
    this.tagline,
    this.accentColor,
    this.shoeAngle = -0.25,
    this.sortOrder = 0,
    this.isActive = true,
  });

  final String id;
  final String title;
  final String? subtitle;
  final String imageUrl;
  final String? linkUrl;
  final String? accentText;
  final String? accentValue;
  final String ctaText;
  final String? gradientStart;
  final String? gradientEnd;
  final String? watermark;
  final String? tagline;
  final String? accentColor;
  final double shoeAngle;
  final int sortOrder;
  final bool isActive;

  List<Color> get gradientColors {
    final start = gradientStart;
    final end = gradientEnd;
    if (start != null && end != null) {
      return [
        _parseColor(start),
        _parseColor(end),
      ];
    }
    return [
      const Color(0xFF1E3A5F),
      const Color(0xFF0D253F),
    ];
  }

  Color get accentColorParsed {
    if (accentColor != null) return _parseColor(accentColor!);
    return const Color(0xFFD4956A);
  }

  static Color _parseColor(String hex) {
    String h = hex.replaceAll('#', '');
    if (h.length == 6) h = 'FF$h';
    return Color(int.parse(h, radix: 16));
  }
}
