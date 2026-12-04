import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/widgets/on_screen_keypad.dart';

void main() {
  test('menyisipkan karakter di akhir', () {
    final c = TextEditingController();
    for (final k in ['C', 'R', '0', '7']) {
      applyKeypadKey(c, k);
    }
    expect(c.text, 'CR07');
    expect(c.selection.baseOffset, 4);
  });

  test('menyisipkan di posisi kursor dan mengganti pilihan', () {
    final c = TextEditingController(text: 'CR75');
    c.selection = const TextSelection.collapsed(offset: 2);
    applyKeypadKey(c, '0');
    expect(c.text, 'CR075');
    c.selection = const TextSelection(baseOffset: 2, extentOffset: 5);
    applyKeypadKey(c, '9');
    expect(c.text, 'CR9');
  });

  test('backspace menghapus sebelum kursor, pilihan, dan aman saat kosong', () {
    final c = TextEditingController(text: 'CR12');
    c.selection = const TextSelection.collapsed(offset: 4);
    applyKeypadKey(c, '<');
    expect(c.text, 'CR1');
    c.selection = const TextSelection(baseOffset: 0, extentOffset: 3);
    applyKeypadKey(c, '<');
    expect(c.text, '');
    applyKeypadKey(c, '<');
    expect(c.text, '');
  });

  test('CLEAR mengosongkan', () {
    final c = TextEditingController(text: 'CR123');
    applyKeypadKey(c, 'CLEAR');
    expect(c.text, '');
  });

  testWidgets('menekan tombol mengisi controller dan OK memanggil onSubmit', (tester) async {
    final c = TextEditingController();
    var submitted = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: OnScreenKeypad(controller: c, onSubmit: () => submitted++),
        ),
      ),
    ));
    await tester.tap(find.byKey(const ValueKey('keypad-C')));
    await tester.tap(find.byKey(const ValueKey('keypad-R')));
    await tester.tap(find.byKey(const ValueKey('keypad-5')));
    expect(c.text, 'CR5');
    await tester.tap(find.text('OK'));
    expect(submitted, 1);
  });

  testWidgets('mode angka saja: tidak ada huruf, hanya 0-9, CLEAR, backspace', (tester) async {
    final c = TextEditingController();
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: OnScreenKeypad(controller: c, numericOnly: true),
        ),
      ),
    ));
    expect(find.byKey(const ValueKey('keypad-Q')), findsNothing);
    expect(find.byKey(const ValueKey('keypad-C')), findsNothing);
    for (final d in ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']) {
      expect(find.byKey(ValueKey('keypad-$d')), findsOneWidget);
    }
    await tester.tap(find.byKey(const ValueKey('keypad-0')));
    await tester.tap(find.byKey(const ValueKey('keypad-7')));
    await tester.tap(find.byKey(const ValueKey('keypad-5')));
    expect(c.text, '075');
    await tester.tap(find.byKey(const ValueKey('keypad-<')));
    expect(c.text, '07');
    await tester.tap(find.byKey(const ValueKey('keypad-CLEAR')));
    expect(c.text, '');
  });
}
