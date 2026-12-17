# Telemetry Sanitization Checks

- `LogSanitizer.sanitize` menyamarkan Bearer token, email, query string, dan `user_id`.
- Event Analytics hanya `beta_feedback_sent` + `screen_name`.
- Crashlytics hanya menerima error + stack trace.
- Tidak ada PII (email/token/ID) dikirim ke layanan monitoring.
- Diverifikasi oleh `test/core/monitoring/telemetry_service_test.dart`.
