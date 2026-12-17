# AI Log — Minggu 10 (Integrasi Fitur AI)

## Prompt Sistem
"Kamu asisten kampus ramah. Jawab dalam Bahasa Indonesia, maksimal 2 kalimat, jangan membocorkan data pribadi."

## User Prompt
"Jadwal kampus hari Senin?"

## Output Awal AI
[Tempel contoh respons dari Gemini API, atau pesan fallback: "Layanan AI sibuk atau API key belum diatur. Coba lagi nanti."]

## Arsitektur
- `AiService` (data layer): memanggil Gemini API via `http`, API key dari `flutter_secure_storage`.
- `AskAi` (domain): validasi input lalu memanggil service.
- `AiChatPage` (presentation): UI chat + loading + fallback error.
- API key tidak pernah hardcoded di kode sumber.

## Error Handling & Fallback
- API key kosong → exception → UI menampilkan pesan ramah.
- API error/timeout → UI menampilkan fallback "Layanan AI sibuk...".
- Input kosong → validasi di use case (`ArgumentError`).

## Privasi & Biaya
| Risiko | Mitigasi |
|---|---|
| Bocor data pengguna | Tidak kirim data pribadi; system prompt melarang |
| Biaya melonjak | Batasi input; tidak ada looping request |
| API key bocor | Disimpan di flutter_secure_storage, tidak di source code |
| API down | Fallback message + opsi coba lagi |
