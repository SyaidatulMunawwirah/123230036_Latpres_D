# Latres Shop

Project Flutter untuk latihan responsi IF-D. Aplikasi ini adalah toko online
sederhana yang mengambil data produk dari API eksternal DummyJSON.

## Ketentuan Login

- Username bebas diisi oleh user.
- Password harus sama dengan NIM.
- Password default aplikasi ini adalah `123230036`.
- Nilai password NIM ada di `lib/core/app_config.dart`.

Password juga bisa diatur saat menjalankan aplikasi:

```bash
flutter run --dart-define=NIM_PASSWORD=NIM_KAMU
```

## Fitur

- Login dengan username dan password NIM.
- Session login tersimpan dengan Shared Preferences.
- User yang sudah login langsung masuk ke halaman utama selama belum logout.
- Bottom navigation berisi Home dan Profile.
- Home menampilkan username, tombol Cart, dan list produk dari
  `https://dummyjson.com/products`.
- Detail produk menampilkan informasi lengkap produk, kontrol quantity, dan
  tombol Add to Cart.
- Cart tersimpan di local database Hive.
- Isi cart dipisahkan berdasarkan username yang login.
- Item cart dapat dihapus.
- Profile menampilkan username, deskripsi aplikasi, dan tombol logout.

## Library

- `http` untuk request API eksternal.
- `shared_preferences` untuk menyimpan session login.
- `hive` dan `hive_flutter` untuk local database cart.

## Struktur Folder

```text
lib/
  core/
    app_config.dart          Konfigurasi password NIM.
  models/
    product.dart             Model data produk dari API.
    cart_item.dart           Model data item cart lokal.
  screens/
    login_screen.dart        Halaman login.
    main_shell.dart          Bottom navigation Home dan Profile.
    home_screen.dart         Halaman list produk.
    detail_screen.dart       Halaman detail produk dan Add to Cart.
    cart_screen.dart         Halaman cart per username.
    profile_screen.dart      Halaman profile dan logout.
  services/
    auth_service.dart        Session login Shared Preferences.
    product_service.dart     Request produk dari DummyJSON.
    cart_service.dart        Operasi cart dengan Hive.
  utils/
    formatters.dart          Helper format harga.
  widgets/
    info_row.dart            Widget baris informasi detail.
    product_image.dart       Widget gambar produk.
  main.dart                  Inisialisasi Hive dan root aplikasi.
```

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

Untuk kebutuhan pengumpulan, buat repository GitHub dengan format nama:

```text
nim_latres_D
```
