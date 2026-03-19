import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../presentation/providers/cart_provider.dart';

/// Stockage local du panier invité (SharedPreferences).
/// Persiste le panier quand l'utilisateur n'est pas connecté.
class GuestCartStorage {
  GuestCartStorage._();

  static const String _key = 'colways_guest_cart';

  static Future<void> save(CartState cart) async {
    final prefs = await SharedPreferences.getInstance();
    if (cart.items.isEmpty) {
      await prefs.remove(_key);
      return;
    }
    final list = cart.items.entries.map((e) {
      return {
        'productId': e.key.productId,
        'size': e.key.size,
        'color': e.key.color,
        'quantity': e.value,
      };
    }).toList();
    await prefs.setString(_key, jsonEncode(list));
  }

  static Future<CartState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return const CartState();
    try {
      final list = jsonDecode(raw) as List;
      final items = <CartItemKey, int>{};
      for (final e in list) {
        final m = e as Map<String, dynamic>;
        final key = CartItemKey(
          productId: m['productId'] as String,
          size: (m['size'] as String?) ?? '',
          color: (m['color'] as String?) ?? '',
        );
        items[key] = (m['quantity'] as num).toInt();
      }
      return CartState(items);
    } catch (_) {
      return const CartState();
    }
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
