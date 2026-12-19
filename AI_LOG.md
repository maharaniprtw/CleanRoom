# AI_LOG.md

## AI_LOG – Anggota 2 (ViewModel)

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