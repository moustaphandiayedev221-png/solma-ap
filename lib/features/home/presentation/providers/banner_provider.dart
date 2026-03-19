import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/banner_model.dart';
import '../../data/banner_repository.dart';

final bannerRepositoryProvider = Provider<BannerRepository>((ref) {
  return BannerRepository();
});

/// Bannières actives depuis Supabase (application en français uniquement).
/// Rafraîchissement silencieux : garde les données affichées pendant le refresh.
class BannersNotifier extends AsyncNotifier<List<BannerModel>> {
  @override
  Future<List<BannerModel>> build() async {
    return ref.read(bannerRepositoryProvider).getActiveBanners();
  }

  /// Rafraîchit en arrière-plan sans masquer les données actuelles.
  Future<void> refreshSilently() async {
    final previous = state.valueOrNull;
    try {
      final list = await ref.read(bannerRepositoryProvider).getActiveBanners();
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

final bannersProvider =
    AsyncNotifierProvider<BannersNotifier, List<BannerModel>>(BannersNotifier.new);
