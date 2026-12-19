import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

class PengingatOdalanApp extends StatelessWidget {
  const PengingatOdalanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pengingat Odalan Pura',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const Scaffold(
        body: Center(
          child: Text('Setup Tema Berhasil'),
        ),
      ),
    );
  }
}
