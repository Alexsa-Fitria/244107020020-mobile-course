# 06 - Authentication, Security & FCM (Campus Notify)

## Tujuan
Membangun aplikasi **Campus Notify** yang menerapkan autentikasi aman (secure token storage + refresh otomatis) serta integrasi Firebase Cloud Messaging (FCM) untuk tiga state aplikasi (foreground, background, terminated) dengan deep link dan topic messaging.

## Fitur Utama
- Login mock (siap diganti Firebase Auth) dengan guard route GoRouter.
- Token disimpan aman di `flutter_secure_storage`.
- Dio interceptor otomatis refresh token saat 401 (sekali retry, gagal → clear & logout).
- FCM: permission, token lifecycle, subscribe topic `pengumuman-kampus`.
- Tiga app state handler: foreground (local notification manual), background (`onMessageOpenedApp`), terminated (`getInitialMessage`).
- Deep link ke `/pengumuman/:id` via custom data `route`.
- Refactoring: `routes.dart`, `route_parser.dart`, `api_errors.dart`.
- Unit test tanpa Firebase sungguhan (`test/auth_push_test.dart`).

## Stack Teknologi
- Flutter, Riverpod, GoRouter, Dio
- `flutter_secure_storage`, `firebase_core`, `firebase_messaging`, `flutter_local_notifications`

## Cara Menjalankan
1. `flutter pub get`
2. Pastikan `android/app/google-services.json` tersedia.
3. Plugin `com.google.gms.google-services` aktif di Gradle.
4. Izin `POST_NOTIFICATIONS` ada di `AndroidManifest.xml`.
5. Jalankan di perangkat fisik Android dengan Google Play Services: `flutter run`.
6. Login: `admin@kampus.ac.id` / `password123`.

## Hasil Pengujian (3 App State)

| State | Yang diharapkan | Cara uji | Hasil |
|---|---|---|---|
| Foreground | Banner lokal muncul, klik masuk `/pengumuman/3` | App terbuka, kirim dari Firebase Console dengan custom data `route=/pengumuman/3` | ✅ |
| Background | Banner sistem muncul, klik masuk `/pengumuman/3` | Tekan Home, kirim notif, klik banner | ✅ |
| Terminated | App buka langsung ke `/pengumuman/3` | Swipe-close app, kirim notif, klik banner | ✅ |

## Bukti Screenshot
- `screenshots/05_notification.png` — izin notifikasi
- `screenshots/06_fcm_console.png` — form Firebase Console
- `screenshots/07_fcm_background.png` — banner saat background
- `screenshots/08_flutter_analyze&test.png` — bukti analyze & test
- Screenshot deep link / halaman pengumuman ada di folder `screenshots/`

## Refactoring & Testing
- `lib/routes.dart` — konstanta rute.
- `lib/messaging/route_parser.dart` — pure function parsing route.
- `lib/data/api_errors.dart` — mapping `DioException`.
- `test/auth_push_test.dart` — 4 test lulus.
- `flutter analyze` — 0 issues.

## Refleksi
1. **Mengapa refresh token tidak boleh disimpan di SharedPreferences? Apa risikonya bila bocor?**
   SharedPreferences menyimpan data plaintext di penyimpanan internal aplikasi (`/data/data/<pkg>/shared_prefs/`) yang dapat dibaca saat perangkat di-root, di-backup, atau via adb backup. Jika bocor, penyerang bisa meminta access token baru tanpa kata sandi. `flutter_secure_storage` memakai Android Keystore / iOS Keychain yang terenkripsi dan terikat ke perangkat.

2. **Apa yang rusak bila `onTokenRefresh` diabaikan selama satu semester perkuliahan?**
   Backend akan menyimpan token FCM yang basi. Saat perangkat di-reinstall, data di-clear, atau token dirotasi, pengiriman push ke token lama gagal. Mahasiswa tidak akan menerima notifikasi sampai login ulang dan token baru terkirim — bisa berbulan-bulan tanpa sadar.

3. **Kapan memakai topik dan kapan memakai token perangkat? Beri contoh pesan kampus untuk masing-masing.**
   - **Topik**: broadcast ke banyak pengguna, mis. `pengumuman-kampus` untuk info libur nasional atau jadwal KRS.
   - **Token perangkat**: pesan personal/targeted, mis. tagihan SPP atas nama mahasiswa tertentu atau jadwal ujian pribadi.

4. **Bagian mana dari draf AI yang Anda tolak atau perbaiki, dan mengapa?**
   - Menghapus VAPID key yang di-hardcode (hanya untuk Web, berisiko membocorkan secret).
   - Mengganti `getToken()`/`onTokenRefresh` yang deprecated di `firebase_messaging` v17 menjadi `register()`/`onRegistered`.
   - Menyesuaikan `_local.show()` ke named parameters di `flutter_local_notifications` v22.
   - Memindahkan inisialisasi `GoRouter` ke `initState` agar tidak ter-reset saat rebuild.
   Detail lengkap ada di `docs/ai-challenge.md`.

## Referensi Pendukung
- Slide Week 6 Authentication, Security & FCM
- FCM Flutter client (setup & token)
- FCM message types: notification vs data
- Firebase Auth for Flutter
- flutter_secure_storage package
- flutter_local_notifications package
- GoRouter redirect & deep linking
- OWASP Mobile Top 10
- Learn Dart in Y Minutes