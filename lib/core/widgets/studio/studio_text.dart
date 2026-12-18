import 'package:flutter/material.dart';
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
