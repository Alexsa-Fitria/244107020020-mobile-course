# Security Review — Minggu 15

## Temuan
| ID | Temuan | Bukti | Dampak | Severity | Mitigasi | Status |
|---|---|---|---|---|---|---|
| SEC-001 | Token di secure storage | `lib/data/token_store.dart` | — | Info | Abstraksi `SecureTokenStore` + fake test | Diverifikasi |
| SEC-002 | Cleartext diizinkan default | manifest sebelum hardening | MITM | Sedang | `usesCleartextTraffic=false` + network config | Diperbaiki |
| SEC-003 | Backup aktif | manifest sebelum hardening | Ekstraksi data | Sedang | `allowBackup=false` | Diperbaiki |
| SEC-004 | Validasi sertifikat belum dikunci | `api_client.dart` | MITM CA palsu | Sedang | `hardenDio` (badCertificateCallback=false) | Diperbaiki sebagian |
| SEC-005 | API key AI di query URL | `ai_service.dart` | Bocor di log/proxy | Tinggi | Rencana pindah ke header | Terbuka |
| SEC-006 | Password default mock | `login_page.dart` | Kredensial hardcoded | Rendah | Hapus sebelum rilis nyata | Diterima (mock) |

## Uji Dinamis
- Device/emulator Android tidak tersedia → `adb shell run-as` tidak dijalankan.
- Alternatif: verifikasi kode + unit test `SecureTokenStore` (fake).

## Verifikasi
- `flutter test test/core/security/secure_token_store_test.dart` → 2 passed
- `flutter analyze --fatal-infos` → No issues found
- `flutter test --coverage` → 23 passed

## AI Challenge
- Temuan AI diterima: M8 allowBackup/cleartext → diverifikasi di manifest lalu diperbaiki.
- Temuan AI ditolak: klaim token di SharedPreferences → dicek kode, ternyata flutter_secure_storage (false positive).
- Temuan AI dikoreksi: pindah API key dari query ke header benar secara prinsip, tapi perlu uji ulang API Gemini → dicatat SEC-005 terbuka.
