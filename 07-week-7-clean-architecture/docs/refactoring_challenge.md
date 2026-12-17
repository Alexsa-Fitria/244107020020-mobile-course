# Refactoring Challenge & Testing

## Fitur yang direfactor
1. **announcements** — entity `Announcement`, interface `AnnouncementRepository` (domain),
   `AnnouncementModel` + `AnnouncementRepositoryImpl` (data),
   `GetAnnouncements` (usecase), `announcement_providers.dart` (presentation),
   dan test `test/get_announcements_test.dart`.
2. **auth** — entity `AuthSession`, interface `AuthRepository` (domain),
   `AuthRepositoryImpl` (data), provider wiring di `auth_providers.dart`.
   `AuthNotifier` lama dipindah ke `providers/auth_provider.dart` yang
   me-re-export provider dari fitur auth.

## Penanganan error
Semua exception mentah dari repository dibungkus menjadi `Failure`:
- `AuthFailure` untuk login/refresh gagal
- `NetworkFailure` untuk fetch announcements gagal
- `LocalFailure` untuk error lokal
UI hanya menerima `message` yang ramah pengguna.

## Testing
- `flutter test` → **6 tests passed** (2 test use case `GetAnnouncements` + 4 test bawaan minggu 6)
- Test domain memakai `FakeAnnouncementRepository` — tanpa SQLite/Dio/Firebase.
- Skenario yang diuji:
  1. `GetAnnouncements` meneruskan daftar dari repository (sukses)
  2. `GetAnnouncements` meneruskan `Failure` tanpa melempar exception

## Verifikasi Dependency Rule
- Grep 1 (presentation steril dari data mentah) → 0 hasil
- Grep 2 (domain steril dari framework) → 0 hasil
- Grep 3 (instansiasi manual di presentation) → 0 hasil
Bukti: `screenshots/grep_verification.png`