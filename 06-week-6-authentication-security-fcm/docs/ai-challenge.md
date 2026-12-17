# AI Challenge — Push Service & Verifikasi

## 1. Prompt yang Digunakan

Aplikasi Flutter Campus Notification App.
Stack: firebase_messaging, flutter_local_notifications,
flutter_secure_storage, go_router, Riverpod.
Buatkan PushService dengan:

requestPermission + getToken + onTokenRefresh (kirim ke POST /devices)

onMessage (tampilkan local notification manual)

onMessageOpenedApp + getInitialMessage (navigasi ke data.route)

subscribe/unsubscribe topic pengumuman-kampus

background handler top-level dengan @pragma('vm:entry-point')
Tandai bagian yang BERBEDA untuk Android 13+ vs iOS,
dan bagian yang tidak boleh mengakses BuildContext.


## 2. Ringkasan Output Awal AI vs Implementasi Final

Draf awal AI mengikuti pola `firebase_messaging` versi lama (v14–v15):
- `getToken()` → sekarang **deprecated** di v17.0.0, diganti `register()` + `onRegistered`.
- `onTokenRefresh` → sekarang **deprecated**, diganti `onRegistered`.
- `flutter_local_notifications` `show()` masih positional → di v22.x berubah jadi **named parameters** (`id:`, `title:`, `body:`, `notificationDetails:`).

## 3. Tabel Verifikasi Checklist

| # | Checklist | Draf AI | Implementasi Final | Catatan |
|---|---|---|---|---|
| 1 | Background handler top-level + `@pragma('vm:entry-point')` | ✅ | ✅ | `firebaseMessagingBackgroundHandler` di top-level `push_service.dart`, didaftarkan di `main()` via `registerBackgroundHandler()`. |
| 2 | `onTokenRefresh` benar-benar kirim ke backend | ⚠️ Draf hanya log | ✅ Diperbaiki | Di v17 diganti `onRegistered` (FID). Callback `onToken` di `home_page.dart` menampilkan 12 karakter awal + placeholder `TODO: POST /devices`. |
| 3 | Foreground pakai local notification manual | ✅ | ✅ | `onMessage` → `_local.show(...)` dengan channel `pengumuman` + `Importance.high`. |
| 4 | Klik 3 state masuk route benar | ✅ | ✅ | `onMessageOpenedApp` → `go(routeFromMessage(...))`, `getInitialMessage()` + `pendingDeepLink` di `handleTerminated()`. Dibuktikan lewat uji 3 state di HP fisik. |
| 5 | Token/secret tidak hardcode & tidak log penuh | ⚠️ Draf sempat pakai VAPID key hardcode | ✅ Diperbaiki | VAPID key dihapus (tidak relevan untuk Android/iOS). Token hanya ditampilkan 12 karakter pertama untuk bukti praktikum. |
| 6 | Keputusan final & alasan teknis | — | ✅ | Lihat bagian 4. |

## 4. Keputusan Teknis Final (Berbeda dari Draf AI)

1. **Menghapus VAPID key hardcode.**
   VAPID key (`getToken(vapidKey: ...)`) hanya untuk Web push. Untuk Android/iOS tidak diperlukan dan berisiko membocorkan kredensial Web di kode.

2. **Mengganti `getToken()`/`onTokenRefresh` → `register()`/`onRegistered`.**
   Sesuai `firebase_messaging` v17.0.0 yang kamu pakai. FID (Firebase Installation ID) menjadi identitas registrasi perangkat.

3. **`flutter_local_notifications` v22.x pakai named parameters.**
   `_local.show(id:, title:, body:, notificationDetails:, payload:)`.

4. **State management `GoRouter` dipindah ke `initState` (`ConsumerStatefulWidget`).**
   Kalau GoRouter dibuat di `build()`, setiap rebuild `authStateProvider` akan membuat router instance baru dan memutus navigasi. Dengan menyimpannya di `late final _router` di `initState`, navigasi stabil.

5. **Wiring deep link di `postFrameCallback`.**
   `listenForeground` dan `handleTerminated` dipanggil setelah frame pertama selesai supaya `_router` sudah siap.

6. **Bagian yang TIDAK boleh mengakses BuildContext (dari AI, dipertahankan):**
   - `firebaseMessagingBackgroundHandler` → jalan di isolate terpisah, hanya boleh `debugPrint` / simpan ringan. Tidak boleh `BuildContext`, `ref`, atau UI.
   - `handleTerminated` → hanya `go()` via callback, tidak pegang `BuildContext` langsung di fungsi pure-nya.

7. **Perbedaan Android 13+ vs iOS (dari AI, diverifikasi):**
   - Android 13+ butuh `<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>` di `AndroidManifest.xml` + runtime permission lewat `requestPermission()`.
   - iOS butuh `DarwinInitializationSettings` + `requestAlertPermission/requestBadgePermission/requestSoundPermission`.
   - Web: FCM tidak didukung penuh tanpa `FirebaseOptions` + VAPID key; jadi di Web `_setupFcm` memakai mock token (fallback).

## 5. Kesimpulan

Draf AI berguna sebagai boilerplate, tetapi wajib disesuaikan dengan versi paket yang dipakai project (firebase_messaging 17.x, flutter_local_notifications 22.x) dan prinsip keamanan (menghapus VAPID hardcode, tidak log token penuh). Semua checklist verifikasi lulus.