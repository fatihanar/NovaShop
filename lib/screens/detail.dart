// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/shop_state.dart';

class DetailArgs {
  final Product product;
  final ShopState shop;
  final VoidCallback onChanged;
  const DetailArgs(this.product, this.shop, this.onChanged);
}
class DetailScreen extends StatefulWidget {
  final DetailArgs args;
  const DetailScreen({super.key, required this.args});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}
class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final p = widget.args.product;
    final shop = widget.args.shop;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Ürün detayları'), actions: [IconButton(
        tooltip: 'Favori', icon: Icon(shop.favorites.contains(p.id) ? Icons.favorite : Icons.favorite_border),
        onPressed: () { setState(() => shop.toggleFavorite(p)); widget.args.onChanged(); })]),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        ClipRRect(borderRadius: BorderRadius.circular(24), child: AspectRatio(aspectRatio: 1.2, child: Image.asset(p.image, fit: BoxFit.cover))),
        const SizedBox(height: 24), Text(p.category.toUpperCase(), style: TextStyle(color: colors.primary, fontWeight: FontWeight.w700, letterSpacing: 1.4, fontSize: 12)),
        const SizedBox(height: 8), Text(p.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10), Text(p.stock == 0 ? 'Stokta yok' : 'Stokta ${p.stock} adet', style: TextStyle(color: p.stock == 0 ? colors.error : colors.primary)),
        const SizedBox(height: 25), const Text('Ürün hakkında', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), Text(p.description, style: TextStyle(height: 1.6, color: colors.onSurfaceVariant)),
        const SizedBox(height: 24), const Text('Özellikler', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), Text(p.specs, style: TextStyle(height: 1.6, color: colors.onSurfaceVariant)),
      ]),
      bottomNavigationBar: SafeArea(child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
        Expanded(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Fiyat'), Text(money(p.price), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800))])),
        FilledButton.icon(onPressed: shop.quantity(p) >= p.stock ? null : () {
          setState(() => shop.add(p)); widget.args.onChanged();
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ürün sepete eklendi')));
        }, icon: const Icon(Icons.shopping_bag_outlined), label: Text(shop.quantity(p) >= p.stock ? 'Stok sınırı' : 'Sepete ekle')),
      ]))),
    );
  }
}
