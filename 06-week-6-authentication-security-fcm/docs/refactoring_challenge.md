## 7. Refactoring, Testing, dan Error Umum

### Refactoring Challenge
- Semua string rute (`/login`, `/pengumuman/:id`) dipindahkan ke `lib/routes.dart` agar deep link FCM dan GoRouter memakai konstanta yang sama.
- Parsing `RemoteMessage` → route diekstrak ke fungsi murni `routeFromMessage(Map<String, dynamic> data)` di `lib/messaging/route_parser.dart` agar bisa diunit-test tanpa Firebase.
- Pemetaan `DioException` → pesan ramah pengguna (401, timeout, offline) dipindahkan ke `lib/data/api_errors.dart` agar UI hanya menerima pesan, bukan exception mentah.

### Testing: unit test tanpa Firebase sungguhan
Dibuat `test/auth_push_test.dart` untuk menguji logika di sekitar Firebase:
- `routeFromMessage` menangani route kosong, tanpa slash, dan dengan slash.
- Data payload membawa `id` pengumuman.
- Provider auth membaca status login dari token.
- Refresh gagal → sesi dibersihkan (paksa login ulang).

Jalankan:

```bash
flutter analyze
flutter test
```

Hasil: `flutter analyze` 0 issues, `flutter test` 4/4 lulus.

### Error umum dan solusinya

| Gejala | Penyebab umum | Solusi |
|---|---|---|
| Token null di emulator | Emulator tanpa Google Play Services | Pakai emulator dengan ikon Play Store atau perangkat fisik |
| Banner tidak muncul saat foreground | Mengandalkan banner otomatis sistem | Tampilkan manual via `flutter_local_notifications` di `onMessage` |
| Klik notifikasi tidak navigasi (terminated) | `getInitialMessage` tidak dipanggil saat startup | Panggil `handleTerminated` setelah router siap, teruskan `data.route` |
| 401 berulang meski sudah login | Interceptor refresh tidak mengulang request / refresh ikut kedaluwarsa | Ulangi request sekali setelah refresh; bila gagal, `clear()` dan arahkan ke `/login` |
| `MissingPluginException` secure storage / messaging | Hot reload setelah tambah plugin | Hentikan penuh lalu `flutter run` ulang |
| Notifikasi iOS tidak muncul | Belum ada APNs key / capability push | Konfigurasi APNs di Firebase Console + aktifkan Push di Xcode |

### Checklist verifikasi mandiri
- [✅] Token hanya di `flutter_secure_storage`, tidak di SharedPreferences/log/screenshot penuh.
- [✅] 401 memicu refresh sekali lalu retry; refresh mati memaksa login ulang.
- [✅] Ketiga app state teruji dengan tabel bukti; klik masuk ke rute yang benar.
- [✅] Topik untuk broadcast, token untuk pesan personal.
- [✅] `flutter analyze` bersih dan semua test lulus.