# Minggu 13 — CI/CD dan Otomatisasi

## Ringkasan

Pada Minggu 13, dilakukan penerapan Continuous Integration dan Continuous Delivery (CI/CD) pada aplikasi `campus_notify` menggunakan GitHub Actions.

Pipeline ini dibuat untuk mengotomatisasi beberapa proses pemeriksaan dan pembangunan aplikasi, mulai dari pemeriksaan format kode, analisis kode, pengujian, proses build APK/AAB, hingga pengunggahan hasil build sebagai artefak.

## Workflow GitHub Actions

File workflow:

`.github/workflows/flutter-ci.yml`

Workflow dijalankan secara otomatis ketika terjadi:

- `push` ke branch `main`.
- `pull_request` ke branch `main`.
- `workflow_dispatch` untuk menjalankan workflow secara manual.

## Langkah Pipeline

Pipeline CI/CD terdiri dari beberapa tahapan berikut:

1. `actions/checkout@v4` — Mengambil kode project dari repository.
2. `subosito/flutter-action@v2` — Menyiapkan Flutter menggunakan channel `stable`.
3. `flutter pub get` — Mengunduh seluruh dependensi project.
4. `dart format --output=none --set-exit-if-changed .` — Memeriksa konsistensi format kode Dart.
5. `flutter analyze --fatal-infos` — Melakukan analisis kode dan memastikan tidak terdapat masalah yang terdeteksi.
6. `flutter test --coverage` — Menjalankan pengujian sekaligus menghasilkan laporan coverage.
7. `flutter build apk --release` — Membangun aplikasi dalam format APK untuk versi release.
8. `flutter build appbundle --release` — Membangun aplikasi dalam format Android App Bundle (AAB).
9. `actions/upload-artifact@v4` — Mengunggah file APK dan AAB sebagai artefak dengan masa retensi 7 hari.

## Cara Menjalankan Verifikasi Secara Lokal

Jalankan perintah berikut melalui terminal:

```bash
cd 13-week-13-ci-cd-automation/campus_notify
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --coverage
```

## Hasil Verifikasi Lokal

Berdasarkan proses pemeriksaan dan pengujian secara lokal, diperoleh hasil sebagai berikut:

- `dart format`: 40 file diperiksa dan 10 file mengalami perubahan format.
- `flutter analyze --fatal-infos`: **No issues found!**
- `flutter test --coverage`: **18 tests passed**.

Hasil tersebut menunjukkan bahwa proses format, analisis kode, dan pengujian berhasil dijalankan.

## Versioning

Pengelolaan versi aplikasi dilakukan dengan ketentuan berikut:

- Format versi pada `pubspec.yaml` menggunakan pola `versi+build`.
- Build number perlu dinaikkan setiap kali dilakukan rilis baru.
- Tag rilis `v1.0.0` dibuat pada commit yang telah berhasil melewati pipeline.

## Keamanan

Beberapa hal yang diperhatikan dalam penerapan keamanan CI/CD adalah:

- Tidak menyimpan secret secara langsung (hardcoded) di dalam repository.
- Keystore dan password untuk rilis bertanda tangan disimpan menggunakan GitHub Actions Secrets.
- Workflow pada pull request tidak diberikan akses ke secret produksi.

## Dokumen dan Bukti Pendukung

Dokumentasi dan bukti pelaksanaan CI/CD disimpan dalam beberapa file berikut:

- `docs/ci-cd.md`
- `screenshots/01-baseline.png`
- `screenshots/02-workflow-yaml.png`
- `screenshots/03-verifikasi-lokal.png`
- `screenshots/04-dokumentasi.png`
- `screenshots/05-git-log.png`

## Refleksi

1. **Masalah yang dapat ditemukan secara otomatis sebelum merge:** Pipeline dapat mendeteksi format kode yang belum konsisten serta potensi masalah atau peringatan dari analyzer sebelum perubahan digabungkan ke branch utama.

2. **Informasi untuk menyelidiki kegagalan build:** Log pada setiap tahapan di tab Actions dapat digunakan untuk mengetahui penyebab kegagalan. Artefak atau log yang diunggah juga dapat membantu proses pemeriksaan.

3. **Bagian yang masih memerlukan persetujuan manual:** Proses rilis aplikasi yang menggunakan tanda tangan digital dan distribusi aplikasi ke Play Store masih memerlukan persetujuan atau tindakan manual.