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
    final result = const SearchAnnouncements().call(list, 'belanja');
    expect(result, hasLength(2));
  });

  test('query tak cocok kembalikan kosong', () {
    final result = const SearchAnnouncements().call(list, 'zzz-tak-ada');
    expect(result, isEmpty);
  });
}
