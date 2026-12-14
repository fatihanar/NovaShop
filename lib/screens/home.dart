import 'dart:convert';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/product.dart';
import '../models/shop_state.dart';
import '../widgets/product_card.dart';
import 'detail.dart';
import 'cart.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onTheme;
  const HomeScreen({super.key, required this.onTheme});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final shop = ShopState();
  final search = TextEditingController();
  List<Product> products = [];
  String category = 'Tümü', sort = 'Önerilen';
  int tab = 0;
  bool loading = true, failed = false;
  @override
  void initState() { super.initState(); load(); }
  @override
  void dispose() { search.dispose(); super.dispose(); }
  Future<void> load() async {
    try {
      final raw = await rootBundle.loadString('assets/data/products.json');
      final data = jsonDecode(raw) as List<dynamic>;
      if (mounted) setState(() { products = data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList(); loading = false; failed = false; });
    } catch (_) { if (mounted) setState(() { loading = false; failed = true; }); }
  }
  void refresh() { if (mounted) setState(() {}); }
  void add(Product p) {
    final ok = shop.add(p); refresh();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'Sepete eklendi' : 'Stok sınırına ulaşıldı'), duration: const Duration(seconds: 1)));
  }
  void open(Product p) => Navigator.pushNamed(context, '/detail', arguments: DetailArgs(p, shop, refresh));
  String normalize(String s) => s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  List<Product> get visible {
    final q = normalize(search.text.trim());
    final result = products.where((p) => (tab != 1 || shop.favorites.contains(p.id)) && (tab == 1 || category == 'Tümü' || p.category == category) && (tab == 1 || q.isEmpty || normalize('${p.name} ${p.category} ${p.description}').contains(q))).toList();
    if (sort == 'En düşük fiyat') result.sort((a,b) => a.price.compareTo(b.price));
    if (sort == 'En yüksek fiyat') result.sort((a,b) => b.price.compareTo(a.price));
    return result;
  }
  // GridView.builder ürünleri dinamik kartlara dönüştürür.
  Widget grid(BuildContext context, List<Product> list) => SliverToBoxAdapter(child: Padding(
    padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
    child: LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final columns = width >= 980 ? 4 : width >= 650 ? 3 : width < 310 ? 1 : 2;
      return GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        itemCount: list.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns, mainAxisSpacing: 12, crossAxisSpacing: 12, mainAxisExtent: 254),
        itemBuilder: (context, i) {
          final p = list[i];
          return ProductCard(product: p, favorite: shop.favorites.contains(p.id),
            onOpen: () => open(p), onFavorite: () { shop.toggleFavorite(p); refresh(); }, onAdd: () => add(p));
        });
    }),
  ));
  Widget catalog(BuildContext context) {
    final list = visible;
    final colors = Theme.of(context).colorScheme;
    return CustomScrollView(slivers: [
      if (tab == 0) SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Günlük hayatın için\nözenle seçildi.', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800, height: 1.15, letterSpacing: -1)),
        const SizedBox(height: 10), Text('Teknoloji, yaşam ve daha fazlası.', style: TextStyle(color: colors.onSurfaceVariant)), const SizedBox(height: 20),
        TextField(controller: search, onChanged: (_) => refresh(), decoration: InputDecoration(hintText: 'Ürün veya kategori ara', prefixIcon: const Icon(Icons.search), suffixIcon: search.text.isEmpty ? null : IconButton(tooltip: 'Aramayı temizle', onPressed: () { search.clear(); refresh(); }, icon: const Icon(Icons.close)))),
        const SizedBox(height: 18), ClipRRect(borderRadius: BorderRadius.circular(22), child: Container(height: 142, color: const Color(0xff183c38), child: Row(children: [
          const Expanded(flex: 3, child: Padding(padding: EdgeInsets.all(16), child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('NOVASHOP SELECT', style: TextStyle(color: Color(0xffb7e0c3), fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)), SizedBox(height: 7), Text('Masa başında\nyeni bir düzen.', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold, height: 1.15))]))),
          Expanded(flex: 2, child: Image.asset('assets/images/lamp.png', height: double.infinity, fit: BoxFit.cover)),
        ]))), const SizedBox(height: 20),
        const Text('Kategoriler', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)), const SizedBox(height: 10),
        SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: ['Tümü', ...products.map((p) => p.category).toSet()].map((c) => Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c)))).toList())),
      ]))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 6), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(tab == 1 ? 'Favori ürünlerin' : 'Ürünler', style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)), Text('${list.length} ürün', style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12))])),
        PopupMenuButton<String>(tooltip: 'Sırala', initialValue: sort, onSelected: (s) => setState(() => sort = s), itemBuilder: (_) => ['Önerilen', 'En düşük fiyat', 'En yüksek fiyat'].map((s) => PopupMenuItem(value: s, child: Text(s))).toList(), child: const Padding(padding: EdgeInsets.all(10), child: Row(children: [Icon(Icons.sort, size: 20), SizedBox(width: 5), Text('Sırala')]))),
      ]))),
      if (list.isEmpty) SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(42), child: Center(child: Column(children: [Icon(tab == 1 ? Icons.favorite_border : Icons.search_off, size: 48, color: colors.primary), const SizedBox(height: 12), Text(tab == 1 ? 'Henüz favori ürünün yok.' : 'Aramana uygun ürün bulunamadı.'), TextButton(onPressed: () { setState(() { tab = 0; search.clear(); category = 'Tümü'; }); }, child: const Text('Tüm ürünleri gör'))])))) else grid(context, list),
    ]);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(tab == 0 ? 'nova.shop' : tab == 1 ? 'Favoriler' : 'Sepetim', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -1)), actions: [IconButton(tooltip: 'Temayı değiştir', onPressed: widget.onTheme, icon: Icon(Theme.of(context).brightness == Brightness.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined)), const SizedBox(width: 8)]),
    body: loading ? const Center(child: CircularProgressIndicator()) : failed ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const Text('Katalog yüklenemedi.'), TextButton(onPressed: () { setState(() => loading = true); load(); }, child: const Text('Tekrar dene'))])) : tab == 2 ? CartScreen(products: products, shop: shop, onChanged: refresh, onBrowse: () => setState(() => tab = 0)) : catalog(context),
    bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (i) => setState(() => tab = i), destinations: [const NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Keşfet'), const NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favoriler'), NavigationDestination(icon: Badge(isLabelVisible: shop.count > 0, label: Text('${shop.count}'), child: const Icon(Icons.shopping_bag_outlined)), label: 'Sepet')]),
  );
}
