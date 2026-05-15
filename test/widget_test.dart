import 'package:flutter_test/flutter_test.dart';

import 'package:latres_d/utils/formatters.dart';

void main() {
  test('formatDollar menampilkan dua angka desimal', () {
    expect(formatDollar(12.5), r'$12.50');
  });
}
