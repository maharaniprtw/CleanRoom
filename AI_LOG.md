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
