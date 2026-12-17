# Temuan Performa — Minggu 11

## Baseline
- `flutter analyze`: No issues found
- `flutter test`: 12 tests passed
- Profiling `--profile`: tidak didukung di web/Chrome; analisis dilakukan via kode statis + test.

## Masalah yang Diidentifikasi
1. `home_page.dart`: item `ListTile` belum diekstrak ke widget terpisah dan belum `const` → rebuild berlebih.
2. `announcement_repository_impl.dart`: belum ada cache in-memory → request Dio berulang tiap re-fetch.
3. `announcement_providers.dart`: belum ada Riverpod `select` → consumer rebuild saat query berubah.
4. `home_page.dart`: list belum dibungkus `RepaintBoundary` → paint area list ikut ter-repaint.
5. Daftar pengumuman belum pagination (rekomendasi untuk pengembangan berikutnya).
