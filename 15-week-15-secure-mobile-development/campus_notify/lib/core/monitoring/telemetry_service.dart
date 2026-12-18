import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class LogSanitizer {
  static final _token = RegExp(r'Bearer\s+[A-Za-z0-9\-\._~]+');
  static final _email = RegExp(r'[\w\.-]+@[\w\.-]+\.\w+');
  static final _query = RegExp(r'\?[^\s]+');
  static final _userId = RegExp(r'user_id=\S+');

  static String sanitize(String raw) {
    return raw
        .replaceAll(_token, 'Bearer [REDACTED_TOKEN]')
        .replaceAll(_email, '[REDACTED_EMAIL]')
        .replaceAll(_query, '?[REDACTED_QUERY]')
        .replaceAll(_userId, 'user_id=[REDACTED_ID]');
  }
}

abstract interface class TelemetryService {
  Future<void> logBetaFeedback({String screen});
  Future<void> recordNonFatal(Object error, StackTrace stack);
}

class FirebaseTelemetryService implements TelemetryService {
  @override
  Future<void> logBetaFeedback({String screen = 'home'}) async {
    await FirebaseAnalytics.instance.logEvent(
      name: 'beta_feedback_sent',
      parameters: {'screen_name': screen},
    );
  }

  @override
  Future<void> recordNonFatal(Object error, StackTrace stack) async {
    await FirebaseCrashlytics.instance.recordError(
      error,
      stack,
      reason: 'beta_non_fatal',
      fatal: false,
    );
  }
}
