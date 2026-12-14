import 'product.dart';

// Sepet ve favoriler yalnızca uygulamanın açık olduğu süre boyunca tutulur.
class ShopState {
  final Map<String, int> cart = {};
  final Set<String> favorites = {};
  int quantity(Product p) => cart[p.id] ?? 0;
  int get count => cart.values.fold(0, (a, b) => a + b);
  bool add(Product p) {
    if (quantity(p) >= p.stock) return false;
    cart[p.id] = quantity(p) + 1;
    return true;
  }
  void subtract(Product p) {
    if (quantity(p) <= 1) { cart.remove(p.id); }
    else { cart[p.id] = quantity(p) - 1; }
  }
  void remove(Product p) => cart.remove(p.id);
  int total(Iterable<Product> products) => products.fold(0, (sum, p) => sum + p.price * quantity(p));
  void toggleFavorite(Product p) {
    if (!favorites.remove(p.id)) favorites.add(p.id);
  }
}
