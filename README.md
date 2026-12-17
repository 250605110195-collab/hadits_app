# 📖 Hadits Modern

Aplikasi mobile berbasis Flutter yang memudahkan pengguna mencari, membaca, dan menyimpan hadits dalam bahasa Arab beserta terjemahan Bahasa Indonesia.

Project ini dikembangkan sebagai pengembangan aplikasi Ujian Tengah Semester (UTS) untuk memenuhi tugas Ujian Akhir Semester (UAS) mata kuliah Pemrograman Mobile.

## 👨‍💻 Identitas Pengembang

- **Nama:** Muhammad Rifqy Alfiansyah
- **NIM:** 250605110195
- **Program Studi:** Teknik Informatika
- **Platform:** Android
- **Framework:** Flutter

## ✨ Fitur Aplikasi

### Fitur Utama (Pengembangan UTS)
- Menampilkan halaman utama Hadits Modern.
- Pencarian hadits berdasarkan kata kunci.
- Menampilkan kategori populer:
  - Makan
  - Shalat
  - Bersuci
  - Akhlak
- Menampilkan daftar hadits.
- Menampilkan detail hadits dalam teks Arab dan terjemahan Bahasa Indonesia.

### Fitur Pengembangan UAS
- **Tambah Favorit:** Pengguna dapat menyimpan hadits pilihan.
- **Halaman Hadits Favorit:** Menampilkan daftar hadits yang telah disimpan.
- **Hapus Favorit:** Pengguna dapat menghapus hadits dari daftar favorit.
- **Penyimpanan Lokal:** Data favorit disimpan menggunakan SharedPreferences sehingga tetap tersedia setelah aplikasi ditutup dan dibuka kembali.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Kegunaan |
|---|---|
| Flutter | Framework pengembangan aplikasi |
| Dart | Bahasa pemrograman |
| REST API | Mengambil data hadits |
| HTTP | Menghubungkan aplikasi dengan API |
| SharedPreferences | Penyimpanan data favorit secara lokal |
| Google Fonts | Pengaturan tipografi aplikasi |

## 📂 Struktur Project

```text
hadits_app/
├── lib/
│   ├── models/
│   │   └── hadits_model.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── list_screen.dart
│   │   ├── detail_screen.dart
│   │   └── favorites_screen.dart
│   ├── services/
│   │   ├── api_service.dart
│   │   └── favorite_service.dart
│   └── main.dart
├── test/
├── android/
├── ios/
├── web/
├── pubspec.yaml
└── README.md
```

## 💾 Mekanisme Penyimpanan Lokal

Aplikasi menggunakan package **SharedPreferences** untuk menyimpan data hadits favorit pada perangkat pengguna.

Alur penyimpanan:
1. Pengguna membuka detail hadits.
2. Pengguna menekan ikon hati untuk menyimpan hadits.
3. Data hadits diubah menjadi format JSON.
4. Data disimpan secara lokal melalui `FavoriteService`.
5. Halaman Hadits Favorit mengambil dan menampilkan data yang tersimpan.
6. Pengguna dapat menghapus hadits dari daftar favorit.

Penyimpanan dilakukan secara lokal pada perangkat dan tidak memerlukan akun pengguna.

## 🚀 Cara Menjalankan Project

### Persyaratan
- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator atau perangkat Android

### Instalasi

Clone repository:

```bash
git clone https://github.com/250605110195-collab/hadits_app.git
```

Masuk ke direktori project:

```bash
cd hadits_app
```

Install dependencies:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

## 📸 Dokumentasi Aplikasi

Screenshot berikut merupakan dokumentasi tampilan dan pengujian fitur aplikasi.

### 1. Halaman Utama

<!-- Masukkan screenshot halaman utama di docs/screenshots/home.png -->

![Halaman Utama](docs/screenshots/home.png)

### 2. Detail Hadits dan Tambah Favorit

<!-- Masukkan screenshot detail hadits dengan ikon favorit di docs/screenshots/detail_favorite.png -->

![Detail Hadits](docs/screenshots/detail_favorite.png)

### 3. Halaman Hadits Favorit

<!-- Masukkan screenshot daftar favorit di docs/screenshots/favorites.png -->

![Halaman Hadits Favorit](docs/screenshots/favorites.png)

### 4. Hapus Hadits Favorit

<!-- Masukkan screenshot setelah hadits dihapus di docs/screenshots/delete_favorite.png -->

![Hapus Hadits Favorit](docs/screenshots/delete_favorite.png)

## 🧪 Pengujian Aplikasi

Pengujian dilakukan untuk memastikan aplikasi dapat berjalan dan fitur-fitur berfungsi dengan baik.

Perintah pengujian Flutter:

```bash
flutter analyze
```

```bash
flutter test
```

```bash
flutter run
```

Pengujian fitur meliputi:
- Menampilkan halaman utama.
- Melakukan pencarian hadits.
- Membuka detail hadits.
- Menambahkan hadits ke favorit.
- Menampilkan data favorit.
- Menghapus hadits dari favorit.
- Memastikan data favorit tetap tersimpan setelah aplikasi dibuka kembali.

## 📚 Sumber Data

Data hadits diperoleh melalui REST API yang digunakan pada file `lib/services/api_service.dart`.

Nama penyedia API dan URL dokumentasi perlu dicantumkan sesuai dengan sumber API yang benar-benar digunakan dalam project.

## 📌 Pengembangan Selanjutnya

Beberapa pengembangan yang dapat dilakukan:
- Menambahkan fitur berbagi hadits.
- Menambahkan pengingat membaca hadits.
- Menambahkan fitur kategori yang lebih lengkap.
- Mengembangkan tampilan aplikasi agar lebih interaktif.

---

**Hadits Modern**  
Dikembangkan oleh Muhammad Rifqy Alfiansyah  
Program Studi Teknik Informatika  
