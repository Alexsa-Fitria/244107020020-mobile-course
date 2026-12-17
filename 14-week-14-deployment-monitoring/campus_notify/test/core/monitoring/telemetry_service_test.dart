import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/core/monitoring/telemetry_service.dart';

class FakeTelemetryService implements TelemetryService {
  String? lastScreen;
  Object? lastError;
  int feedbackCalls = 0;
  int errorCalls = 0;

  @override
  Future<void> logBetaFeedback({String screen = 'home'}) async {
    feedbackCalls++;
    lastScreen = screen;
  }

  @override
  Future<void> recordNonFatal(Object error, StackTrace stack) async {
    errorCalls++;
    lastError = error;
  }
}

void main() {
  group('LogSanitizer', () {
    test('menyamarkan token, email, query, dan user_id', () {
      const raw =
          'Gagal GET https://api.kampus.id/v1/user?token=abc123 oleh user_id=123 email a@b.com header Authorization: Bearer rahasiaToken';
      final out = LogSanitizer.sanitize(raw);
      expect(out, contains('[REDACTED_TOKEN]'));
      expect(out, contains('[REDACTED_EMAIL]'));
      expect(out, contains('[REDACTED_QUERY]'));
      expect(out, contains('[REDACTED_ID]'));
      expect(out, isNot(contains('rahasiaToken')));
      expect(out, isNot(contains('a@b.com')));
    });
  });

  group('TelemetryService (fake)', () {
    test('mencatat event beta_feedback_sent', () async {
      final fake = FakeTelemetryService();
      await fake.logBetaFeedback(screen: 'home');
      expect(fake.feedbackCalls, 1);
      expect(fake.lastScreen, 'home');
    });

    test('mencatat non-fatal error', () async {
      final fake = FakeTelemetryService();
      await fake.recordNonFatal(StateError('boom'), StackTrace.current);
      expect(fake.errorCalls, 1);
      expect(fake.lastError, isA<StateError>());
    });
  });
}
