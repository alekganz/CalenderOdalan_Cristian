import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/app.dart';

void main() {
  testWidgets('Menampilkan teks verifikasi setup tema', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PengingatOdalanApp());

    expect(find.text('Setup Tema Berhasil'), findsOneWidget);
  });
}
