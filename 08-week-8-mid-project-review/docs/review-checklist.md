# Review Checklist & Audit Git

## 1. Audit riwayat commit
| Masalah | Contoh | Perbaikan |
|---|---|---|
| Pesan tidak konvensional | `wip: setup auth (masih proses)` | `feat(auth): setup Firebase core + FCM config` |
| Commit langsung di main | commit minggu 6–7 di main | mulai lewat branch `feature/*` → PR → `develop` |
| File untracked | `README..md` (typo) | rename + `git add` sebelum commit |

## 2. Tabel sebelum/sesudah pesan commit (3 contoh)
| Sebelum | Sesudah | Alasan |
|---|---|---|
| `fix bug` | `fix(notes): cegah simpan judul kosong + test` | Jelaskan apa, di mana, bukti |
| `update` | `refactor(auth): pisahkan interface ke domain` | Jenis perubahan jelas |
| `final fix beneran` | `fix(api): retry refresh token 1x sebelum gagal` | Spesifik + terukur |

## 3. Kesiapan tengah semester
- [x] Struktur feature-first terbukti (3 grep sterilitas Minggu 7 = 0 hasil)
- [x] `flutter analyze` bersih
- [x] `dart format` rapi (0 changed)
- [x] `flutter test` hijau (8 passed)
- [x] PR kecil + commit jelas + issue tertutup
- [x] README + screenshot + cara menjalankan lengkap
- [x] Semua komentar review sudah ditindaklanjuti