import 'package:dio/dio.dart';

import '../../../../core/failures.dart';
import '../../domain/entities/announcement.dart';
import '../../domain/repositories/announcement_repository.dart';
import '../models/announcement_model.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  AnnouncementRepositoryImpl({required this.dio});

  final Dio dio;

  @override
  Future<({List<Announcement> announcements, Failure? failure})>
  fetchAnnouncements() async {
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
      return (announcements: list, failure: null);
    } catch (e) {
      return (
        announcements: const <Announcement>[],
        failure: NetworkFailure('Gagal memuat pengumuman: $e'),
      );
    }
  }
}
