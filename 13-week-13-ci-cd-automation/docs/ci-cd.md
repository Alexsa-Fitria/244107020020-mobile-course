# Dokumentasi CI/CD — Minggu 13

## Workflow
File: `.github/workflows/flutter-ci.yml`
Trigger: push & pull_request ke branch `main`, serta `workflow_dispatch`.

## Langkah Pipeline
1. `actions/checkout@v4` — ambil source.
2. `subosito/flutter-action@v2` — setup Flutter stable.
3. `flutter pub get`
4. `dart format --output=none --set-exit-if-changed .`
5. `flutter analyze --fatal-infos`
6. `flutter test --coverage`
7. `flutter build apk --release`
8. `flutter build appbundle --release`
9. `actions/upload-artifact@v4` — simpan APK & AAB (retensi 7 hari).

## Versioning
- Format di `pubspec.yaml`: `versi+build`. Naikkan build number tiap rilis.
- Tag rilis: `v1.0.0` pada commit yang sudah lolos pipeline.

## Keamanan
- Tidak ada secret hardcoded.
- Untuk rilis bertanda tangan, simpan keystore & password di GitHub Actions Secrets, bukan di repo.
- Workflow pull request tidak mengakses secret produksi.
