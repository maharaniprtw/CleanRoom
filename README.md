# CleanRoom

## 1. Deskripsi Aplikasi

CleanRoom merupakan aplikasi berbasis Flutter yang digunakan untuk membantu pengguna mengatur jadwal kegiatan kebersihan. Aplikasi ini menyediakan fitur untuk menambahkan, melihat, mengubah, dan menghapus jadwal kebersihan, serta mengatur status dan prioritas kegiatan.

## 2. Anggota Kelompok dan Pembagian Peran

| No. |         Nama Anggota         |   Peran   |           Tanggung Jawab              |
| 1.  | [Maharani Mutya Eka Pratiwi] | Anggota 1 | Model, Database, Repository, dan CRUD |
| 2.  | [Zakiyya Maulidana Salsabil] | Anggota 2 |    ViewModel dan State Management     |
| 3.  | [Indra Novita Artika Devi]   | Anggota 3 |   UI, Halaman Aplikasi, dan Widget    |

## 3. Teknologi yang Digunakan

- Flutter
- Dart
- SQLite
- Riverpod
- VS Code

## 4. Struktur Folder

```text
lib/
├── models/
│   └── cleaning_task.dart
│
├── data/
│   └── repositories/
│       ├── cleaning_repository.dart
│       ├── cleaning_repository_impl.dart
│       └── fake_cleaning_repository.dart
│
├── resources/
│   └── database_helper.dart
│
├── viewmodels/
├── views/
└── main.dart

test/
```

## 5. Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang.
2. Buka folder proyek CleanRoom di VS Code.
3. Buka terminal pada folder proyek.
4. Jalankan perintah berikut:

```bash
flutter pub get
```

5. Periksa perangkat yang tersedia:

```bash
flutter devices
```

6. Jalankan aplikasi:

```bash
flutter run
```

## 6. Cara Menjalankan Testing

Untuk menjalankan seluruh unit test dan widget test, gunakan perintah:

```bash
flutter test
```

Untuk memeriksa kode dan menemukan kemungkinan error:

```bash
flutter analyze
```

## 7. Screenshot Aplikasi


## 7. Screenshot Aplikasi

### Halaman Dashboard
![Dashboard](<lib/Screenshot/gambar1 tampilan.png>)

### Halaman Tambah Jadwal
![Tambah Jadwal](<lib/Screenshot/gambar2 tambah jadwal.png>)

### Halaman Detail Kegiatan
![Detail Kegiatan](lib/Screenshot/gambar3.png)

### Halaman Validasi
![Validasi](<lib/Screenshot/gambar4 validasi .png>)

### Ubah Status
![Ubah Status](lib/Screenshot/gambar5.png)

### Halaman Daftar Jadwal
![Daftar Jadwal](<lib/Screenshot/gambar6 daftar jadwal.png>)

### Detail Jadwal
![Detail Jadwal](lib/Screenshot/gambar7.png)

### Edit Jadwal
![Edit Jadwal](lib/Screenshot/gambar8.png)

### Hapus Jadwal
![Hapus Jadwal](lib/Screenshot/gambar9.png)

### Lanjutan Screenshot 7
![Lanjutan Screenshot 7](<lib/Screenshot/lanjutan gambar7.png>)

## 8. Fitur Aplikasi

- Menambahkan jadwal kegiatan kebersihan.
- Menampilkan daftar kegiatan kebersihan.
- Mengubah data kegiatan.
- Menghapus kegiatan.
- Mengatur status kegiatan.
- Mengatur prioritas kegiatan (Rendah, Sedang, Tinggi).
- Menyimpan data menggunakan SQLite.

## 9. Database

Aplikasi menggunakan SQLite dengan nama database `cleanroom.db` dan tabel `cleaning_tasks`.

Tabel memiliki sembilan field:
1. id
2. activity_name
3. area
4. description
5. scheduled_date
6. scheduled_time
7. status
8. priority
9. created_at