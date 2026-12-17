# Minggu 10 — Integrasi Fitur AI

## 1. Fitur AI

AI Chat Asisten Kampus (`AiChatPage`) yang memanggil Gemini API melalui `http`, dengan API key disimpan menggunakan `flutter_secure_storage`.

## 2. Stack Teknologi

- Flutter
- Riverpod
- GoRouter
- Dio
- http
- flutter_secure_storage
- Clean Architecture

## 3. Cara Menjalankan

```bash
cd 10-week-10-ai-feature-integration/campus_notify
flutter pub get
flutter test
flutter run
```

## 4. Bukti Mesin Hijau

- `flutter analyze`: No issues found!
- `flutter test`: 12 tests passed.

## 5. Tabel Risiko dan Mitigasi

| Risiko | Mitigasi |
|---|---|
| Bocor data pengguna | Tidak mengirim data sensitif dan membatasi data melalui system prompt. |
| Biaya melonjak | Membatasi request dan melakukan validasi input. |
| API error/down | Menyediakan fallback message dan opsi coba lagi. |
| API key bocor | Menggunakan `flutter_secure_storage` dan tidak menyimpan key di kode sumber. |

## 6. Refleksi

**1. Fitur AI**

Chat asisten dipilih karena paling relevan untuk membantu pengguna mendapatkan informasi dan pengumuman kampus.

**2. Privasi**

System prompt digunakan untuk membatasi penggunaan data pribadi, sedangkan API key disimpan dengan aman menggunakan `flutter_secure_storage`.

**3. Fallback**

Menampilkan pesan "Layanan AI sibuk..." ketika API gagal diakses atau API key kosong.

**4. UX**

Menggunakan loading indicator dan empty state yang jelas sebelum percakapan dimulai.

---

## 7. Langkah Commit dan Push

Dari root repository `244107020020-mobile-course`, jalankan perintah berikut melalui PowerShell.

```powershell
cd C:\Users\Alexsa\OneDrive\kampus\sem5\244107020020-mobile-course

git checkout develop
git add 10-week-10-ai-feature-integration
git commit -m "feat(week10): integrasi fitur AI chat asisten kampus"
git push origin develop

git checkout main
git merge develop
git push origin main

git status
git log --oneline -3
```

## 8. Ringkasan Screenshot Minggu 10

| No | Nama File | Isi | Status |
|---|---|---|---|
| 01 | `01-baseline.png` | Test + analyze awal | ✅ |
| 02 | `02-pub-get.png` | Pub get `http` | ✅ |
| 03 | `03-analyze-ai-service.png` | Analyze setelah AiService | ✅ |
| 04 | `04-analyze-provider.png` | Analyze setelah provider | ✅ |
| 05 | `05-analyze-test-chat.png` | Analyze + test setelah chat | ✅ |
| 06 | `06-test-hijau.png` | Test + 12 hijau | ✅ |
| 07 | `07-uji-manual-chat.png` | UI chat (opsional) | ⬜ |
| 08 | `08-git-log.png` | Git log + status | ⬜ |