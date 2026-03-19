import 'package:flutter_test/flutter_test.dart';

import 'package:colways/features/checkout/data/order_repository.dart';

void main() {
  group('OrderItemModel', () {
    test('accepte size et color optionnels', () {
      const item = OrderItemModel(
        productId: 'p1',
        name: 'Test',
        price: 29.99,
        quantity: 2,
        size: '42',
        color: 'Noir',
      );
      expect(item.size, '42');
      expect(item.color, 'Noir');
    });

    test('accepte size et color null', () {
      const item = OrderItemModel(
        productId: 'p1',
        name: 'Test',
        price: 29.99,
        quantity: 1,
      );
      expect(item.size, isNull);
      expect(item.color, isNull);
    });
  });
}
