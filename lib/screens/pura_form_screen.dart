import 'package:material_ui/material_ui.dart';

class PuraFormScreen extends StatelessWidget {
  final int? puraId;

  const PuraFormScreen({
    super.key,
    this.puraId,
  });

  bool get isEditMode => puraId != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'Ubah Pura' : 'Tambah Pura'),
      ),
      body: Center(
        child: Text(isEditMode ? 'Form Ubah Pura #$puraId' : 'Form Tambah Pura'),
      ),
    );
  }
}
