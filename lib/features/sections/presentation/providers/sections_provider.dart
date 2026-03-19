import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/section_model.dart';
import '../../data/section_repository.dart';

final sectionRepositoryProvider = Provider<SectionRepository>((ref) {
  return SectionRepository();
});

/// Sections produits depuis la BDD (application en français uniquement).
/// Rafraîchissement silencieux.
class SectionsNotifier extends AsyncNotifier<List<SectionModel>> {
  @override
  Future<List<SectionModel>> build() async {
    return ref.read(sectionRepositoryProvider).getAll();
  }

  Future<void> refreshSilently() async {
    final previous = state.valueOrNull;
    try {
      final list = await ref.read(sectionRepositoryProvider).getAll();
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

final sectionsProvider =
    AsyncNotifierProvider<SectionsNotifier, List<SectionModel>>(
  SectionsNotifier.new,
);
