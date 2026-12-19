# Stok Kampus

Aplikasi Flutter/Dart untuk studi kasus inventaris perlengkapan kampus, mengikuti soal UTS Pemrograman Bergerak IF702.

## Menjalankan di Android Studio

1. Pilih **File → Open**, lalu buka folder `stok_kampus` yang berisi `pubspec.yaml`.
2. Pilih emulator Android yang sudah menyala atau HP dengan USB debugging aktif.
3. Jika dependensi belum terambil, jalankan `flutter pub get` di terminal proyek.
4. Buka `lib/main.dart` dan klik **Run ▶**. Bisa juga menjalankan `flutter run` dari terminal proyek.

## Akun demo

| Status | Username | Password | Akses |
| --- | --- | --- | --- |
| Admin | `admin` | `admin123` | Ringkasan, Inventaris, Kelola Stok |
| User | `user` | `user123` | Ringkasan dan Inventaris |

Pilih status yang sesuai dengan akun saat login. Akun ini untuk demo lokal. Perubahan stok bertahan selama aplikasi berjalan, termasuk saat berganti akun, dan kembali ke data awal setelah aplikasi dimulai ulang.

## Alur dan letak kode

- `lib/main.dart`: logo dan nama aplikasi tampil selama tiga detik, lalu masuk ke Login.
- `lib/auth_screens.dart`: Login memakai username, password, dan dropdown status. Login dan Register saling terhubung; tombol **Daftar** tidak melakukan aksi sesuai soal.
- `lib/dashboard_screen.dart`: Dashboard menampilkan username dan status, tombol Logout, serta tiga panel pada bottom navigation. Setiap panel berupa widget Flutter di dalam `IndexedStack`, sebagai padanan fragment. Admin bisa menambah dan mengurangi stok; User mendapat pesan jika memilih menu terkunci.
- `lib/models.dart`: akun demo dan data awal inventaris.

## Yang perlu ditunjukkan untuk lembar jawaban

Ambil screenshot Splash, Login, Register, Dashboard Admin (termasuk Kelola Stok), dan Dashboard User saat menu terkunci. Di video, tampilkan wajah sambil menjelaskan letak kode, perbedaan kedua peran, satu perubahan stok, dan alur Logout. Sertakan source code, screenshot, dan tautan video yang dapat diakses pada lembar jawaban. Isi identitas lalu simpan dengan format `NAMA NIM.pdf` sebelum diunggah ke LMS.
