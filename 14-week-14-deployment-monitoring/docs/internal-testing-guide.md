# Panduan Distribusi Pengujian Internal (Campus Notify v1.4.0+14)

## Jalur Utama: Google Play Console (Internal Testing Track)
1. Buka Play Console → pilih aplikasi → **Testing → Internal testing**.
2. Tambahkan tester lewat daftar email/grup.
3. Create new release → unggah AAB yang sudah ditandatangani upload key resmi.
4. Isi release name `1.4.0 (14)` dan release notes.
5. Tinjau warnings/errors, rollout, lalu bagikan opt-in URL hanya ke tester.

## Alternatif: Firebase App Distribution
1. Aktifkan App Distribution di project Firebase.
2. Buat grup tester privat.
3. Unggah APK/AAB via Firebase Console atau CLI.
4. Catat tanggal, daftar tester, dan bukti instalasi.

## Format Pelaporan Tester
- Versi/build (`1.4.0+14`)
- Perangkat & OS
- Langkah reproduksi
- Hasil diharapkan vs aktual
- Bukti tersamar (tanpa email/token/ID asli)
