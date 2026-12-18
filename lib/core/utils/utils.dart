import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:intl/intl.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
export 'package:papyrusphotobox/core/utils/document_cache.dart';

class TouchscreenScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<ui.PointerDeviceKind> get dragDevices => {
        ui.PointerDeviceKind.touch,
        ui.PointerDeviceKind.mouse,
        ui.PointerDeviceKind.stylus,
      };
}

/// Returns a new iterable where the specified [element] is inserted between every two consecutive elements
/// of the original iterable.
///
/// If the iterable is empty, the returned iterable is empty.
/// Otherwise, the first element is yielded, then for each subsequent element, the [element] is yielded
/// before yielding the actual element from the original iterable.
///
/// This extension method uses lazy evaluation.
extension InsertBetween<T> on Iterable<T> {
  Iterable<T> insertBetween(T element) sync* {
    final iterator = this.iterator;
    if (!iterator.moveNext()) return;
    yield iterator.current;
    while (iterator.moveNext()) {
      yield element;
      yield iterator.current;
    }
  }
}

/// A class to represent a 2D matrix.
///
/// Contains:
/// - `data`: The 2D matrix-like array.
/// - `columns`: The number of columns in the matrix.
/// - `rows`: The number of rows in the matrix.
class Matrix<T> {
  final List<List<T>> data;
  final int columns;
  final int rows;

  Matrix(this.data, this.columns, this.rows);
}

/// Splits a 1D array into a 2D matrix-like array with a specified number of rows.
///
/// The function divides the input array into sublists, where each sublist represents
/// a row in the resulting 2D matrix. If the input array cannot be evenly divided into
/// the specified number of rows, the last row will contain the remaining elements.
///
/// ### Parameters:
/// - `inputArray`: A list of elements of type `T` representing the 1D array to be split.
/// - `rows`: The number of rows in the resulting 2D matrix.
///
/// ### Returns:
/// A `Matrix` object containing:
/// - `data`: The 2D matrix-like array.
/// - `columns`: The number of columns in the matrix.
/// - `rows`: The number of rows in the matrix.
///
/// ### Example Usage:
/// ```dart
/// Matrix<int> matrix = splitArrayIntoRows([0, 1, 2, 3, 4, 5, 6, 7, 8], 3);
/// print(matrix.data); // Output: [[0, 1, 2], [3, 4, 5], [6, 7, 8]]
/// print(matrix.columns); // Output: 3
/// print(matrix.rows); // Output: 3
/// ```
@Deprecated('Use transposeByRows instead')
Matrix<T> splitArrayIntoRows<T>(List<T> inputArray, int rows) {
  // Calculate the number of columns per row
  int columns = (inputArray.length / rows).ceil();

  List<List<T>> matrix = [];

  for (int i = 0; i < rows; i++) {
    int start = i * columns;
    int end = start + columns;

    // Ensure the end index does not exceed the array length
    if (end > inputArray.length) {
      end = inputArray.length;
    }

    // Add the sublist to the matrix
    matrix.add(inputArray.sublist(start, end));
  }

  // Return a Matrix object containing the data, columns, and rows
  return Matrix(matrix, columns, rows);
}

extension CurrencyFormatting on num {
  String get toIdr {
    // Determine if the number has a fractional part
    bool hasFractionalPart = this % 1 != 0;

    // Create a NumberFormat instance with the appropriate number of decimal digits
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: hasFractionalPart ? null : 0,
    );

    // Format the number
    String formatted = formatter.format(this);

    // If the number has a fractional part, remove trailing zeros after the decimal point
    if (hasFractionalPart) {
      formatted = formatted.replaceAll(RegExp(r'([,]*0+)(?!.*\d)'), '');
    }

    return formatted;
  }
}

/// Transposes a flat list into a list of lists based on the desired number of rows.
///
/// The function first divides the list into row chunks with a calculated number of columns,
/// and then transposes these chunks so that each resulting sublist represents a column
/// from the original arrangement.
///
/// - Throws an [ArgumentError] if [rowsDesired] is less than or equal to 0.
/// - If [list] is empty, returns an empty list.
/// - Returns a list of lists where each inner list contains elements arranged column-wise.
List<List<T>> transposeByRows<T>(List<T> list, int rowsDesired) {
  if (rowsDesired <= 0) {
    throw ArgumentError('rowsDesired must be greater than 0');
  }

  if (list.isEmpty) return [];

  final int columns = (list.length / rowsDesired).ceil();

  List<List<T>> rows = List.generate(rowsDesired, (i) {
    int start = i * columns;
    int end = (start + columns > list.length) ? list.length : start + columns;
    return start < list.length ? list.sublist(start, end) : <T>[];
  });

  List<List<T>> transposed = [];
  for (int col = 0; col < columns; col++) {
    List<T> currentColumn = [];
    for (int row = 0; row < rows.length; row++) {
      if (col < rows[row].length) {
        currentColumn.add(rows[row][col]);
      }
    }
    if (currentColumn.isNotEmpty) {
      transposed.add(currentColumn);
    }
  }

  return transposed;
}

/// Formats a duration in seconds into a "MM : SS" string format.
///
/// Takes a number of seconds as input and converts it into a formatted string
/// where minutes and seconds are separated by " : " and both are padded with
/// leading zeros to ensure two digits.
///
/// ### Parameters:
/// - `seconds`: The total number of seconds to format
///
/// ### Returns:
/// A string in the format "MM : SS" where:
/// - MM represents minutes (padded to 2 digits)
/// - SS represents seconds (padded to 2 digits)
///
/// ### Example Usage:
/// ```dart
/// formatTime(600); // Returns "10 : 00"
/// formatTime(65);  // Returns "01 : 05"
/// formatTime(5);   // Returns "00 : 05"
/// ```
String formatTime(int seconds) {
  final duration = Duration(seconds: seconds);
  final minutes = duration.inMinutes;
  final remainingSeconds = duration.inSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')} : ${remainingSeconds.toString().padLeft(2, '0')}';
}

// Convert XFile to ui.Image
Future<ui.Image> convertXFileToUiImage(XFile xFile) async {
  // Read bytes from the XFile
  final Uint8List bytes = await xFile.readAsBytes();

  // Use a Completer to handle async decoding
  final Completer<ui.Image> completer = Completer();

  // Decode the image bytes
  ui.decodeImageFromList(bytes, (ui.Image image) {
    completer.complete(image);
  });

  return completer.future;
}

Future<ui.Image> convertBase64ToUiImage(String base64) async {
  final Uint8List bytes = base64Decode(base64);
  final Completer<ui.Image> completer = Completer();
  ui.decodeImageFromList(bytes, (ui.Image image) {
    completer.complete(image);
  });
  return completer.future;
}

extension Converter on String {
  Color get toColor => Color(int.parse(replaceAll('#', '0xFF')));
}

/// Extracts width and height from a Uint8List image.
///
/// Returns a Future that resolves to a Size object containing width and height.
/// Throws an exception if the image decoding fails.
Future<ui.Size> getImageDimensions(Uint8List imageData) async {
  try {
    // Decode the image data
    final ui.Codec codec = await ui.instantiateImageCodec(imageData);
    final ui.FrameInfo frameInfo = await codec.getNextFrame();
    final ui.Image image = frameInfo.image;

    final ui.Size size = ui.Size(
      image.width.toDouble(),
      image.height.toDouble(),
    );

    image.dispose();

    return size;
  } catch (e) {
    throw Exception('Failed to decode image and extract dimensions: $e');
  }
}

/// Returns the cache directory path: Papyrus Photobox/cache/document
/// within the app's documents directory.
/// HTTP handler: request → validate → parse → return Either&lt;Failure, T&gt;
///
/// - [request]: Executes the HTTP call → returns [NetworkFailure] on error.
/// - [validate]: Validates the HTTP response; return Left(Failure) for invalid responses
///   (e.g., `res.statusCode == 404 ? Left(NotFoundFailure()) : null`).
/// - [parse]: Converts a valid response → return [ParsingFailure] on error.
///
/// Example:
/// ```dart
/// await handleHttp(
///   request: () => appHttp.get(uri),
///   validate: (res) => res.statusCode != 200
///     ? Left(HttpFailure(res.statusCode))
///     : null,
///   parse: (res) => User.fromJson(res.body),
/// );
/// ```
Future<Either<Failure, T>> handleHttp<T>({
  required FutureOr<http.Response> Function() request,
  required Either<Failure, T>? Function(http.Response) validate,
  required FutureOr<T> Function(http.Response) parse,
}) async {
  late final http.Response response;

  try {
    try {
      response = await request();
    } catch (e) {
      return Left(NetworkFailure('$e'));
    }
    try {
      final error = validate(response);
      if (error != null) {
        return Future.value(error);
      }
    } catch (e) {
      debugPrint(
          'HTTP response validation failed (${response.request?.url}): $e');
      return Left(AppFailure('HTTP response validation failed. See logs.'));
    }

    try {
      final parsedData = await parse(response);
      return Right(parsedData);
    } catch (e) {
      return Left(ParsingFailure('$e'));
    }
  } catch (e) {
    debugPrint(
        'Error occured when handling HTTP request (${response.request?.url}): $e');
    return Left(
      AppFailure('Unhandled exception when handling HTTP request. See logs.'),
    );
  }
}

Future<String?> getLanIpAddress() async {
  if (kIsWeb) return null;
  try {
    final info = NetworkInfo();
    final ip = await info.getWifiIP();
    return ip;
  } catch (e) {
    debugPrint('Error getting LAN IP address: $e');
    return null;
  }
}

double getDiscountInNominal(PromotionModel? promotion, int price) {
  if (promotion == null) return 0;

  if (promotion.discountType.toUpperCase() == 'NOMINAL') {
    return promotion.discountValue;
  }

  final discountNominal = (price * (promotion.discountValue / 100));

  if (promotion.maxDiscount == null) return discountNominal;

  return math.min(discountNominal, promotion.maxDiscount!);
}
