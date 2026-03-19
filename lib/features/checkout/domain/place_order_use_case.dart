import '../../../core/config/checkout_config.dart';
import '../../../core/utils/app_logger.dart';
import '../../cart/presentation/providers/cart_provider.dart';
import '../../checkout/data/order_repository.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../profile/data/address_model.dart';

/// Résultat du placement de commande.
enum PlaceOrderResult { success, cancelled, noItems, noAddress, error }

/// Use case encapsulant toute la logique de placement de commande.
///
/// Centralise :
/// - Validation (panier non vide, adresse définie)
/// - Calcul du total (sous-total + livraison)
/// - Création de la commande en base
/// - Notification de confirmation
class PlaceOrderUseCase {
  const PlaceOrderUseCase({
    required this.orderRepository,
    required this.notificationsRepository,
    this.shippingCost = CheckoutConfig.defaultShippingAmount,
  });

  final OrderRepository orderRepository;
  final NotificationsRepository notificationsRepository;
  final double shippingCost;

  static const String _tag = 'PlaceOrderUseCase';

  /// Exécute le placement de commande.
  ///
  /// [items] : lignes du panier avec produit et quantité.
  /// [userId] : ID de l'utilisateur authentifié.
  /// [defaultAddress] : adresse de livraison par défaut (null = pas d'adresse).
  /// [languageCode] : code langue pour la notification ('fr', 'en'). Par défaut 'fr'.
  Future<PlaceOrderResult> execute({
    required List<CartItemWithProduct> items,
    required String userId,
    AddressModel? defaultAddress,
    String languageCode = 'fr',
  }) async {
    // 1. Validation
    if (items.isEmpty) return PlaceOrderResult.noItems;
    if (defaultAddress == null) return PlaceOrderResult.noAddress;

    try {
      // 2. Calcul du total
      final subtotal =
          items.fold<double>(0, (sum, line) => sum + line.lineTotal);
      final total = subtotal + shippingCost;

      // 3. Construction des lignes de commande
      final orderItems = items
          .map((e) => OrderItemModel(
                productId: e.product.id,
                name: e.product.name,
                price: e.product.price,
                quantity: e.quantity,
                size: e.size.isNotEmpty ? e.size : null,
                color: e.color.isNotEmpty ? e.color : null,
              ))
          .toList();

      final address = {
        'full_name': defaultAddress.fullName,
        'line1': defaultAddress.line1,
        'line2': defaultAddress.line2,
        'city': defaultAddress.city,
        'postal_code': defaultAddress.postalCode,
        'country': defaultAddress.country,
        'phone': defaultAddress.phone,
      };

      // 4. Création de la commande
      final orderId = await orderRepository.createOrder(
        userId: userId,
        total: total,
        shippingAddress: address,
        items: orderItems,
      );

      // 5. Notification (non bloquante)
      try {
        await notificationsRepository.notifyOrderPlaced(
          userId: userId,
          orderId: orderId,
          total: total,
          itemsCount: orderItems.length,
          languageCode: languageCode,
        );
      } catch (e) {
        AppLogger.warn(_tag, 'Order notification failed: $e');
      }

      return PlaceOrderResult.success;
    } catch (e, st) {
      AppLogger.error(_tag, 'Order placement failed', e, st);
      return PlaceOrderResult.error;
    }
  }
}
