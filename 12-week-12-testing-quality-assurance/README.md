# Minggu 12 — Pengujian dan Jaminan Kualitas (QA)

## Ringkasan

Pada Minggu 12, dilakukan pengujian dan jaminan kualitas (Quality Assurance/QA) pada aplikasi `campus_notify`. Pengujian ini bertujuan untuk memastikan setiap fitur berjalan sesuai dengan fungsinya.

Beberapa jenis pengujian yang dilakukan meliputi unit test untuk logika pencarian, unit test dependensi menggunakan fake repository, widget test untuk memeriksa tampilan empty state pada AI Chat, serta integration test untuk menguji alur aplikasi secara keseluruhan.

Seluruh proses pengujian dilakukan menggunakan project pada folder Minggu 12.

## Cara Menjalankan Pengujian

Jalankan perintah berikut melalui terminal:

```bash
cd 12-week-12-testing-quality-assurance/campus_notify
flutter pub get
flutter analyze
flutter test
flutter test --coverage
```

## Skenario Pengujian

### 1. Unit Test — Logika

File: `test/features/announcements/qa_search_test.dart`

Pengujian dilakukan untuk memastikan fungsi pencarian pengumuman berjalan sesuai dengan kondisi berikut:

- `SearchAnnouncements` dapat menerima pencarian tanpa membedakan huruf besar dan kecil (case-insensitive). Contohnya, pencarian `belanja` menghasilkan 2 data.
- Query kosong atau hanya berisi spasi akan mengembalikan seluruh daftar pengumuman.
- Query yang tidak cocok dengan data akan menghasilkan list kosong.

### 2. Unit Test — Dependensi (Fake Repository)

Pengujian dilakukan menggunakan `FakeAnnouncementRepository` untuk memastikan proses pengambilan data dapat diuji tanpa koneksi jaringan.

Skenario yang diuji meliputi:

- Fake repository berhasil mengembalikan data tanpa menggunakan jaringan.
- Fake repository mengembalikan `NetworkFailure` ketika menjalankan skenario error.

### 3. Widget Test

File: `test/features/qa/ai_chat_widget_test.dart`

Pengujian dilakukan untuk memastikan halaman AI Chat menampilkan kondisi awal dengan benar.

- `AiChatPage` menampilkan empty state dengan teks `Tanyakan apa saja tentang kampus...` ketika belum terdapat pesan.

### 4. Integration Test

File: `integration_test/app_test.dart`

Pengujian dilakukan untuk memeriksa kesiapan alur aplikasi secara keseluruhan.

- Menjalankan `app.main()` dan memastikan `MaterialApp` berhasil ditampilkan.
- Integration test memerlukan emulator atau perangkat fisik untuk dijalankan menggunakan perintah berikut:

```bash
flutter test integration_test/app_test.dart -d <device_id>
```

Catatan: Integration test belum dijalankan pada environment web/Chrome karena memerlukan emulator atau perangkat yang didukung. Oleh karena itu, pemeriksaan pada tahap ini difokuskan pada kesiapan file pengujiannya.

## Hasil Pemeriksaan

Berdasarkan proses pemeriksaan dan pengujian, diperoleh hasil sebagai berikut:

- `flutter analyze`: **No issues found!**
- `flutter test`: **18 tests passed**
- `flutter test --coverage`: Berhasil dijalankan dan menghasilkan file coverage pada `coverage/lcov.info`.
- Integration test: File pengujian sudah disiapkan pada `integration_test/app_test.dart`, tetapi belum dijalankan karena environment belum menyediakan emulator atau perangkat fisik.

## Temuan yang Belum Terselesaikan

Beberapa hal yang masih perlu diperhatikan setelah proses pengujian adalah:

- Integration test masih menunggu ketersediaan emulator atau perangkat fisik untuk menjalankan pengujian secara langsung.
- Persentase coverage belum ditargetkan mencapai 100%. Pengujian lebih difokuskan pada perilaku penting, seperti kondisi sukses, input tidak valid, error, dan empty state.

## Refleksi

1. **Bug yang berpotensi terlewat tanpa pengujian:** Kesalahan pada filter pencarian yang membedakan huruf besar dan kecil (case-sensitive), serta penanganan query kosong yang tidak mengembalikan seluruh data. Kedua kondisi tersebut dapat diperiksa melalui unit test.

2. **Bagian yang membutuhkan fake repository:** Repository yang berhubungan dengan pengambilan data melalui Dio atau API perlu menggunakan fake repository agar skenario sukses dan error dapat diuji secara konsisten tanpa bergantung pada koneksi jaringan.

3. **Perbedaan widget test dan integration test:** Widget test digunakan untuk memeriksa tampilan dan interaksi pada satu halaman secara lebih cepat. Sementara itu, integration test digunakan untuk memeriksa alur aplikasi secara menyeluruh mulai dari `main()` melalui emulator atau perangkat fisik. Integration test membutuhkan waktu lebih lama karena melibatkan beberapa bagian aplikasi sekaligus.