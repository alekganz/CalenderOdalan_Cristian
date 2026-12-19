import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/app.dart';

void main() {
  testWidgets('Menampilkan shell navigasi dengan tab Daftar, Kalender, Tentang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PengingatOdalanApp());
    await tester.pumpAndSettle();

    expect(find.text('Daftar'), findsOneWidget);
    expect(find.text('Kalender'), findsOneWidget);
    expect(find.text('Tentang'), findsOneWidget);
  });
}
