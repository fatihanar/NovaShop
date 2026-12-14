// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/shop_state.dart';

class CartScreen extends StatelessWidget {
  final List<Product> products;
  final ShopState shop;
  final VoidCallback onChanged, onBrowse;
  const CartScreen({super.key, required this.products, required this.shop, required this.onChanged, required this.onBrowse});
  @override
  Widget build(BuildContext context) {
    final items = products.where((p) => shop.quantity(p) > 0).toList();
    final colors = Theme.of(context).colorScheme;
    if (items.isEmpty) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.shopping_bag_outlined, size: 64, color: colors.primary), const SizedBox(height: 16),
      const Text('Sepetin boş', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), const Text('Beğendiğin ürünleri sepete ekle.'), const SizedBox(height: 20),
      FilledButton(onPressed: onBrowse, child: const Text('Kataloğu keşfet')),
    ]));
    return Column(children: [
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: items.length,
        itemBuilder: (context, index) {
          final p = items[index]; final qty = shop.quantity(p);
          return Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset(p.image, width: 82, height: 94, fit: BoxFit.cover)),
            const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(money(p.price * qty), style: TextStyle(color: colors.primary, fontWeight: FontWeight.w700)),
              Row(children: [IconButton(tooltip: 'Adedi azalt', onPressed: () { shop.subtract(p); onChanged(); }, icon: const Icon(Icons.remove_circle_outline)),
                Text('$qty'), IconButton(tooltip: 'Adedi artır', onPressed: qty >= p.stock ? null : () { shop.add(p); onChanged(); }, icon: const Icon(Icons.add_circle_outline))]),
            ])), IconButton(tooltip: 'Ürünü kaldır', onPressed: () { shop.remove(p); onChanged(); }, icon: const Icon(Icons.delete_outline)),
          ]));
        })),
      Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Divider(), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Toplam', style: TextStyle(fontSize: 16)), Text(money(shop.total(products)), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))]),
        const SizedBox(height: 8), Text('Eğitim demosu · Gerçek ödeme alınmaz.', style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12)), const SizedBox(height: 14),
        FilledButton(onPressed: () async {
          final approved = await showDialog<bool>(context: context, builder: (context) => AlertDialog(title: const Text('Demo sipariş'), content: Text('${shop.count} adet ürün için ${money(shop.total(products))} tutarında simülasyon oluşturulsun mu? Gerçek sipariş veya ödeme yapılmaz.'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Vazgeç')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Onayla'))]));
          if (approved == true && context.mounted) { shop.cart.clear(); onChanged(); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo sipariş tamamlandı.'))); }
        }, child: const Text('Demo siparişi tamamla')),
      ])),
    ]);
  }
}
