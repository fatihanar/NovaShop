// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/detail.dart';

void main() => runApp(const NovaShop());

class NovaShop extends StatefulWidget {
  const NovaShop({super.key});
  @override
  State<NovaShop> createState() => _NovaShopState();
}
class _NovaShopState extends State<NovaShop> {
  bool dark = false;
  ThemeData theme(Brightness brightness) {
    final colors = ColorScheme.fromSeed(seedColor: const Color(0xff236657), brightness: brightness);
    return ThemeData(useMaterial3: true, colorScheme: colors,
      scaffoldBackgroundColor: brightness == Brightness.light ? const Color(0xfffafaf7) : colors.surface,
      appBarTheme: AppBarTheme(backgroundColor: brightness == Brightness.light ? const Color(0xfffafaf7) : colors.surface, scrolledUnderElevation: 0),
      inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: colors.surfaceContainerHighest.withAlpha(100), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: const Size(0, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
    );
  }
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'NovaShop', debugShowCheckedModeBanner: false,
    theme: theme(Brightness.light), darkTheme: theme(Brightness.dark), themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    home: HomeScreen(onTheme: () => setState(() => dark = !dark)),
    onGenerateRoute: (settings) {
      if (settings.name == '/detail' && settings.arguments is DetailArgs) {
        return MaterialPageRoute(settings: settings, builder: (_) => DetailScreen(args: settings.arguments as DetailArgs));
      }
      return null;
    });
}
