# Minggu 9 — AI-Assisted Development (Vibe Coding)

## 1. Fitur

Search judul pengumuman pada fitur `announcements` serta empty state pada `HomePage`.

## 2. Stack Teknologi

- Flutter
- Riverpod (NotifierProvider)
- GoRouter
- Dio
- Clean Architecture (feature-first)

## 3. Prompt Inti

Menggunakan metode Prompt 5 Slot:

- **Peran:** Senior Flutter Developer.
- **Konteks:** Feature-first, Riverpod, GoRouter, Dio, dan Clean Architecture.
- **Tugas:** Menambahkan fitur pencarian judul announcements beserta empty state.
- **Batasan:** Tidak mengubah arsitektur, maksimal 80 baris kode baru, dan tidak memanggil Dio dari widget.
- **Output:** Kode, 3 test case, dan cara uji manual.

Detail lengkap dokumentasi terdapat pada `docs/ai-log.md`.

## 4. Cara Menjalankan

```bash
cd 09-week-9-ai-assisted-development/campus_notify
flutter pub get
flutter test
flutter run
```

## 5. Hasil yang Dicapai

- `flutter analyze`: No issues found!
- `flutter test`: 10 tests passed.
- Domain tetap murni: `SearchAnnouncements` tidak menggunakan import Flutter maupun Dio.
- Satu bug berhasil dibuktikan melalui test merah, yaitu filter case-sensitive, kemudian diperbaiki.
- Satu saran AI ditolak dengan alasan teknis, yaitu caching di use case.
- Penyesuaian API dilakukan dari `StateProvider` menjadi `NotifierProvider` sesuai Riverpod 3.5.0.
- Dokumentasi lengkap tersedia pada `docs/ai-log.md`.
- Screenshot bukti tersedia pada folder `Screenshot/`.

## 6. Refleksi

**1. Halusinasi atau bug AI**

Bug yang ditemukan adalah filter case-sensitive. Bug tersebut dibuktikan melalui pengujian yang menghasilkan test merah sebelum dilakukan perbaikan.

**2. Prompt paling membantu**

Prompt 5 Slot dengan batasan maksimal 80 baris kode sangat membantu karena membuat hasil AI lebih terarah dan sesuai kebutuhan project.

**3. Refactor**

Logika pencarian dipindahkan ke use case domain murni bernama `SearchAnnouncements`, sehingga proses pencarian tidak bergantung pada Flutter maupun Dio.

**4. Keputusan tersulit**

Keputusan tersulit adalah menolak saran caching di use case karena dapat melanggar dependency rule. Use case harus tetap murni, sedangkan caching sebaiknya ditempatkan pada data layer.