import 'package:flutter_test/flutter_test.dart';

import 'package:colways/core/config/checkout_config.dart';

void main() {
  group('CheckoutConfig', () {
    test('defaultShippingAmount est défini', () {
      expect(CheckoutConfig.defaultShippingAmount, 10.0);
    });

    test('defaultShippingAmount est positif', () {
      expect(CheckoutConfig.defaultShippingAmount, greaterThan(0));
    });
  });
}
