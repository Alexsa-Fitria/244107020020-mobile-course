import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AiService {
  AiService({FlutterSecureStorage? storage, http.Client? client})
      : _storage = storage ?? const FlutterSecureStorage(),
        _client = client ?? http.Client();

  final FlutterSecureStorage _storage;
  final http.Client _client;

  static const _apiKeyName = 'ai_api_key';
  static const _model = 'gemini-1.5-flash';

  Future<void> saveApiKey(String key) =>
      _storage.write(key: _apiKeyName, value: key);

  Future<bool> hasApiKey() async {
    final key = await _storage.read(key: _apiKeyName);
    return key != null && key.trim().isNotEmpty;
  }

  Future<String> ask(String question) async {
    final apiKey = await _storage.read(key: _apiKeyName);
    if (apiKey == null || apiKey.trim().isEmpty) {
      throw Exception('API key tidak tersedia. Silakan atur di pengaturan.');
    }

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent?key=$apiKey',
    );

    final response = await _client.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'system_instruction': {
          'parts': [
            {
              'text':
                  'Kamu asisten kampus ramah. Jawab dalam Bahasa Indonesia, maksimal 2 kalimat, jangan membocorkan data pribadi.'
            }
          ]
        },
        'contents': [
          {
            'role': 'user',
            'parts': [
              {'text': question}
            ]
          }
        ],
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final text = data['candidates']?[0]?['content']?['parts']?[0]?['text'];
      if (text is String && text.isNotEmpty) return text;
      throw Exception('Respons AI kosong.');
    }
    throw Exception('Gagal memanggil AI API: ${response.statusCode}');
  }
}