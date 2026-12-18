import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/ai_service.dart';

final aiServiceProvider = Provider<AiService>((ref) => AiService());

final aiKeyConfiguredProvider = FutureProvider<bool>((ref) async {
  final service = ref.watch(aiServiceProvider);
  return service.hasApiKey();
});
