import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../notifications/presentation/providers/notifications_provider.dart';
import '../../domain/place_order_use_case.dart';
import '../providers/order_provider.dart';

/// Provider pour PlaceOrderUseCase avec toutes les dépendances injectées.
final placeOrderUseCaseProvider = Provider<PlaceOrderUseCase>((ref) {
  return PlaceOrderUseCase(
    orderRepository: ref.read(orderRepositoryProvider),
    notificationsRepository: ref.read(notificationsRepositoryProvider),
  );
});
