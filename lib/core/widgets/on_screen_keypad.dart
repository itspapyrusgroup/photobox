import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

/// Menerapkan satu tombol keypad ke [controller] pada posisi kursor (atau mengganti pilihan).
/// `<` menghapus satu karakter sebelum kursor, `CLEAR` mengosongkan, selain itu menyisipkan teks tombol.
void applyKeypadKey(TextEditingController controller, String key) {
  final value = controller.value;
  final text = value.text;
  final sel = value.selection;
  final start = sel.isValid ? sel.start.clamp(0, text.length) : text.length;
  final end = sel.isValid ? sel.end.clamp(0, text.length) : text.length;

  if (key == 'CLEAR') {
    controller.value = const TextEditingValue();
    return;
  }
  if (key == '<') {
    if (start != end) {
      controller.value = TextEditingValue(
        text: text.replaceRange(start, end, ''),
        selection: TextSelection.collapsed(offset: start),
      );
    } else if (start > 0) {
      controller.value = TextEditingValue(
        text: text.replaceRange(start - 1, start, ''),
        selection: TextSelection.collapsed(offset: start - 1),
      );
    }
    return;
  }
  controller.value = TextEditingValue(
    text: text.replaceRange(start, end, key),
    selection: TextSelection.collapsed(offset: start + key.length),
  );
}

/// Keypad huruf dan angka di dalam aplikasi untuk kios/PC booth (Linux tidak punya keyboard layar yang andal).
/// Mengetik langsung ke [controller]; keyboard fisik atau pemindai tetap bisa dipakai bersamaan.
class OnScreenKeypad extends StatelessWidget {
  const OnScreenKeypad({
    super.key,
    required this.controller,
    this.onSubmit,
    this.keyHeight = 52,
    this.submitLabel,
    this.numericOnly = false,
  });

  final TextEditingController controller;

  /// Dipanggil saat tombol "OK" ditekan (opsional; tombol hanya tampil bila diisi).
  final VoidCallback? onSubmit;
  final double keyHeight;
  final String? submitLabel;

  /// Hanya angka 0-9 (susunan 3x4: 1-9, lalu CLEAR, 0, backspace).
  final bool numericOnly;

  static const _numericRows = <List<String>>[
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['CLEAR', '0', '<'],
  ];

  static const _rows = <List<String>>[
    ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
    ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
    ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
    ['Z', 'X', 'C', 'V', 'B', 'N', 'M', '<'],
  ];

  @override
  Widget build(BuildContext context) {
    // ExcludeFocus: menekan tombol tidak mencuri fokus dari field teks (kursor tetap tampil, keyboard fisik tetap jalan).
    return ExcludeFocus(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in (numericOnly ? _numericRows : _rows))
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                for (final key in row)
                  Expanded(child: _Key(label: key, height: keyHeight, controller: controller)),
              ],
            ),
          ),
        if (!numericOnly || onSubmit != null)
        Row(
          children: [
            if (!numericOnly)
            Expanded(
              flex: 2,
              child: _Key(label: 'CLEAR', height: keyHeight, controller: controller),
            ),
            if (onSubmit != null)
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: SizedBox(
                    height: keyHeight,
                    child: FilledButton(
                      onPressed: onSubmit,
                      style: FilledButton.styleFrom(
                        backgroundColor: MyColors.fadedJade,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(submitLabel ?? 'OK',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    ));
  }
}

class _Key extends StatelessWidget {
  const _Key({required this.label, required this.height, required this.controller});

  final String label;
  final double height;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final isAction = label == '<' || label == 'CLEAR';
    return Padding(
      padding: const EdgeInsets.all(2),
      child: SizedBox(
        height: height,
        child: FilledButton(
          key: ValueKey('keypad-$label'),
          onPressed: () => applyKeypadKey(controller, label),
          style: FilledButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: isAction ? MyColors.girvy : const Color(0xFFF2F2F2),
            foregroundColor: MyColors.mineSharft,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: label == '<'
              ? const Icon(Icons.backspace_outlined)
              : Text(label,
                  style: TextStyle(
                    fontSize: label == 'CLEAR' ? 14 : 24,
                    fontWeight: FontWeight.w600,
                  )),
        ),
      ),
    );
  }
}
