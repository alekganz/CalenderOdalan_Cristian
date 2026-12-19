import 'package:material_ui/material_ui.dart';
import 'package:pengingat_odalan_pura/theme/app_theme.dart';

/// Kolom pencarian pura berdasarkan nama dengan tombol hapus cepat.
class SearchField extends StatefulWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final String hintText;

  const SearchField({
    super.key,
    required this.value,
    required this.onChanged,
    this.hintText = 'Cari nama pura...',
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant SearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
      _controller.selection = TextSelection.collapsed(
        offset: _controller.text.length,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: const Icon(
          Icons.search,
          color: AppColors.onSurfaceVariant,
        ),
        suffixIcon: widget.value.isNotEmpty
            ? IconButton(
                tooltip: 'Hapus pencarian',
                onPressed: () {
                  _controller.clear();
                  widget.onChanged('');
                },
                icon: const Icon(
                  Icons.close,
                  color: AppColors.onSurfaceVariant,
                ),
              )
            : null,
        border: const OutlineInputBorder(
          borderRadius: AppRadius.full,
          borderSide: BorderSide(color: AppColors.subtleBorder),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppRadius.full,
          borderSide: BorderSide(color: AppColors.subtleBorder),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.full,
          borderSide: BorderSide(color: AppColors.terracottaCoral, width: 1.5),
        ),
      ),
    );
  }
}
