# 📱 Mini Katalog Uygulaması

Flutter haftalık eğitiminin **bitirme projesi**. Temel seviyede, profesyonel
görünümlü bir **teknoloji ürün kataloğu** mobil uygulaması.

> Yalnızca `material.dart` ve Flutter'ın dahili API'leri kullanılmıştır —
> **ekstra paket yoktur** (eğitim kapsamı gereği).

## 📝 Kısa Açıklama

Uygulama; ürünleri bir **GridView** içinde kart tabanlı olarak listeler,
ürün **detay sayfasına** geçiş yapar ve basit bir **sepet** mantığı sunar.
Ürün verileri lokal bir **JSON** dosyasından (API simülasyonu) okunur.

## 🛠️ Kullanılan Flutter Sürümü

| Araç | Sürüm |
|------|-------|
| Flutter | 3.44.2 (stable) |
| Dart | 3.12.2 |

## ✨ Özellikler

- 🏠 **Ana sayfa / Ürün listesi** — `GridView` ile kart tabanlı tasarım, banner görseli
- 🔎 **Arama ve kategori filtresi** (`ChoiceChip`)
- 📄 **Ürün detay sayfası** — `Navigator` + **Route Arguments** ile veri taşıma, `Hero` animasyonu
- 🛒 **Sepet** — `ValueNotifier` ile basit state güncelleme (ekle / adet artır-azalt / toplam)
- 🗂️ **JSON simülasyonu** — model sınıfı + `fromJson`, `rootBundle` ile asset okuma
- 🖼️ **Asset yönetimi** — yerel görseller ve JSON verisi

## ▶️ Çalıştırma Adımları

```bash
# 1. Depoyu klonla
git clone https://github.com/mevlutcanuyulmaz/<repo-adi>.git
cd <repo-adi>

# 2. Bağımlılıkları indir
flutter pub get

# 3. Bir emülatör/cihaz bağlıyken çalıştır
flutter run
```

> Gereksinim: Flutter SDK 3.44+ ve bir Android emülatörü (örn. Pixel_6) veya fiziksel cihaz.

## 📁 Proje Klasör Yapısı

```
lib/
├── main.dart                       # Uygulama girişi (MaterialApp)
├── models/
│   ├── product.dart                # Ürün modeli (fromJson/toJson)
│   └── cart_item.dart              # Sepet kalemi
├── data/
│   └── product_repository.dart     # JSON asset'ten veri okuma (API simülasyonu)
├── services/
│   └── cart_service.dart           # Sepet state yönetimi (ValueNotifier)
├── screens/
│   ├── home_screen.dart            # Ana sayfa + GridView
│   ├── product_detail_screen.dart  # Ürün detayı (Route Arguments)
│   └── cart_screen.dart            # Sepet ekranı
├── widgets/
│   └── product_card.dart           # Ürün kartı
├── theme/
│   └── app_theme.dart              # Tema/renkler
└── utils/
    └── format.dart                 # Fiyat biçimlendirme
assets/
├── data/products.json              # Ürün verisi
└── images/                         # Banner ve ürün görselleri
```

## 📸 Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet | Sepet Rozeti |
|-----------|-------------|-------|--------------|
| ![Ana Sayfa](screenshots/01_home.png) | ![Detay](screenshots/02_detail.png) | ![Sepet](screenshots/03_cart.png) | ![Rozet](screenshots/04_home_badge.png) |

## 🎯 Proje Çıktıları

- Çalışan bir "Mini Katalog Uygulaması"
- Ana sayfa – ürün listesi – ürün detayı ekran yapısı
- Sayfa geçişleri (Navigator) ve Route Arguments kullanımı
- GridView ile kart tabanlı tasarım
- Basit state güncelleme örneği (sepet)
- Doğru proje klasör yapısı ve asset yönetimi

---
*Hazırlayan: Mevlüt Can Uyulmaz*
