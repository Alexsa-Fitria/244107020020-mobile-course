# Laporan Kandidat Rilis Beta (Campus Notify v1.4.0+14)

## Identitas Kandidat
- Versi / Build: `1.4.0+14`
- Commit: [isi hash commit terakhir dari `git log`]
- Workflow CI: `.github/workflows/week14-beta-release.yml`
- Artefak AAB: `build/app/outputs/bundle/release/app-release.aab` (dibangun via CI)

## Status Distribusi
- Kandidat AAB dibangun otomatis lewat CI.
- Distribusi ke Google Play Internal Testing / Firebase App Distribution belum dilakukan karena keterbatasan akun.
- Tidak ada bukti dashboard Play Console / Firebase Console palsu.

## Hasil Verifikasi Lokal & CI
- `dart format --output=none --set-exit-if-changed .` → 0 changed
- `flutter analyze --fatal-infos` → No issues found
- `flutter test --no-pub --coverage` → 21 tests passed, `coverage/lcov.info` dihasilkan

## Telemetry
- `FirebaseTelemetryService` di `lib/core/monitoring/telemetry_service.dart`
- Event Analytics: `beta_feedback_sent` dengan parameter `screen_name`
- Error handler: `FlutterError.onError` + `PlatformDispatcher.onError` di `main.dart`
- `LogSanitizer` menyamarkan Bearer token, email, query string, dan `user_id`

## Temuan, Dampak, Keputusan
- **Signing**: masih memakai debug signing → AAB belum layak unggah ke Play Console produksi.
- **Verifikasi SDK native**: pengiriman event ke Firebase Console tetap perlu diuji di perangkat Android fisik.
- **Keputusan**: tahan perluasan distribusi publik sampai signing resmi + bukti perangkat lengkap.

## Penggunaan AI untuk Log
- Semua log disanitasi via `LogSanitizer` sebelum dianalisis AI.
- Verifikasi saran AI dilakukan lewat kode, unit test, dan (lanjutan) perangkat fisik.

## Langkah Berikutnya
1. Ganti signing ke upload key resmi (disimpan di GitHub Secrets).
2. Unduh artefak AAB dari GitHub Actions.
3. Uji di perangkat Android, picu event + non-fatal error, cek dashboard Firebase.
4. Mulai distribusi internal terbatas ke tester.
