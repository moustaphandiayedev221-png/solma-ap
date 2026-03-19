import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../data/product_model.dart';
import '../../constants/product_detail_constants.dart';

/// Miniatures horizontales défilables pour sélectionner l'image ou la couleur.
/// - Si [colors] avec images : une miniature par couleur disponible (première image de chaque).
/// - Sinon : une miniature par image + vidéo du carrousel.
/// Toujours scrollable horizontalement pour que toutes les miniatures soient accessibles.
class ProductDetailThumbnails extends StatelessWidget {
  const ProductDetailThumbnails({
    super.key,
    required this.imageUrls,
    required this.selectedIndex,
    required this.onTap,
    this.videoUrl,
    this.colors,
    this.selectedColorIndex = 0,
    this.onColorSelected,
  });

  final List<String> imageUrls;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final String? videoUrl;
  final List<ProductColor>? colors;
  final int selectedColorIndex;
  final ValueChanged<int>? onColorSelected;

  int get _itemCount =>
      imageUrls.length + (videoUrl != null && videoUrl!.isNotEmpty ? 1 : 0);

  /// Mode couleurs : une miniature par couleur ayant au moins une image.
  bool get _useColorMode {
    if (colors == null || colors!.isEmpty || onColorSelected == null) {
      return false;
    }
    return colors!.any((c) => c.imageUrls.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const thumbW = ProductDetailConstants.thumbnailWidth;
    const thumbH = ProductDetailConstants.thumbnailHeight;
    const spacing = 10.0;

    final List<Widget> thumbnails;
    if (_useColorMode) {
      final colorsWithImages = colors!
          .asMap()
          .entries
          .where((e) => e.value.imageUrls.isNotEmpty)
          .toList();
      thumbnails = colorsWithImages.map((entry) {
        final i = entry.key;
        final color = entry.value;
        final isActive = i == selectedColorIndex;
        return GestureDetector(
          onTap: () => onColorSelected!(i),
          child: AnimatedContainer(
            duration: ProductDetailConstants.animationShort,
            margin: const EdgeInsets.only(right: spacing),
            width: thumbW,
            height: thumbH,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isActive
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline.withValues(alpha: 0.4),
                width: isActive ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: color.imageUrls.first,
                fit: BoxFit.contain,
                errorWidget: (_, __, ___) => Icon(
                  Icons.image_not_supported,
                  size: 20,
                  color: theme.colorScheme.outline,
                ),
              ),
            ),
          ),
        );
      }).toList();
    } else {
      thumbnails = List.generate(_itemCount, (i) {
        final isActive = i == selectedIndex;
        final isVideo = videoUrl != null &&
            videoUrl!.isNotEmpty &&
            i == imageUrls.length;
        return GestureDetector(
          onTap: () => onTap(i),
          child: AnimatedContainer(
            duration: ProductDetailConstants.animationShort,
            margin: EdgeInsets.only(right: i < _itemCount - 1 ? spacing : 0),
            width: thumbW,
            height: thumbH,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isActive
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline.withValues(alpha: 0.4),
                width: isActive ? 2 : 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: isVideo
                  ? Center(
                      child: Icon(
                        Icons.play_circle_outline,
                        size: 28,
                        color: theme.colorScheme.primary,
                      ),
                    )
                  : CachedNetworkImage(
                      imageUrl: imageUrls[i],
                      fit: BoxFit.contain,
                      errorWidget: (_, __, ___) => Icon(
                        Icons.image_not_supported,
                        size: 20,
                        color: theme.colorScheme.outline,
                      ),
                    ),
            ),
          ),
        );
      });
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: ProductDetailConstants.horizontalPadding,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: thumbnails,
        ),
      ),
    );
  }
}
