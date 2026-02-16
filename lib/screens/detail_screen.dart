import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/cart_scope.dart';
import 'cart_screen.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  String formatTL(num value) {
    final s = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final reverseIndex = s.length - 1 - i;
      buffer.write(s[reverseIndex]);
      if ((i + 1) % 3 == 0 && reverseIndex != 0) buffer.write('.');
    }
    final formatted = buffer.toString().split('').reversed.join();
    return '$formatted ₺';
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final alreadyInCart = cart.contains(product);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          // Detay sayfasından da sepete hızlı erişim sağlıyorum.
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                tooltip: "Sepet",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              if (cart.itemCount > 0)
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.itemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton.icon(
          icon: Icon(
            alreadyInCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart,
          ),
          label: Text(alreadyInCart ? "Sepetten Çıkar" : "Sepete Ekle"),
          onPressed: () {
            // Aynı ürün sepetteyse çıkarıyorum, değilse ekliyorum.
            if (alreadyInCart) {
              cart.remove(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ürün sepetten çıkarıldı.")),
              );
            } else {
              cart.add(product);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Ürün sepete eklendi.")),
              );
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              product.imageAsset,
              height: 250,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                formatTL(product.price),
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Ürün Açıklaması",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(product.description),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
