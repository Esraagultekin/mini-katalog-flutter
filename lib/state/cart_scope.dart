import 'package:flutter/material.dart';
import 'cart_model.dart';

// CartModel'i tüm uygulamada erişilebilir yapmak için InheritedNotifier kullanıyorum.
// Böylece her ekranda CartScope.of(context) ile sepete ulaşabiliyorum.
class CartScope extends InheritedNotifier<CartModel> {
  const CartScope({
    super.key,
    required CartModel cart,
    required Widget child,
  }) : super(notifier: cart, child: child);

  static CartModel of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();

    if (scope == null || scope.notifier == null) {
      throw FlutterError(
        'CartScope bulunamadı. MaterialApp widget\'ını CartScope ile sardığımdan emin olmalıyım.',
      );
    }

    return scope.notifier!;
  }
}
