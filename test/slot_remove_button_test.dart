import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/widgets/slot_remove_button.dart';

void main() {
  test('diameter mengikuti sisi terpendek slot dan dibatasi 36..120', () {
    expect(SlotRemoveButton.diameterFor(500, 300), closeTo(66, 1e-9));
    expect(SlotRemoveButton.diameterFor(100, 100), 36);
    expect(SlotRemoveButton.diameterFor(2000, 2000), 120);
  });

  testWidgets('tap tombol X memanggil onPressed', (tester) async {
    var pressed = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 300,
          height: 300,
          child: Stack(children: [
            SlotRemoveButton(
              slotWidth: 300,
              slotHeight: 300,
              onPressed: () => pressed++,
            ),
          ]),
        ),
      ),
    ));
    await tester.tap(find.byKey(const ValueKey('slot-remove-button')));
    expect(pressed, 1);
    expect(find.byIcon(Icons.close), findsOneWidget);
  });
}
