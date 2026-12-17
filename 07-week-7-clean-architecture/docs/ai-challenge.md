# AI Challenge — Clean Architecture Refactor

## Prompt yang digunakan
Project Flutter saya: campus_notify (auth + FCM + daftar pengumuman).
Kondisi kini: folder lib/{data, providers, pages, messaging},
repository tercampur dengan implementasi, widget memanggil Dio langsung.
Tugas:
1. Usulkan struktur feature-first Clean Architecture
   (presentation/domain/data) untuk fitur auth + announcements.
2. Untuk tiap file lama, sebutkan tujuan barunya (pindah/pecah/hapus).
3. Tandai bagian yang over-engineering bila diterapkan ke CRUD sederhana,
   dan kapan use case benar-benar dibutuhkan vs repository langsung.
4. Tunjukkan wiring DI dengan Riverpod (tanpa package DI tambahan).
Jelaskan trade-off setiap keputusan.

## Tabel usulan AI vs keputusan final
| Aspek | Usulan AI | Keputusan Final | Alasan Teknis |
|---|---|---|---|
| Posisi interface repository | disatukan di `data/` | **di `domain/`** | Dependency Inversion: domain (aturan bisnis) tidak boleh bergantung ke implementasi data. Kalau dibalik, domain harus import sqflite/Dio → tidak bisa di-unit-test murni dan terjadi import cycle. |
| Jumlah use case | 1 use case per operasi CRUD | Hanya `GetAnnouncements` (plus login/refresh untuk auth) | CRUD satu baris (`add`, `delete`) hanya pass-through ke repository → over-engineering untuk tim kecil. Use case baru sepadan saat ada logika > 1 langkah (validasi, orkestrasi, sinkronisasi). |
| Entity | pakai `freezed` + codegen | class Dart biasa | Data kecil & statis, codegen tidak memberi nilai tambah signifikan. |
| DI container | `get_it` | Riverpod `Provider` | Project sudah pakai Riverpod; menambah package DI kedua bikin dua sumber wiring dan menambah beban belajar. |
| API client | refactor total pakai `retrofit` | tetap `Dio` + `buildApiClient` | Mempertahankan behavior minggu 6 (interceptor refresh token 401) tanpa risiko regresi. |
| Entity mapping | `toMap/fromMap` di entity | dipindah ke `AnnouncementModel` (`toJson/fromJson` + `toEntity`) | Entity domain harus murni (tanpa tahu format JSON/SQLite). |

## Verification Checklist
- [x] Interface `AnnouncementRepository` & `AuthRepository` tinggal di `domain/`
- [x] Domain bebas import Flutter / Dio / SQLite / Firebase → dibuktikan grep 0 hasil
- [x] Tidak ada use case untuk CRUD satu-baris (hanya `GetAnnouncements` + auth)
- [x] Entity bebas mapping (`Announcement`, `AuthSession` murni Dart)
- [x] Wiring DI terpusat di `presentation/providers/` dan `data/legacy_providers.dart`
- [x] `flutter analyze` bersih, `flutter test` 6 passed

## Kesimpulan
AI mengusulkan struktur lengkap, namun beberapa bagian (use case tiap CRUD,
freezed, get_it) ditolak/disederhanakan karena over-engineering untuk skala
project ini. Bagian yang diadopsi: pemisahan domain/data/presentation,
interface di domain, dan wiring DI lewat Riverpod.