import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_repository.dart' as legacy;

final legacyAuthRepositoryProvider = Provider<legacy.AuthRepository>(
  (ref) => legacy.AuthRepository(),
);
