import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/app.dart';
import 'package:pengingat_odalan_pura/providers/calendar_provider.dart';
import 'package:pengingat_odalan_pura/providers/pura_provider.dart';
import 'package:pengingat_odalan_pura/services/odalan_calculator.dart';
import 'package:pengingat_odalan_pura/services/pura_repository.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  final repository = PuraRepository();
  const calculator = OdalanCalculator();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<PuraProvider>(
          create: (_) => PuraProvider(
            repository: repository,
            calculator: calculator,
          )..load(),
        ),
        ChangeNotifierProvider<CalendarProvider>(
          create: (_) => CalendarProvider(),
        ),
      ],
      child: const PengingatOdalanApp(),
    ),
  );
}
