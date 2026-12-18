import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/core/security/secure_token_store.dart';

class FakeSecureTokenStore implements SecureTokenStore {
  String? _access;
  String? _refresh;

  @override
  Future<void> save({required String access, required String refresh}) async {
    _access = access;
    _refresh = refresh;
  }

  @override
  Future<String?> readAccess() async => _access;

  @override
  Future<String?> readRefresh() async => _refresh;

  @override
  Future<void> clear() async {
    _access = null;
    _refresh = null;
  }
}

void main() {
  group('SecureTokenStore (fake)', () {
    test('menyimpan access dan refresh token', () async {
      final store = FakeSecureTokenStore();
      await store.save(access: 'a1', refresh: 'r1');
      expect(await store.readAccess(), 'a1');
      expect(await store.readRefresh(), 'r1');
    });

    test('logout menghapus token', () async {
      final store = FakeSecureTokenStore();
      await store.save(access: 'a1', refresh: 'r1');
      await store.clear();
      expect(await store.readAccess(), isNull);
      expect(await store.readRefresh(), isNull);
    });
  });
}
