// Uygulamada her ürünü tek bir model ile temsil ediyorum.
// Böylece ekranlar arası veri taşımak daha düzenli ve güvenli oluyor.
class Product {
  final String id;
  final String title;
  final double price;

  // İnternet linki yerine asset yolu kullanıyorum.
  // Teslim projesinde bağlantı kopması gibi riskler istemiyorum.
  final String imageAsset;

  // Detay sayfasında ürüne uygun açıklama göstermek için ekledim.
  final String description;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageAsset,
    required this.description,
  });
}
