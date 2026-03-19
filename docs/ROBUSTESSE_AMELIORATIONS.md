# Améliorations de robustesse — Colways/IMASITI

Ce document décrit les améliorations apportées pour rendre l'application plus robuste, sur le modèle des grandes applications.

## 1. Données de commande — variantes (size/color)

**Problème :** Les variantes (taille, couleur) n'étaient pas transmises au backend lors du passage de commande.

**Correction :** `CheckoutScreen._placeOrder()` transmet désormais `size` et `color` depuis `CartItemWithProduct` vers `OrderItemModel`.

## 2. Performance — OrderRepository

**Problème N+1 :** `getOrders()` effectuait une requête par commande pour charger les items.

**Correction :** Utilisation d'un join Supabase `select('*, order_items(*)')` pour une seule requête.

**Problème batch :** Les items de commande étaient insérés un par un.

**Correction :** Insertion batch atomique via `insert(rows)`.

## 3. Injection et testabilité

- **StripePaymentService** : désormais injectable via `stripePaymentServiceProvider` et constructeur optionnel `[SupabaseClient? client]`.
- **PlaceOrderUseCase** : reçoit `StripePaymentService` par injection, utilise `CheckoutConfig.defaultShippingAmount`.

## 4. Configuration centralisée

- **CheckoutConfig** : nouvelle config pour `defaultShippingAmount` (évite la duplication).
- **delivery_zone_repository** : importe la constante depuis `CheckoutConfig`.

## 5. Wishlist — race condition

**Problème :** `toggle()` faisait SELECT puis DELETE/INSERT, sensible aux clics rapides.

**Correction :** 
- Nouvelle RPC Postgres `toggle_wishlist` (migration `039_wishlist_toggle_rpc.sql`).
- Fallback automatique sur l'ancienne logique si la migration n'est pas appliquée.

## 6. Gestion d'erreurs

- **DeliveryZoneRepository** : log via `AppLogger.warn` en cas d'erreur, au lieu de `catch (_) {}`.
- **main.dart** : 
  - `FlutterError.onError` pour capturer les erreurs Flutter.
  - `PlatformDispatcher.instance.onError` pour les erreurs non capturées (Zone).
  - Log en production via `AppLogger` (prêt pour Sentry/Crashlytics).

## 7. Performance UI — HomeScreen

**Problème :** Tout l'écran se reconstruisait quand le panier ou les notifications changeaient.

**Correction :** Extraction de `_HomeHeaderActions` en `ConsumerWidget` qui ne watch que `cartItemCountProvider` et `unreadNotificationsCountProvider`.

## 8. CI/CD

- `.github/workflows/flutter.yml` : 
  - Analyse (`flutter analyze`)
  - Format check (`dart format --set-exit-if-changed`)
  - Tests (`flutter test`)
  - Build APK debug

## 9. Configuration production

- **env.example** : template pour les variables d'environnement (Supabase, Stripe, Google).
- Utiliser `--dart-define` en production pour les clés sensibles.

## 10. Tests ajoutés

- `order_repository_test.dart` : OrderItemModel avec size/color.
- `checkout_config_test.dart` : CheckoutConfig.defaultShippingAmount.

---

## À faire manuellement

1. **Appliquer la migration Supabase** : exécuter `039_wishlist_toggle_rpc.sql` sur votre projet.
2. **Configurer les secrets GitHub** (CI) : `SUPABASE_URL`, `SUPABASE_ANON_KEY` si vous souhaitez des builds avec clés.
3. **Vérifier la clé Supabase** : la clé anon doit être au format JWT (`eyJ...`), pas `sb_publishable_...`.
