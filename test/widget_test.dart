// Mini Katalog - temel smoke test.
// Uygulamanın hatasız başladığını ve başlangıçta yükleme göstergesinin
// görüntülendiğini doğrular.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Uygulama başlar ve yükleme göstergesi gösterir',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniKatalogApp());

    // İlk karede ürünler asenkron yüklendiği için yükleme göstergesi görünür.
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
