import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/widgets/adaptive_screen_util.dart';

/// Skala `.h` harus berbasis tinggi di landscape (seperti dulu) dan berbasis LEBAR di portrait, agar layar portrait
/// (booth CCTV 1080x1920) tidak memakai skala 2,3x yang membuat isi lebih lebar dari layar.
void main() {
  Future<double> scaleFor(WidgetTester tester, Size logical) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = logical;
    addTearDown(tester.view.reset);

    late double scale;
    await tester.pumpWidget(
      AdaptiveScreenUtil(
        child: Builder(
          builder: (context) {
            scale = ScreenUtil().scaleHeight;
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pump();
    return scale;
  }

  testWidgets('landscape: skala = tinggi / 834', (tester) async {
    final scale = await scaleFor(tester, const Size(1920, 1080));
    expect(scale, closeTo(1080 / 834, 0.01));
  });

  testWidgets('portrait 1080x1920: skala = lebar / 834, bukan tinggi / 834', (tester) async {
    final scale = await scaleFor(tester, const Size(1080, 1920));
    expect(scale, closeTo(1080 / 834, 0.01));
    expect(scale, lessThan(1920 / 834));
  });
}
