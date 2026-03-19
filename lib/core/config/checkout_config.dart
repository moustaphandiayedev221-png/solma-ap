/// Configuration centralisée du checkout.
/// Les frais de livraison par défaut sont utilisés lorsque la zone de livraison
/// ne peut pas être déterminée (adresse manquante, zone non configurée).
class CheckoutConfig {
  CheckoutConfig._();

  /// Montant de livraison par défaut (même valeur que delivery_zone_repository).
  /// Centralisé ici pour éviter la duplication dans CheckoutScreen et PlaceOrderUseCase.
  static const double defaultShippingAmount = 10.0;
}
