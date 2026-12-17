# Minggu 8 — Mid Project Review & Code Review

## 1. Status Paruh Semester

Project `campus_notify` sudah menggunakan Clean Architecture feature-first (hasil Minggu 7), dengan disiplin Git (`main` ← `develop` ← `feature/*`), proses review Pull Request (PR), dan Continuous Integration (CI) yang berhasil berjalan tanpa error.

## 2. Peta Issue & PR

- **Issue #1** — Validasi judul announcement kosong.
- **PR #1** — `feat(announcements): validasi judul kosong + test` → merged ke `develop`.
  - Terdapat 3 komentar review pada bagian Files changed.
  - Closes #1.

## 3. Fitur Utama

1. Auth (login mock + refresh token).
2. Announcements (daftar + detail).
3. Validasi judul.
4. FCM / push notification.

## 4. Stack Teknologi

Flutter, Riverpod, GoRouter, Dio, `flutter_secure_storage`, dan Firebase Messaging.

## 5. Cara Menjalankan

```bash
cd 08-week-8-mid-project-review/campus_notify
flutter pub get
flutter run
```

## 6. Hasil Mesin Hijau

- `flutter analyze` → No issues found.
- `dart format --set-exit-if-changed .` → 0 changed (exit 0).
- `flutter test` → 8 tests passed.

## 7. Screenshot

1. `screenshots/test_passed.png`
2. `screenshots/git_push_branch.png`
3. `screenshots/pr_merged.png`
4. `screenshots/pr_comments.png`
5. `screenshots/after_merge.png`
6. `screenshots/mesin_hijau.png`

## 8. Dokumentasi

1. `docs/review-checklist.md`
2. `docs/ai-review-vs-keputusan.md`

## 9. Refleksi

**1. LGTM buta vs approve bertanggung jawab**

LGTM buta adalah menyetujui kode tanpa melakukan checkout atau pengujian. Sementara itu, approve bertanggung jawab berarti reviewer menjalankan `flutter analyze`, `flutter test`, memeriksa edge case, dan memberikan komentar yang dapat ditindaklanjuti. Risiko LGTM buta adalah bug dapat lolos ke main dan memperlambat proses rilis berikutnya.

**2. Kapan request changes vs saran?**

Request changes diberikan apabila terdapat bug fungsional, pelanggaran arsitektur (dependency rule), atau pengujian yang kurang untuk perilaku baru. Sementara itu, saran diberikan untuk perbaikan style, penamaan, atau hal opsional lainnya.

**3. Bagian review AI yang ditolak**

Bagian review AI yang ditolak dan alasan keputusannya dijelaskan dalam `docs/ai-review-vs-keputusan.md`.

**4. Satu hal konkret yang diperbaiki**

Validasi judul kosong ditambahkan pada `lib/core/validate.dart` beserta dua unit test. Dampaknya, pengguna tidak dapat menyimpan announcement tanpa judul dan potensi regresi dapat terdeteksi melalui CI.