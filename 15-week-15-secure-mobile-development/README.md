# Minggu 15 — Secure Mobile Development

## Tujuan
Melakukan security review dan hardening pada `campus_notify` berdasarkan OWASP Mobile Top 10 (2024), dengan bukti, test, serta dokumentasi risiko.

## Ruang Lingkup
- Fitur: login (mock), announcements, search, AI chat, telemetry
- Penyimpanan token & API key
- Konfigurasi Android (manifest, network security config)
- Komunikasi jaringan (Dio)
- Dokumentasi threat model & risk register

## Ringkasan Hardening (Minimal 3)
1. **Konfigurasi Android** — `android:allowBackup="false"`, `android:usesCleartextTraffic="false"`, `networkSecurityConfig` dengan `cleartextTrafficPermitted="false"`.
2. **Secure HTTP** — `lib/core/security/secure_http.dart` (`hardenDio` dengan `badCertificateCallback = false`).
3. **Secure Token Store** — abstraksi `SecureTokenStore` + implementasi `FlutterSecureTokenStore` (`flutter_secure_storage`) + `FakeSecureTokenStore` untuk test.
4. **Redaksi log** — `LogSanitizer` (dari Minggu 14) menyamarkan token, email, query, user_id.

## Bukti Verifikasi
- `dart format --output=none --set-exit-if-changed .` → 45 files checked
- `flutter analyze --fatal-infos` → **No issues found!**
- `flutter test --coverage` → **23 tests passed**
- `flutter test test/core/security/secure_token_store_test.dart` → 2 passed (simpan + logout menghapus token)
- Static review: grep `(api[_-]?key|secret|password|token)` + review manual
- Manifest sebelum/sesudah hardening

## Dokumen
- `docs/threat-model.md` — aset, aktor, jalur serangan, kontrol, pemetaan OWASP M1–M10
- `docs/security-review.md` — temuan SEC-001..SEC-006 + bukti + status + AI Challenge
- `docs/risk-register.md` — risiko sisa dan keputusan menerima risiko

## Screenshot
- `screenshots/android-hardening.png`
- `screenshots/secure-http.png`
- `screenshots/token-store-test.png`
- `screenshots/verifikasi-setelah-hardening.png`

## Keterbatasan
- Tidak ada perangkat/emulator Android saat pengerjaan → demo `adb shell run-as` untuk SharedPreferences tidak dijalankan. Alternatif: verifikasi kode `flutter_secure_storage` + unit test fake `SecureTokenStore`.
- Certificate pinning CA penuh belum diterapkan karena butuh server TLS produksi; `badCertificateCallback=false` sudah dipasang.
- API key AI masih di query URL Gemini (SEC-005) → dicatat sebagai risiko terbuka dan rencana pindah ke header.

## AI Challenge (Ringkas)
- **Diterima**: temuan M8 (allowBackup/cleartext) → diverifikasi di manifest lalu diperbaiki.
- **Ditolak**: klaim "token disimpan di SharedPreferences" → dicek kode, ternyata `flutter_secure_storage` (false positive).
- **Dikoreksi**: rekomendasi pindah API key ke header benar secara prinsip, tetapi perlu uji ulang API Gemini → dicatat SEC-005 terbuka.

## Refleksi
1. Risiko paling berdampak: kebocoran token/API key dan MITM; ditangani dengan secure storage, cleartext dilarang, `badCertificateCallback=false`.
2. Kontrol yang belum ada: pinning CA penuh dan pemindahan API key ke header; diprioritaskan setelah build internal.
3. Hasil AI yang ditolak: klaim SharedPreferences (false positive) setelah verifikasi kode.
4. Risiko sisa yang diterima: API key di query URL (sementara, build internal) dan password mock di UI.