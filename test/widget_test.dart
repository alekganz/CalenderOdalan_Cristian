import 'package:flutter_test/flutter_test.dart';
import 'package:pengingat_odalan_pura/app.dart';
import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/providers/calendar_provider.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/services/pura_repository.dart';
import 'package:provider/provider.dart';

class _FakePuraRepository extends PuraRepository {
  @override
  Future<List<Pura>> getAllPura() async => [];
}

void main() {
  testWidgets('Menampilkan shell navigasi dengan tab Daftar, Kalender, Tentang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<PuraProvider>(
            create: (_) => PuraProvider(repository: _FakePuraRepository()),
          ),
          ChangeNotifierProvider<CalendarProvider>(
            create: (_) => CalendarProvider(),
          ),
        ],
        child: const PengingatOdalanApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daftar'), findsOneWidget);
    expect(find.text('Kalender'), findsOneWidget);
    expect(find.text('Tentang'), findsOneWidget);
  });
}
