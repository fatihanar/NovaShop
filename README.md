# NovaShop — Mini Katalog Uygulaması

Flutter ve Dart ile hazırlanmış eğitim amaçlı, çevrimdışı çalışan mobil ürün kataloğu. Tasarım: sade yeşil/krem Material 3 teması. Gerçek ödeme veya sunucu bağlantısı yoktur.

## Flutter sürümü

Hedef: Flutter 3.50.1 (kullanıcının daha önce bildirdiği ortam); Dart 3.4+ uyumlu dil yapısı. Bu paketin oluşturulduğu ortamda Flutter SDK yoktur; gerçek çalıştırma sürümü ve test sonuçları henüz doğrulanmadı. `flutter --version` ile doğrulayın.

## Kurulum

ZIP'i açın. Windows'ta `KURULUM.cmd` dosyasını çalıştırın. Dosya Android/iOS/Windows platform iskeletini Flutter ile oluşturur, paketleri çözer, analiz ve testleri başlatır. Mevcut kaynak dosyalarını korumak için `flutter create` komutunda `--overwrite` kullanılmaz. Alternatif terminal adımları:

```sh
flutter create --platforms=android,ios,windows --project-name novashop --org com.novashop .
flutter pub get
flutter analyze
flutter test
flutter devices
flutter run
```

Android Studio'da bir emülatör başlatın veya USB hata ayıklaması açık Android cihaz bağlayın. iOS derlemesi macOS ve Xcode gerektirir. Windows önizlemesi için `flutter run -d windows` kullanılabilir (Visual Studio C++ masaüstü araçları gerekir).

## Özellikler

- 8 kurgusal ürün, 4 kategori; yerel JSON ve PNG asset yönetimi.
- GridView.builder ürün kartları, ListView.builder sepet listesi.
- Navigator.pushNamed, Route Arguments, MaterialPageRoute ile ürün detayı.
- Arama, kategori filtresi, fiyat sıralaması ve favoriler.
- Sepete ekleme, stok sınırı, adet değiştirme, çıkarma ve toplam tutar.
- Boş durumlar, demo sipariş onayı, açık/koyu tema.
- `Product.fromJson` / `toJson`, `StatefulWidget`, `setState`.
- Ek üçüncü taraf Flutter paketi yoktur. `flutter_test` Flutter SDK ile gelir.

## Yapı

- `lib/main.dart`: tema ve route tanımı
- `lib/models/`: ürün modeli ve sepet/favori mantığı
- `lib/screens/`: katalog, ürün detayları, sepet
- `lib/widgets/`: yeniden kullanılabilir ürün kartı
- `assets/data/`: yerel JSON; `assets/images/`: özgün çizim tarzı ürün görselleri
- `test/`: model, sepet ve widget testleri

Ürün adları, fiyatlar, özellikler ve stoklar kurgusaldır. Görseller özgün stilize ürün çizimleridir; gerçek ürün fotoğrafı değildir. Yönergedeki örnek API yerine çevrimdışı JSON simülasyonu tercih edilmiştir. Sepet ve favoriler uygulama açıkken saklanır, yeniden başlatıldığında sıfırlanır.

## Teslim durumu

Kaynak kod ve README hazır. Android/iOS çalıştırma, gerçek ekran görüntüleri ve GitHub public depo URL'i henüz tamamlanmadı. Önce kurulum ve testleri çalıştırın. Gerçek ekran görüntülerini `screenshots/` altında ekleyip public GitHub deposuna yükleyin. Ekran görüntüsü veya canlı test sonucu uydurulmamıştır.
