import 'package:flutter/material.dart';
import 'screens/discover_screen.dart';
import 'state/cart_model.dart';
import 'state/cart_scope.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Sepeti burada oluşturuyorum; uygulama açık kaldığı sürece state korunuyor.
  final CartModel _cart = CartModel();

  @override
  Widget build(BuildContext context) {
    return CartScope(
      cart: _cart,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mini Katalog Uygulaması',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.green,
        ),
        home: const DiscoverScreen(),
      ),
    );
  }
}
