import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/category_model.dart';
import '../../data/category_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository();
});

/// Liste des catégories depuis Supabase (application en français uniquement).
/// Rafraîchissement silencieux : garde les données affichées pendant le refresh.
class CategoriesNotifier extends AsyncNotifier<List<CategoryModel>> {
  @override
  Future<List<CategoryModel>> build() async {
    return ref.read(categoryRepositoryProvider).getCategories();
  }

  Future<void> refreshSilently() async {
    final previous = state.valueOrNull;
    try {
      final list = await ref.read(categoryRepositoryProvider).getCategories();
      state = AsyncData(list);
    } catch (e, st) {
      if (previous != null && previous.isNotEmpty) {
        state = AsyncData(previous);
      } else {
        state = AsyncError(e, st);
      }
    }
  }
}

final categoriesProvider =
    AsyncNotifierProvider<CategoriesNotifier, List<CategoryModel>>(
  CategoriesNotifier.new,
);
