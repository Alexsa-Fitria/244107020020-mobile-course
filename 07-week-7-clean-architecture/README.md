# MINGGU 7 — CLEAN ARCHITECTURE
## Tugas, Refleksi, dan Referensi

### 1. Tujuan
Melakukan refactoring project `campus_notify` dari Minggu 6 menjadi Clean Architecture dengan pendekatan feature-first. Arsitektur dibagi menjadi tiga layer, yaitu domain, data, dan presentation, serta menerapkan dependency rule.

### 2. Diagram Layer dan Arah Dependensi

**Presentation**
- Pages
- Providers
- Router

Presentation bergantung pada Domain.

**Domain**
- Entity
- Repository Interface
- Use Case
- Failure

Domain merupakan pusat aturan bisnis dan tidak bergantung pada framework atau teknologi luar.

**Data**
- Model
- Repository Implementation
- Dio
- Token Store

Data bertugas mengimplementasikan kontrak yang telah dibuat pada Domain.

**Dependency Rule:**

Dependensi hanya boleh mengarah ke dalam. Domain tidak boleh bergantung pada Flutter, Dio, maupun Secure Storage. Dengan demikian, logika bisnis dapat diuji secara mandiri tanpa bergantung pada framework.

### 3. Fitur Utama
1. Auth: Login mock dan refresh token.
2. Announcements: Menampilkan daftar dan detail pengumuman.
3. FCM: Mengelola push notification.

### 4. Stack Teknologi
1. Flutter
2. Riverpod (flutter_riverpod)
3. GoRouter
4. Dio
5. flutter_secure_storage
6. Firebase Messaging

### 5. Struktur Folder

```text
07-week-7-clean-architecture/
├── campus_notify/
│   ├── lib/
│   │   ├── core/
│   │   │   └── failures.dart
│   │   ├── features/
│   │   │   ├── auth/
│   │   │   │   ├── domain/
│   │   │   │   ├── data/
│   │   │   │   └── presentation/
│   │   │   └── announcements/
│   │   │       ├── domain/
│   │   │       ├── data/
│   │   │       └── presentation/
│   │   ├── data/
│   │   ├── messaging/
│   │   ├── pages/
│   │   ├── providers/
│   │   ├── routes.dart
│   │   └── main.dart
│   ├── test/
│   │   └── get_announcements_test.dart
│   └── pubspec.yaml
├── docs/
│   ├── ai-challenge.md
│   └── refactoring_challenge.md
├── screenshots/
│   ├── before_login.png
│   ├── before_home.png
│   ├── after_login.png
│   ├── after_home.png
│   └── grep_verification.png
└── README.md
```

Keterangan:
- `domain/`: Berisi entity, repository interface, dan use case.
- `data/`: Berisi model dan implementasi repository.
- `presentation/`: Berisi halaman dan provider.
- `core/`: Berisi komponen umum seperti failure.
- `messaging/`: Mengelola Firebase Cloud Messaging.

### 6. Cara Menjalankan Project

Jalankan perintah berikut melalui terminal:

```bash
cd 07-week-7-clean-architecture/campus_notify
flutter pub get
flutter run
```

### 7. Hasil yang Dicapai

**A. Static Analysis dan Testing**

- `flutter analyze` menghasilkan No issues found.
- `flutter test` berhasil menjalankan 6 pengujian.
- Dua pengujian berasal dari use case GetAnnouncements menggunakan fake repository.
- Empat pengujian lainnya berasal dari Minggu 6.

**B. Verifikasi Dependency Rule**

Dilakukan tiga pengujian menggunakan perintah grep:

1. Presentation steril dari akses data mentah seperti Dio, SharedPreferences, dan jsonDecode.
2. Domain steril dari framework dan package seperti Flutter, Dio, Sqflite, dan Firebase.
3. Instansiasi repository dan Dio tidak dilakukan secara manual di presentation.

Hasil ketiga pengujian menunjukkan 0 hasil.

Bukti: `screenshots/grep_verification.png`.

**C. Behavior Identik**

- Before: Tampilan aplikasi sebelum refactoring (Minggu 6).
- After: Tampilan aplikasi setelah refactoring (Minggu 7).

Bukti ditampilkan melalui screenshot sebelum dan sesudah refactoring.

### 8. Mini Project / Industry Challenge

Checklist pengerjaan:

1. Minimal satu fitur lengkap, yaitu Announcements, telah dipisahkan menjadi tiga layer: Domain, Data, dan Presentation.
2. Dependency rule berhasil dibuktikan melalui tiga pengujian grep dengan hasil 0.
3. Behavior aplikasi tetap identik berdasarkan screenshot before dan after.
4. Minimal dua pengujian berhasil, yaitu pengujian use case sukses dan failure menggunakan fake repository.
5. AI Challenge telah dikerjakan dan didokumentasikan dalam `docs/ai-challenge.md`.
6. Project telah di-push ke repository portfolio dengan struktur folder yang ditentukan.
7. README telah menjelaskan tujuan, diagram arsitektur, fitur, teknologi, cara menjalankan, dan hasil yang dicapai.

### 9. Refleksi

**1. Mengapa interface repository harus berada di Domain, bukan di Data? Apa yang rusak jika dibalik?**

Karena Domain merupakan pusat aturan bisnis. Berdasarkan Dependency Inversion Principle, lapisan luar harus bergantung pada lapisan dalam, bukan sebaliknya.

Jika interface repository berada di Data, Domain harus bergantung pada Data sehingga melanggar dependency rule. Akibatnya, use case sulit diuji tanpa membawa dependensi tambahan seperti Dio atau Firebase.

Dengan interface di Domain, Data cukup mengimplementasikan kontrak tersebut sehingga logika bisnis tetap bersih dan mudah diuji.

**2. Kapan use case benar-benar dibutuhkan, dan kapan repository langsung ke notifier sudah cukup?**

Use case dibutuhkan ketika terdapat logika bisnis yang kompleks, seperti validasi input, penggabungan data, penggunaan beberapa repository, dan aturan bisnis tertentu.

Untuk operasi sederhana seperti menambah atau menghapus data, repository langsung ke notifier sudah cukup karena use case hanya akan menjadi lapisan tambahan tanpa memberikan manfaat berarti.

**3. Apa biaya over-engineering (use case per CRUD satu baris) bagi tim kecil? Kapan biayanya sepadan?**

Biayanya adalah bertambahnya jumlah file, kode boilerplate, waktu pengerjaan, dan proses review. Hal ini juga dapat memperlambat developer baru dalam memahami project.

Namun, penggunaan tersebut sepadan jika aplikasi memiliki logika bisnis kompleks, menggunakan banyak sumber data, dikerjakan oleh tim besar, atau membutuhkan pengujian yang ketat.

**4. Bagian mana dari usulan AI yang ditolak atau disederhanakan, dan mengapa?**

Beberapa usulan AI yang disederhanakan atau ditolak adalah:

- Use case per CRUD: Disederhanakan dengan hanya menggunakan GetAnnouncements untuk fitur pengumuman.
- Freezed untuk Entity: Diganti dengan class Dart biasa karena struktur data masih sederhana.
- Get_it sebagai Dependency Injection: Tetap menggunakan Riverpod agar konsisten dengan project Minggu 6.
- Interface repository di Data: Dipindahkan ke Domain agar sesuai dengan dependency rule.
- Retrofit untuk API Client: Tetap menggunakan Dio dan buildApiClient agar mekanisme refresh token tidak berubah.

### 10. Referensi Pendukung

1. Slide Week 7: Clean Architecture.
2. Flutter: App Architecture Guide.
3. Robert C. Martin: The Clean Architecture.
4. Riverpod: Providers and Dependency Injection.
5. Dart: Records.
6. Fpdart Package: Alternatif Either.
7. GoRouter: Redirect and Deep Linking.
8. Learn Dart in X Minutes.
