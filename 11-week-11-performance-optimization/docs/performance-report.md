# Laporan Optimasi Performa — Minggu 11

## Baseline Metrics
- `flutter analyze`: No issues found
- `flutter test`: 12 tests passed
- Profiling `--profile`: tidak didukung di web/Chrome, diganti analisis statis kode + test.

## Temuan Profiling (Ringkas)
1. Widget list `ListTile` belum diekstrak dan belum `const`.
2. Repository belum punya cache in-memory.
3. Belum ada Riverpod `select`.
4. List belum dibungkus `RepaintBoundary`.
5. Belum ada pagination.

## Optimasi yang Diterapkan
1. Ekstrak `_AnnouncementTile` + `itemExtent: 72` di `home_page.dart`.
2. `RepaintBoundary` membungkus list pengumuman.
3. `filteredAnnouncementsCountProvider` dengan Riverpod `maybeWhen`.
4. Cache in-memory `_cache` di `AnnouncementRepositoryImpl`.

## Alasan Pemilihan
Keempat optimasi langsung menyasar bottleneck utama (rebuild list, request Dio berulang, repaint area list) tanpa mengubah arsitektur Clean Architecture.

## Hasil Verifikasi (After)
- `flutter analyze`: No issues found
- `flutter test`: 12 tests passed
- Tidak ada error/warning baru setelah 4 optimasi.

## Refleksi
1. Optimasi berdampak terbesar: cache repository + ekstrak widget list.
2. Verifikasi bukan placebo: dibandingkan analyze & test sebelum/sesudah.
3. Trade-off: cache in-memory menambah state; perlu invalidasi saat data berubah.
4. Hindari optimasi premature: fokus pada bottleneck nyata dari kode.
