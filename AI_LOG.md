# AI_LOG.md

## AI Log Project CleanRoom

**Nama:** Maharani Mutya Eka Pratiwi  
**Project:** CleanRoom – Aplikasi Pengelolaan Jadwal Kebersihan  
**Role:** Role 1 – CRUD  
**Branch:** `fitur-crud`  
**Teknologi:** Flutter, Dart, SQLite, Riverpod

## 1. Tools AI yang Digunakan

1. **ChatGPT**  
   Digunakan untuk membantu memahami konsep CRUD, menyusun struktur kode, memperbaiki error, dan menjelaskan fungsi setiap file pada project CleanRoom.

2. **GitHub Copilot (jika digunakan)**  
   Digunakan untuk membantu memberikan saran kode selama proses pemrograman.

## 2. Prompt yang Digunakan

Beberapa prompt yang digunakan selama pengerjaan project CleanRoom, yaitu:

1. Bagaimana membuat model CleaningTask pada aplikasi Flutter?
2. Bagaimana membuat database SQLite menggunakan sqflite?
3. Bagaimana membuat tabel cleaning_tasks beserta field yang dibutuhkan?
4. Bagaimana membuat abstract repository untuk operasi CRUD?
5. Bagaimana mengimplementasikan fungsi tambah, tampil, edit, dan hapus data?
6. Bagaimana membuat FakeRepository untuk pengujian tanpa menggunakan database asli?
7. Bagaimana menghubungkan repository dengan ViewModel pada aplikasi CleanRoom?
8. Bagaimana memperbaiki error saat menjalankan aplikasi Flutter di Android dan Chrome?

## 3. Bagian Kode yang Diterima dari AI

Beberapa bagian kode yang digunakan dengan bantuan AI antara lain:

1. **Model CleaningTask**  
   Membantu menyusun model untuk menyimpan data aktivitas kebersihan, seperti nama aktivitas, area, deskripsi, tanggal, waktu, status, dan prioritas.

2. **Database Helper**  
   Membantu membuat database SQLite dan tabel cleaning_tasks sebagai tempat penyimpanan data aktivitas kebersihan.

3. **Abstract Repository**  
   Membantu menyusun fungsi-fungsi yang digunakan sebagai dasar operasi CRUD.

4. **CleaningRepositoryImpl**  
   Membantu membuat implementasi repository untuk menjalankan operasi tambah, tampil, edit, dan hapus data menggunakan SQLite.

5. **FakeCleaningRepository**  
   Membantu membuat repository sementara yang digunakan untuk pengujian tanpa harus menggunakan database asli.

## 4. Bagian Kode yang Diubah

Beberapa bagian kode mengalami penyesuaian selama proses pengerjaan, yaitu:

1. **Model CleaningTask**  
   Atribut model disesuaikan dengan kebutuhan aplikasi dan hasil kesepakatan kelompok.

2. **Database Helper**  
   Struktur tabel dan field disesuaikan agar sesuai dengan data yang dibutuhkan aplikasi CleanRoom.

3. **Repository**  
   Fungsi CRUD disesuaikan dengan model dan struktur database yang digunakan.

4. **FakeRepository**  
   Data sementara disesuaikan dengan struktur CleaningTask agar dapat digunakan untuk pengujian.

5. **Konfigurasi Database**  
   Konfigurasi SQLite disesuaikan agar aplikasi dapat dijalankan pada platform Android dan Web.

## 5. Bagian Kode yang Ditolak

Beberapa saran kode dari AI tidak digunakan karena:

1. Struktur field yang diberikan tidak sesuai dengan hasil kesepakatan kelompok.
2. Implementasi kode tidak sesuai dengan struktur folder project yang sudah dibuat.
3. Solusi konfigurasi database belum sesuai dengan kebutuhan platform Android dan Web.

## 6. Hasil Penggunaan AI

Penggunaan AI membantu proses pengerjaan Role 1, terutama dalam memahami konsep CRUD, pembuatan model, pengelolaan database SQLite, dan implementasi repository.

Kode yang diberikan AI tidak langsung digunakan seluruhnya. Beberapa bagian diperiksa dan disesuaikan kembali dengan struktur project, kebutuhan aplikasi, dan kesepakatan kelompok.

Pengujian dilakukan untuk memastikan fungsi tambah, tampil, edit, dan hapus data dapat berjalan sesuai kebutuhan.

## 7. Kesimpulan

AI digunakan sebagai alat bantu selama proses pengembangan aplikasi CleanRoom, bukan sebagai pengganti proses pemrograman. Setiap kode yang digunakan diperiksa, dipahami, dan disesuaikan kembali agar sesuai dengan tugas Role 1 (CRUD).



## AI_LOG – Anggota 2 (ViewModel) 
-Nama : Zakiyyah maulidana salsabil
-branch: feature/viewmodel

### 1. Identitas Penggunaan AI
- Nama AI: ChatGPT
- Peran anggota: Anggota 2 – ViewModel
- Proyek: CleanRoom
- Teknologi: Flutter, Dart, Riverpod

### 2. Tujuan Penggunaan AI
AI digunakan sebagai alat bantu dalam memahami, mengembangkan, dan menguji bagian ViewModel pada aplikasi CleanRoom.

### 3. Prompt yang Digunakan
Beberapa prompt yang digunakan selama pengerjaan:
1. Membantu mengerjakan bagian ViewModel sesuai pembagian tugas Anggota 2.
2. Membantu membuat ViewModel menggunakan Riverpod.
3. Membantu menghubungkan ViewModel dengan Abstract Repository.
4. Membantu membuat validasi input dan business logic.
5. Membantu membuat unit test ViewModel menggunakan FakeRepository.
6. Membantu memeriksa kesalahan melalui `flutter analyze` dan `flutter test`.
7. Membantu memahami proses Git commit dan push ke GitHub.

### 4. Kode dari AI yang Digunakan dan Dimodifikasi
Bantuan AI digunakan dalam pengembangan:
- `lib/viewmodels/cleaning_task_viewmodel.dart`
- `test/viewmodels/cleaning_task_viewmodel_test.dart`
- Pengaturan Riverpod pada `lib/main.dart`.

Kode disesuaikan dengan struktur proyek, nama class, Repository, dan kesepakatan kontrak kelompok.

### 5. Kode atau Saran yang Tidak Digunakan
Saran untuk mengganti tampilan utama aplikasi pada `main.dart` tidak diterapkan karena tampilan aplikasi merupakan bagian pekerjaan Anggota 3 (View). Perubahan dibatasi pada pemasangan `ProviderScope` untuk Riverpod.

### 6. Pengujian
Pengujian dilakukan menggunakan perintah:
- `flutter test`
- `flutter test test/viewmodels/cleaning_task_viewmodel_test.dart`
- `flutter analyze`

Hasil pengujian terakhir:
- 7 test berhasil.
- Tidak ditemukan masalah pada `flutter analyze`.

### 7. Kesimpulan
AI digunakan sebagai alat bantu selama pengerjaan ViewModel. Kode yang digunakan diperiksa dan disesuaikan dengan kebutuhan proyek CleanRoom. Pengujian dilakukan untuk memastikan fungsi ViewModel berjalan sesuai kebutuhan.



## AI Log Project CleanRoom

**Nama:** Indra Novita Artika Devi  
**Project:** CleanRoom – Aplikasi Pengelolaan Jadwal Kebersihan  
**Role:** Member 3 – View  
**Branch:** `feature/view`  
**Teknologi:** Flutter, Dart, Material UI, Riverpod

## 1. Tools AI yang Digunakan
**ChatGPT**
Saya menggunakan ChatGPT sebagai teman diskusi selama mengerjakan bagian View. Biasanya saya bertanya ketika mengalami kesulitan memahami kode, membuat tampilan halaman, menghubungkan navigasi, atau menemukan penyebab error saat menjalankan aplikasi.

## 2. Prompt yang Digunakan
Beberapa pertanyaan yang pernah saya ajukan selama pengerjaan project:
1. Bagaimana cara membuat tampilan Dashboard pada Flutter?
2. Bagaimana cara menampilkan data jadwal kebersihan di halaman daftar?
3. Bagaimana cara menghubungkan halaman Dashboard, Daftar Jadwal, dan Detail Jadwal?
4. Bagaimana cara menampilkan detail dari jadwal yang dipilih?
5. Bagaimana membuat form untuk menambah dan mengedit jadwal?
6. Mengapa tampilan Flutter mengalami error atau overflow?
7. Bagaimana cara menggunakan Riverpod untuk menampilkan perubahan data pada halaman?
8. Bagaimana cara menjalankan dan memperbaiki pengujian widget?

## 3. Bagian Kode yang Dibantu AI
Selama pengerjaan, ada beberapa bagian yang saya diskusikan dengan AI, di antaranya:
1. **Dashboard Screen**  
   Membantu memahami penyusunan halaman utama, termasuk tombol navigasi menuju daftar jadwal.
2. **Task List Screen**  
   Membantu menampilkan daftar kegiatan kebersihan dan mengatur tampilan ketika belum ada data.
3. **Task Detail Screen**  
   Membantu memahami cara menampilkan informasi dari jadwal yang dipilih pengguna.
4. **Task Form Screen**  
   Membantu menyusun komponen form untuk mengisi dan mengubah informasi jadwal kebersihan.
5. **Widget Testing**  
   Membantu memahami cara menguji tampilan halaman dan memastikan fitur pada bagian View berjalan dengan baik.

## 4. Bagian Kode yang Mengalami Perubahan
Selama proses pengerjaan, beberapa kode perlu diperbaiki dan disesuaikan, seperti:
1. **Dashboard Screen**  
   Memperbaiki susunan tampilan agar lebih rapi dan tidak mengalami overflow.
2. **Task List Screen**  
   Menyesuaikan tampilan daftar serta menambahkan navigasi menuju halaman detail.
3. **Task Detail Screen**  
   Memperbaiki alur ketika pengguna memilih salah satu jadwal untuk melihat informasinya.
4. **Task Form Screen**  
   Menyesuaikan tampilan form agar bisa digunakan untuk menambah maupun mengedit jadwal.
5. **Widget Testing**  
   Menyesuaikan pengujian dengan halaman dan kondisi aplikasi yang sebenarnya.

## 5. Saran AI yang Tidak Digunakan
Tidak semua saran dari AI langsung diterapkan. Ada beberapa hal yang perlu disesuaikan, misalnya:
1. Kode yang diberikan terkadang berbeda dengan susunan folder project.
2. Beberapa contoh tampilan kurang sesuai dengan desain yang sudah digunakan.
3. Ada solusi yang perlu diperbaiki lagi agar cocok dengan penggunaan Riverpod dan kode dari anggota kelompok lainnya.

## 6. Hasil Penggunaan AI
Dengan bantuan AI, saya lebih terbantu dalam memahami fungsi setiap halaman dan bagaimana halaman-halaman tersebut saling terhubung.

Saya juga mendapatkan bantuan ketika menemukan error, terutama saat memperbaiki tampilan, mengatur navigasi, dan menjalankan pengujian.

Setelah beberapa kali melakukan perbaikan dan pengujian, bagian View berhasil dijalankan sesuai alur aplikasi. Pengujian widget terakhir juga berhasil dengan 9 test passed.

## 7. Kesimpulan
Selama mengerjakan bagian View pada project CleanRoom, ChatGPT cukup membantu ketika saya mengalami kesulitan dalam memahami dan memperbaiki kode. Namun, setiap saran tetap perlu diperiksa dan disesuaikan dengan kebutuhan project. Dari proses ini, saya juga menjadi lebih memahami cara kerja tampilan Flutter dan hubungan navigasi antarhalaman.