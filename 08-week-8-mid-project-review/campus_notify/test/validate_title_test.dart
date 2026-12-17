import 'package:flutter_test/flutter_test.dart';
import 'package:campus_notify/core/validate.dart';

void main() {
  test('validateTitle menolak judul kosong', () {
    expect(validateTitle(''), 'Judul tidak boleh kosong');
    expect(validateTitle('   '), 'Judul tidak boleh kosong');
    expect(validateTitle(null), 'Judul tidak boleh kosong');
  });

  test('validateTitle menerima judul valid', () {
    expect(validateTitle('Libur semester'), isNull);
  });
}
