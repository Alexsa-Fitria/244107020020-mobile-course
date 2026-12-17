# Minggu 14 — Deployment dan Monitoring

## Ringkasan
Kandidat beta **Campus Notify v1.4.0+14** mencakup implementasi monitoring menggunakan Crashlytics dan Analytics non-sensitif, sanitasi log, unit test untuk telemetry, workflow CI untuk build AAB, serta panduan distribusi internal.

## Fitur / Perubahan
- Pembaruan versi aplikasi ke `1.4.0+14`.
- Penambahan `FirebaseTelemetryService` dan `LogSanitizer` pada `lib/core/monitoring/telemetry_service.dart`.
- Inisialisasi Crashlytics dan error handler di `lib/main.dart`.
- Penambahan event Analytics `beta_feedback_sent`.
- Penambahan workflow CI `.github/workflows/week14-beta-release.yml` (mencakup *format*, *analyze*, *test*, build AAB, dan upload artifact).

## Cara Menjalankan
```bash
cd 14-week-14-deployment-monitoring/campus_notify
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --coverage
```

## Hasil Verifikasi
dart format: 0 changed

flutter analyze --fatal-infos: No issues found

flutter test --coverage: 21 tests passed

CI: Week 14 Beta Release Candidate (lihat tab Actions)

Artefak: campus-notify-v1.4.0-14-aab

## Dokumentasi
docs/release-report.md

docs/internal-testing-guide.md

docs/telemetry-sanitization-checks.md

screenshot/beta-candidate-tests.png

screenshot/github-actions-aab-success.png

screenshot/telemetry-sanitization-checks.png

screenshot/03-git-log.png

