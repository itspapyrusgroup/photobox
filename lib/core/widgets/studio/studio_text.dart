import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';

/// Tipografi konsep "Studio Kertas": serif besar untuk judul & angka, Plus Jakarta Sans untuk teks dan tombol.
class StudioText {
  const StudioText._();

  static const String displayFamily = 'DMSerifDisplay';
  static const String bodyFamily = 'PlusJakartaSans';

  /// Judul besar (serif). [size] sudah dalam satuan layar (mis. `64.h`).
  static TextStyle display(double size, {Color color = StudioColors.ink}) =>
      TextStyle(
        fontFamily: displayFamily,
        fontSize: size,
        height: 1.05,
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle body(
    double size, {
    FontWeight weight = FontWeight.w500,
    Color color = StudioColors.inkSoft,
    double height = 1.45,
  }) =>
      TextStyle(
        fontFamily: bodyFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );

  /// Label kecil huruf kapital berjarak (mis. "KODE TRANSAKSI").
  static TextStyle eyebrow(double size, {Color color = StudioColors.inkSoft}) =>
      TextStyle(
        fontFamily: bodyFamily,
        fontSize: size,
        fontWeight: FontWeight.w800,
        letterSpacing: size * 0.14,
        color: color,
      );
}

/// Satuan skala untuk layar Studio Kertas. Landscape memakai skala tinggi (sama seperti `.h`); portrait memakai skala
/// LEBAR. Booth CCTV berlayar portrait ±1080x1920: skala tinggi (2,3x) membuat judul dan tombol raksasa dan
/// memotong isi layar, sedangkan skala lebar menjaga proporsinya. Pemakaian: `80 * studioUnit(context)`.
double studioUnit(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return size.height > size.width
      ? size.width / 834
      : ScreenUtil().scaleHeight;
}

/// True bila layar portrait (lebih tinggi daripada lebar).
bool isPortraitScreen(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return size.height > size.width;
}
