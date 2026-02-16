import '../models/product.dart';

// Eğitim kapsamında API/JSON yerine sabit bir liste ile veri simülasyonu yapıyorum.
final List<Product> demoProducts = [
  Product(
    id: '1',
    title: 'iPhone 15 Pro 256GB',
    price: 79999,
    imageAsset: 'assets/images/iphone_15_pro.jpg',
    description:
        'A17 Pro çip, 120Hz ProMotion ekran ve gelişmiş kamera sistemiyle üst seviye performans sunar. Fotoğraf/video ve oyun için premium bir tercihtir.',
  ),
  Product(
    id: '2',
    title: 'Samsung Galaxy S24 256GB',
    price: 54999,
    imageAsset: 'assets/images/galaxy_s24.jpg',
    description:
        'Dinamik AMOLED ekran, güçlü işlemci ve gelişmiş kamera özellikleriyle akıcı bir deneyim sağlar. Günlük kullanım için dengeli bir amiral gemisidir.',
  ),
  Product(
    id: '3',
    title: 'Xiaomi 14 256GB',
    price: 39999,
    imageAsset: 'assets/images/xiaomi_14.jpg',
    description:
        'Yüksek performans, kaliteli ekran ve güçlü kamera ile fiyat/performans odaklı bir amiral gemisi alternatifi sunar.',
  ),
  Product(
    id: '4',
    title: 'Google Pixel 8 128GB',
    price: 44999,
    imageAsset: 'assets/images/pixel_8.jpg',
    description:
        'Pixel kamera yazılımı ve sade Android deneyimiyle öne çıkar. Fotoğraf kalitesi ve güncelleme desteği güçlü bir modeldir.',
  ),
  Product(
    id: '5',
    title: 'MacBook Air M2 13"',
    price: 49999,
    imageAsset: 'assets/images/macbook_air_m2.jpg',
    description:
        'M2 çip sayesinde yüksek performans ve uzun pil ömrü sunar. İnce ve hafif tasarımıyla taşınabilirlik isteyenler için idealdir.',
  ),
  Product(
    id: '6',
    title: 'Lenovo ThinkPad E14',
    price: 28999,
    imageAsset: 'assets/images/thinkpad_e14.jpg',
    description:
        'Dayanıklı kasa, rahat klavye ve iş odaklı performansıyla ofis kullanımı ve yazılım işleri için ideal bir dizüstü bilgisayardır.',
  ),
];
