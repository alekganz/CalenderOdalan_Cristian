import 'package:material_ui/material_ui.dart';

class PuraDetailScreen extends StatelessWidget {
  final int puraId;

  const PuraDetailScreen({
    super.key,
    required this.puraId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pura')),
      body: Center(
        child: Text('Detail Pura #$puraId'),
      ),
    );
  }
}
