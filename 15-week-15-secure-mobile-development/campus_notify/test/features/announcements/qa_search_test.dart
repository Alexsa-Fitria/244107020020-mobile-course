import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/core/failures.dart';
import 'package:campus_notify/features/announcements/domain/entities/announcement.dart';
import 'package:campus_notify/features/announcements/domain/repositories/announcement_repository.dart';
import 'package:campus_notify/features/announcements/domain/usecases/search_announcements.dart';

class FakeAnnouncementRepository implements AnnouncementRepository {
  FakeAnnouncementRepository({this.announcements = const [], this.failure});
  final List<Announcement> announcements;
  final Failure? failure;

  @override
  Future<({List<Announcement> announcements, Failure? failure})>
  fetchAnnouncements() async {
    return (announcements: announcements, failure: failure);
  }
}

void main() {
  final sample = [
    Announcement(id: '1', title: 'Belanja Mingguan', body: 'x', publishedAt: DateTime(2026)),
    Announcement(id: '2', title: 'belanja bulanan', body: 'x', publishedAt: DateTime(2026)),
    Announcement(id: '3', title: 'Rapat Kampus', body: 'x', publishedAt: DateTime(2026)),
  ];

  group('SearchAnnouncements (unit)', () {
    test('menerima query case-insensitive', () {
      final result = const SearchAnnouncements().call(sample, 'belanja');
      expect(result, hasLength(2));
    });

    test('query kosong mengembalikan semua', () {
      expect(const SearchAnnouncements().call(sample, '   '), hasLength(3));
    });

    test('query tak cocok mengembalikan kosong', () {
      expect(const SearchAnnouncements().call(sample, 'zzz'), isEmpty);
    });
  });

  group('FakeAnnouncementRepository (dependensi)', () {
    test('mengembalikan data sukses dari fake', () async {
      final repo = FakeAnnouncementRepository(announcements: sample);
      final res = await repo.fetchAnnouncements();
      expect(res.announcements, hasLength(3));
      expect(res.failure, isNull);
    });

    test('mengembalikan failure dari fake', () async {
      final repo = FakeAnnouncementRepository(failure: const NetworkFailure('offline'));
      final res = await repo.fetchAnnouncements();
      expect(res.failure, isA<NetworkFailure>());
    });
  });
}
