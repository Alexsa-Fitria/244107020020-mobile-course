# Minggu 11 — Optimasi Performa

## Ringkasan Optimasi

Pada Minggu 11, dilakukan optimasi performa pada aplikasi `campus_notify` sebagai lanjutan dari pengembangan Minggu 10. Optimasi ini bertujuan untuk meningkatkan efisiensi dan menjaga performa aplikasi melalui beberapa teknik, yaitu:

- Mengekstrak widget list agar kode lebih terstruktur.
- Menggunakan `const` untuk mengurangi proses pembangunan ulang widget.
- Menerapkan `RepaintBoundary` untuk membatasi proses repaint.
- Menggunakan Riverpod `select` agar widget hanya memperhatikan perubahan data yang dibutuhkan.
- Menerapkan cache in-memory pada repository untuk mengurangi pengambilan data secara berulang.

## Cara Menjalankan Aplikasi

Jalankan perintah berikut melalui terminal:

```bash
cd 11-week-11-performance-optimization/campus_notify
flutter pub get
flutter test
flutter run
```

## Bukti Mesin Hijau

Hasil pemeriksaan dan pengujian aplikasi menunjukkan bahwa:

- `flutter analyze`: No issues found!
- `flutter test`: 12 tests passed.

Dengan hasil tersebut, kode aplikasi berhasil melewati proses analisis dan pengujian.

## Dokumen dan Bukti Pendukung

Dokumentasi optimasi dan hasil pengujian disimpan dalam beberapa file berikut:

- `docs/performance-findings.md`
- `docs/performance-report.md`
- `screenshots/baseline.png`
- `screenshots/optimasi-analyze-test.png`
- `screenshots/verifikasi-akhir.png`

## Refleksi

1. **Optimasi yang paling berdampak:** Penerapan cache pada repository dan ekstraksi widget list memberikan dampak yang paling terasa dalam meningkatkan efisiensi serta keteraturan kode.
2. **Proses verifikasi:** Perintah `flutter analyze` dan `flutter test` dijalankan untuk memastikan aplikasi tetap berjalan dengan baik sebelum dan sesudah optimasi.
3. **Trade-off:** Penggunaan cache in-memory dapat mengurangi pengambilan data berulang, tetapi memerlukan proses invalidasi ketika data mengalami perubahan agar informasi yang ditampilkan tetap terbaru.
4. **Menghindari premature optimization:** Optimasi sebaiknya dilakukan berdasarkan bottleneck atau bagian kode yang memang terlihat membutuhkan perbaikan, bukan sekadar melakukan optimasi tanpa alasan yang jelas.