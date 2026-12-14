import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/models/product.dart';
import 'package:novashop/models/shop_state.dart';

const sample = Product(id: '1', name: 'Test', category: 'Teknoloji', description: 'Örnek', image: 'assets/images/headphones.png', specs: 'Örnek', price: 1890, stock: 2);
void main() {
  test('JSON dönüşümü', () => expect(Product.fromJson(sample.toJson()).toJson(), sample.toJson()));
  test('Stok sınırı ve toplam', () {
    final shop = ShopState();
    expect(shop.add(sample), true); expect(shop.add(sample), true); expect(shop.add(sample), false);
    expect(shop.count, 2); expect(shop.total([sample]), 3780);
  });
  test('Adet azaltma ve silme', () {
    final shop = ShopState(); shop.add(sample); shop.add(sample); shop.subtract(sample);
    expect(shop.quantity(sample), 1); shop.subtract(sample); expect(shop.cart, isEmpty);
    shop.add(sample); shop.remove(sample); expect(shop.count, 0);
  });
  test('Favori ekle ve çıkar', () {
    final shop = ShopState(); shop.toggleFavorite(sample); expect(shop.favorites.contains(sample.id), true);
    shop.toggleFavorite(sample); expect(shop.favorites, isEmpty);
  });
  test('Fiyat biçimlendirme', () => expect(money(1890), '1.890 TL'));
}
