import 'package:flutter/material.dart';
import '../state/cart_scope.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // TL formatını ek paket kullanmadan manuel yazıyorum.
  String formatTL(num value) {
    final s = value.toStringAsFixed(0);
    final buffer = StringBuffer();

    for (int i = 0; i < s.length; i++) {
      final reverseIndex = s.length - 1 - i;
      buffer.write(s[reverseIndex]);

      if ((i + 1) % 3 == 0 && reverseIndex != 0) {
        buffer.write('.');
      }
    }

    final formatted = buffer.toString().split('').reversed.join();
    return '$formatted ₺';
  }

  @override
  Widget build(BuildContext context) {
    // CartScope üzerinden sepete erişiyorum.
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sepet"),
        actions: [
          // Sepeti temizleme butonu
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: "Sepeti Temizle",
            onPressed: () {
              cart.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Sepet temizlendi.")),
              );
            },
          )
        ],
      ),

      // Sepet boşsa ortada mesaj gösteriyorum.
      body: cart.items.isEmpty
          ? const Center(
              child: Text("Sepetiniz şu an boş."),
            )
          : Column(
              children: [

                // Ürünleri liste halinde gösteriyorum.
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];

                      return ListTile(
                        leading: Image.asset(
                          item.imageAsset,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        ),
                        title: Text(item.title),
                        subtitle: Text(formatTL(item.price)),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            cart.remove(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Ürün sepetten çıkarıldı."),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),

                // Alt kısım: Toplam + Öde butonu
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [

                      // Toplam tutar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Toplam",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            formatTL(cart.totalPrice),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Ödeme butonunu sadece arayüzü tamamlamak için ekliyorum.
                      // Gerçek ödeme entegrasyonu yapılmadı (simülasyon).
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Ödeme işlemi simülasyon olarak tamamlandı.",
                                ),
                              ),
                            );
                          },
                          child: const Text("Öde"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
