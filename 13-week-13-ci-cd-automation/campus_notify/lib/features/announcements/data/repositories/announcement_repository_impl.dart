import 'package:dio/dio.dart';

import '../../../../core/failures.dart';
import '../../domain/entities/announcement.dart';
import '../../domain/repositories/announcement_repository.dart';
import '../models/announcement_model.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  AnnouncementRepositoryImpl({required this.dio});

  final Dio dio;
  List<Announcement>? _cache;

  @override
  Future<({List<Announcement> announcements, Failure? failure})>
  fetchAnnouncements() async {
    if (_cache != null) {
      return (announcements: _cache!, failure: null);
    }
    try {
      final res = await dio.get('/announcements');
      final raw = res.data;
      final List data = raw is List ? raw : (raw['data'] as List? ?? const []);
      final list = data
          .map(
            (e) =>
                AnnouncementModel.fromJson(e as Map<String, dynamic>)
                    .toEntity(),
          )
          .toList();
      _cache = list;
      return (announcements: list, failure: null);
    } catch (e) {
      return (
        announcements: const <Announcement>[],
        failure: NetworkFailure('Gagal memuat pengumuman: $e'),
      );
    }
  }
}
