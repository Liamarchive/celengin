# Celengin

**Celengin** adalah aplikasi pencatat keuangan pribadi (*personal finance tracker*) berbasis digital yang dirancang untuk membantu pengguna mengelola pemasukan, pengeluaran, serta memantau saldo tabungan harian secara praktis dan terstruktur.

---

## Fitur & Fungsi Utama

* **Pencatatan Pemasukan dan Pengeluaran:** Membantu pengguna memantau aktivitas keuangan melalui daftar transaksi yang ditampilkan berdasarkan jenis transaksi, nominal, dan tanggal.
* **Manajemen Akun & Profil:** Fitur registrasi, *login*, serta pengelolaan data profil pengguna.
* **Riwayat & Penambahan Transaksi:** Tampilan dasbor, riwayat transaksi, dan form input transaksi baru yang terhubung ke basis data.

---

## Struktur Proyek

```text
celengin-main/
├── api/
├── backend/
├── database/
│   ├── add_others_category.sql
│   └── celengin_db.sql
├── lib/
│   ├── data/
│   │   ├── categories.dart
│   │   └── dummy_data.dart
│   ├── models/
│   │   ├── transaction_model.dart
│   │   └── user_model.dart
│   ├── screens/
│   │   ├── add_transaction_screen.dart
│   │   ├── history_screen.dart
│   │   ├── home_screen.dart
│   │   ├── login_screen.dart
│   │   ├── main_shell.dart
│   │   ├── profile_screen.dart
│   │   └── register_screen.dart
│   ├── services/
│   ├── state/
│   ├── theme/
│   ├── utils/
│   ├── widgets/
│   └── main.dart
└── pubspec.yaml
```

---

## Cara Menjalankan Proyek

1. Siapkan Database & Backend:
   * Nyalakan layanan database dan web server lokal (misalnya melalui XAMPP).
   * Buat/impor skema basis data dari folder `database/` (`celengin_db.sql` dan `add_others_category.sql` bila diperlukan)[cite: 15, 16].
   * Pastikan *endpoint* API/backend aktif dan dapat diakses oleh aplikasi.
2. Jalankan Aplikasi Flutter:
   * Buka folder proyek di editor/IDE (seperti Visual Studio Code)[cite: 14].
   * Ambil dependensi paket:
     ```bash
     flutter pub get
     ```
   * Jalankan aplikasi pada emulator atau perangkat target:
     ```bash
     flutter run

## Kontributor Kelompok

Proyek ini dikembangkan secara kolaboratif oleh 8 kontributor:

1. Enjelica Anggryan (09021382429127)
2. Hilya Rosidah (09021182429020)
3. Farisya Satya Utami (09021382429140)
4. Amanda Alya Nur Afla (09021182429010)
5. Adventha Dwi Cristia (09021382429133)
6. Annisa Ayu Fadhilah (09021182429023)
7. Sazkiya Sayandra Saimona (09021282429054)
8. Irmanda Wulandari (09021382429131)
