# Laporan QA — Minggu 12

## Skenario Pengujian
1. **Unit**: SearchAnnouncements — case-insensitive, query kosong, query tidak cocok.
2. **Dependensi**: FakeAnnouncementRepository — data sukses dan failure (NetworkFailure).
3. **Widget**: AiChatPage — empty state `Tanyakan apa saja tentang kampus...`.
4. **Integrasi**: alur aplikasi dari `app.main()` sampai `MaterialApp` tampil.

## Hasil
- `flutter analyze`: No issues found!
- `flutter test`: 18 tests passed.
- `flutter test --coverage`: berhasil, coverage di `coverage/lcov.info`.
- Integration test: file `integration_test/app_test.dart` siap; belum dijalankan karena environment tidak menyediakan emulator/device.

## Temuan Belum Terselesaikan
- Integration test menunggu emulator/device fisik.
- Coverage tidak dikejar 100%; fokus pada perilaku penting (sukses, input invalid, error, empty state).

## Refleksi Singkat
1. Bug yang paling mungkin terlewat tanpa pengujian: filter case-sensitive / query kosong.
2. Bagian yang perlu fake: repository data agar pengujian sukses/error konsisten tanpa jaringan.
3. Nilai widget vs integration test: widget cepat untuk tampilan/interaksi; integration mencakup alur utuh.
