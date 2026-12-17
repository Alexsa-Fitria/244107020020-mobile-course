import '../../data/ai_service.dart';

class AskAi {
  const AskAi(this._service);
  final AiService _service;

  Future<String> call(String question) {
    final trimmed = question.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Pertanyaan tidak boleh kosong.');
    }
    return _service.ask(trimmed);
  }
}
