# Threat Model — Minggu 15 (Campus Notify)

## 1. Aset
- Access token & refresh token (secure storage)
- API key AI (secure storage)
- Kredensial login mock (AuthRepositoryImpl)
- Data pengumuman kampus
- Konfigurasi build & signing Android

## 2. Aktor ancaman
- Penyerang dengan akses fisik (rooted/backup)
- Penyerang MITM di jaringan publik
- Pihak ketiga rantai pasok (dependensi)
- Pengguna jahat (IDOR)

## 3. Jalur serangan
Storage, jaringan, log, clipboard, backup, build, API.

## 4. Kontrol
- `TokenStore` + `SecureTokenStore` (flutter_secure_storage) + fake test
- `LogSanitizer` (redaksi token/email/query/user_id)
- `hardenDio` (`badCertificateCallback = false`)
- `network_security_config` + `usesCleartextTraffic=false`
- `allowBackup=false`
- Rencana obfuscate + split-debug-info

## OWASP Mobile Top 10 (2024)
| Kode | Risiko | Relevansi | Status |
|---|---|---|---|
| M1 | Improper Credential Usage | API key AI di query URL | Terbuka |
| M2 | Supply Chain | dependensi | Dipantau |
| M3 | Insecure Auth | auth mock | Diterima (mock) |
| M4 | Input/Output Validation | validasi judul | Sebagian |
| M5 | Insecure Communication | cleartext/pinning | Diperbaiki sebagian |
| M6 | Privacy Controls | log/telemetry | Diperbaiki (LogSanitizer) |
| M7 | Binary Protections | belum obfuscate | Rencana |
| M8 | Security Misconfiguration | allowBackup/cleartext | Diperbaiki |
| M9 | Insecure Data Storage | token secure storage | Diperbaiki |
| M10 | Cryptography | tidak ada kripto kustom | N/A |
