# AI Log — Minggu 9 (AI-Assisted Development)

## 1. Prompt 5 Slot

**Peran:** Senior Flutter Developer.

**Konteks:** Feature-first, Riverpod, GoRouter, Dio, Clean Architecture (presentation → domain ← data). Proyek `campus_notify`, fitur announcements. Domain bebas Flutter/Dio.

**Tugas:** Menambahkan fitur pencarian judul pada announcements beserta empty state.

**Batasan:**
- Jangan mengubah arsitektur.
- Maksimal 80 baris kode baru.
- Jangan memanggil Dio dari widget.

**Output:** Kode, 3 test case, dan cara uji manual.

## 2. Konteks yang Ditempel ke AI

- Struktur fitur:
  - `lib/features/announcements/domain/entities/announcement.dart`
  - `lib/features/announcements/domain/repositories/announcement_repository.dart`
  - `lib/features/announcements/domain/usecases/get_announcements.dart`
  - `lib/features/announcements/presentation/providers/announcement_providers.dart`
  - `lib/pages/home_page.dart`
  - `lib/pages/announcement_page.dart`
- Entity Announcement: id, title, body, publishedAt (DateTime).
- Repository: `Future<({List<Announcement> announcements, Failure? failure})> fetchAnnouncements()`
- Use case: `GetAnnouncements(repository).call()`
- Provider: `announcementsProvider = FutureProvider<List<Announcement>>`
- Dependencies (pubspec.lock):
  - flutter_riverpod 3.5.0
  - go_router 18.2.1
  - dio 5.11.1
  - firebase_core 5.3.0

## 3. Output Awal AI

### 3.1 Use Case Domain (Kandidat)

```dart
// lib/features/announcements/domain/usecases/search_announcements.dart
import '../entities/announcement.dart';

class SearchAnnouncements {
  const SearchAnnouncements();

  List<Announcement> call(List<Announcement> items, String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return items;
    return items.where((a) => a.title.toLowerCase().contains(q)).toList();
  }
}
```

### 3.2 Provider Tambahan (Kandidat)

Tambahkan kode berikut pada `announcement_providers.dart`.

```dart
// tambahan di announcement_providers.dart

final searchQueryProvider = StateProvider<String>((ref) => '');

final filteredAnnouncementsProvider =
    Provider<AsyncValue<List<Announcement>>>((ref) {
  final async = ref.watch(announcementsProvider);
  final query = ref.watch(searchQueryProvider);

  return async.whenData(
    (list) => const SearchAnnouncements().call(list, query),
  );
});
```
- **Catatan verifikasi API**: Output awal AI memakai `StateProvider`, namun pada flutter_riverpod 3.5.0 `StateProvider` tidak tersedia default → diganti ke `NotifierProvider<SearchQueryNotifier, String>` (lihat `announcement_providers.dart`).

### 3.3 UI HomePage (Kandidat)

Tambahkan fitur pencarian pada bagian `body` HomePage.

```dart
// body: Column(
//   children: [
//     Padding(
//       padding: const EdgeInsets.all(12),
//       child: TextField(
//         decoration: const InputDecoration(
//           prefixIcon: Icon(Icons.search),
//           hintText: 'Cari judul pengumuman...',
//           border: OutlineInputBorder(),
//         ),
//         onChanged: (v) =>
//             ref.read(searchQueryProvider.notifier).state = v,
//       ),
//     ),
//     Expanded(
//       child: ref.watch(filteredAnnouncementsProvider).when(
//         data: (list) => list.isEmpty
//             ? const Center(
//                 child: Text('Tidak ada pengumuman yang cocok'),
//               )
//             : ListView.builder(
//                 itemCount: list.length,
//                 itemBuilder: (context, i) => ListTile(
//                   title: Text(list[i].title),
//                   subtitle: Text(list[i].body, maxLines: 2),
//                 ),
//               ),
//         loading: () =>
//             const Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text('Gagal memuat: $e')),
//       ),
//     ),
//   ],
// )
```

### 3.4 Test (Kandidat)

Buat file `test/features/announcements/search_announcements_test.dart`.

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/features/announcements/domain/entities/announcement.dart';
import 'package:campus_notify/features/announcements/domain/usecases/search_announcements.dart';

void main() {
  final list = [
    Announcement(
      id: '1',
      title: 'Belanja Mingguan',
      body: 'x',
      publishedAt: DateTime(2026),
    ),
    Announcement(
      id: '2',
      title: 'belanja bulanan',
      body: 'x',
      publishedAt: DateTime(2026),
    ),
    Announcement(
      id: '3',
      title: 'Rapat Kampus',
      body: 'x',
      publishedAt: DateTime(2026),
    ),
  ];

  test('filter abaikan huruf besar/kecil', () {
    final result =
        const SearchAnnouncements().call(list, 'belanja');

    expect(result, hasLength(2));
  });

  test('query tak cocok kembalikan kosong', () {
    final result =
        const SearchAnnouncements().call(list, 'zzz-tak-ada');

    expect(result, isEmpty);
  });
}
```

## 4. Verifikasi 6 Langkah

- [x] Baca tiap baris.
- [x] Cek import domain bersih.
- [x] Cek API nyata (grep/autocomplete).
- [x] `flutter analyze` nol warning.
- [x] 1 test sukses + 1 test gagal.
- [x] Uji manual 3 query.

## 5. Debug Log

- **Bug**: Filter pencarian awalnya case-sensitive (`a.title.contains(query)` tanpa `toLowerCase()`), sehingga query "belanja" tidak menemukan "Belanja Mingguan".
- **Reproduksi**: ubah sementara use case ke case-sensitive, jalankan `flutter test test\features\announcements\search_announcements_test.dart` → test `filter abaikan huruf besar/kecil` merah (dapat 1, harusnya 2).
- **Perbaikan**: normalisasi query dan title dengan `toLowerCase()` di use case domain murni `SearchAnnouncements`.
- **Verifikasi**: `flutter test` → semua hijau (10 tests passed). `flutter analyze` → No issues found.

## 6. Tabel Terima/Tolak Saran AI

| # | Temuan AI | Level | Keputusan | Alasan Teknis | Bukti |
|---|---|---|---|---|---|
| 1 | Filter case-sensitive | Blocker | Terima + perbaiki | Bug terkonfirmasi test merah | flutter test merah sebelum fix |
| 2 | Tambah caching di use case | Saran | Tolak | Use case harus murni; caching di data layer | grep domain bebas Dio |
| 3 | Pecah widget list | Saran | Terima + refactor | Build terlalu panjang | flutter analyze bersih |

