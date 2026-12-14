// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool favorite;
  final VoidCallback onOpen, onFavorite, onAdd;
  const ProductCard({super.key, required this.product, required this.favorite,
    required this.onOpen, required this.onFavorite, required this.onAdd});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero, clipBehavior: Clip.antiAlias, elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: colors.outlineVariant)),
      child: InkWell(onTap: onOpen, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Stack(fit: StackFit.expand, children: [
          Image.asset(product.image, fit: BoxFit.cover),
          Positioned(top: 7, right: 7, child: IconButton.filledTonal(
            tooltip: favorite ? 'Favoriden çıkar' : 'Favorilere ekle',
            onPressed: onFavorite, icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, size: 19))),
        ])),
        Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(product.category, style: TextStyle(fontSize: 11, color: colors.onSurfaceVariant)),
          const SizedBox(height: 3),
          Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          Row(children: [Expanded(child: Text(money(product.price), style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: colors.primary))),
            IconButton(tooltip: 'Sepete ekle', onPressed: product.stock == 0 ? null : onAdd, icon: const Icon(Icons.add_shopping_cart_outlined, size: 20))]),
        ])),
      ])),
    );
  }
}
