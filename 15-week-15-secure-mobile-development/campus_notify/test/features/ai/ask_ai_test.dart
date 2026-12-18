import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/features/ai/domain/usecases/ask_ai.dart';
import 'package:campus_notify/features/ai/data/ai_service.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

void main() {
  final service = AiService(
    storage: const FlutterSecureStorage(),
    client: http.Client(),
  );

  test('AskAi menolak pertanyaan kosong', () {
    final askAi = AskAi(service);
    expect(
      () => askAi.call('   '),
      throwsArgumentError,
    );
  });
}