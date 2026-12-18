import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';

class HomeTheme {
  const HomeTheme({
    required this.activeTheme,
    required this.primary,
    required this.surface,
    required this.text,
    required this.background,
    required this.backgroundGradientColor,
    required this.backgroundGradientRange,
    required this.apiBackground,
    required this.headlineSelfie,
    required this.headlineEdit,
    required this.headlinePublish,
    required this.button,
    required this.buttonText,
    required this.logoUrl,
    required this.images,
    required this.pageColors,
    required this.pageImages,
  });

  static const defaults = HomeTheme(
    activeTheme: 'papyrus-blue',
    primary: Color(0xFF46A0DF),
    surface: Color(0xFFF5F7FA),
    text: Color(0xFF252525),
    background: Color(0xFFFCE5E1),
    backgroundGradientColor: Color(0xFFDCEBF4),
    backgroundGradientRange: 0.65,
    apiBackground: null,
    headlineSelfie: Color(0xFFF48395),
    headlineEdit: Color(0xFFBA94DD),
    headlinePublish: Color(0xFF46A0DF),
    button: Color(0xFFF48395),
    buttonText: Colors.white,
    logoUrl: '',
    images: const [],
    pageColors: const {},
    pageImages: const {},
  );

  final String activeTheme;
  final Color primary;
  final Color surface;
  final Color text;
  final Color background;
  final Color backgroundGradientColor;
  final double backgroundGradientRange;
  final Color? apiBackground;
  final Color headlineSelfie;
  final Color headlineEdit;
  final Color headlinePublish;
  final Color button;
  final Color buttonText;
  final String logoUrl;
  final List<HomeImage> images;
  final Map<String, dynamic> pageColors;
  final Map<String, List<HomeImage>> pageImages;

  List<HomeImage> imagesForPage(String page) => pageImages[page] ?? images;

  ThemePageStyle forPage(String page) {
    final colors = Map<String, dynamic>.from(pageColors[page] as Map? ?? {});
    final pageBackground = _color(colors, 'background', background);
    return ThemePageStyle(
      background: pageBackground,
      backgroundGradientColor: _color(
        colors,
        'backgroundGradientColor',
        backgroundGradientColor,
      ),
      backgroundGradientRange: (colors['backgroundGradientRange'] as num?)
              ?.toDouble()
              .clamp(0.01, 1)
              .toDouble() ??
          backgroundGradientRange,
      headlineSelfie: _color(colors, 'headlineSelfie', headlineSelfie),
      headlineEdit: _color(colors, 'headlineEdit', headlineEdit),
      headlinePublish: _color(colors, 'headlinePublish', headlinePublish),
      button: _color(colors, 'button', button),
      buttonText: _color(colors, 'buttonText', buttonText),
      primary: _color(colors, 'primary', primary),
      surface: _color(colors, 'surface', surface),
      text: _color(colors, 'text', text),
    );
  }

  static Color _color(Map<String, dynamic> values, String key, Color fallback) {
    final value = values[key];
    if (value is! String || !RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(value)) {
      return fallback;
    }
    return Color(0xFF000000 | int.parse(value.substring(1), radix: 16));
  }

  static Color? _optionalColor(Map<String, dynamic> values, String key) {
    final value = values[key];
    if (value is! String || !RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(value)) {
      return null;
    }
    return Color(0xFF000000 | int.parse(value.substring(1), radix: 16));
  }

  factory HomeTheme.fromMap(Map<String, dynamic> data, String apiBaseUrl) {
    final colors = Map<String, dynamic>.from(data['colors'] as Map? ?? {});
    final logo = _resolveAsset(apiBaseUrl, colors['logo'] as String? ?? '');
    final images = _parseImages(
      data['images'] as List? ?? data['stickers'] as List? ?? const [],
      apiBaseUrl,
    );
    final pageConfig = Map<String, dynamic>.from(colors['pages'] as Map? ?? {});
    final pageImages = <String, List<HomeImage>>{};
    for (final entry in pageConfig.entries) {
      if (entry.value is Map && (entry.value as Map).containsKey('images')) {
        pageImages[entry.key] = _parseImages(
          (entry.value as Map)['images'],
          apiBaseUrl,
        );
      }
    }
    return HomeTheme(
      activeTheme: data['activeTheme'] as String? ?? defaults.activeTheme,
      primary: _color(colors, 'primary', defaults.primary),
      surface: _color(colors, 'surface', defaults.surface),
      text: _color(colors, 'text', defaults.text),
      background: _color(colors, 'background', defaults.background),
      backgroundGradientColor: _color(
        colors,
        'backgroundGradientColor',
        _color(colors, 'background', defaults.background),
      ),
      backgroundGradientRange: (colors['backgroundGradientRange'] as num?)
              ?.toDouble()
              .clamp(0.01, 1)
              .toDouble() ??
          defaults.backgroundGradientRange,
      apiBackground: _optionalColor(colors, 'background'),
      headlineSelfie: _color(colors, 'headlineSelfie', defaults.headlineSelfie),
      headlineEdit: _color(colors, 'headlineEdit', defaults.headlineEdit),
      headlinePublish:
          _color(colors, 'headlinePublish', defaults.headlinePublish),
      button: _color(colors, 'button', defaults.button),
      buttonText: _color(colors, 'buttonText', defaults.buttonText),
      logoUrl: logo,
      images: images,
      pageColors: pageConfig,
      pageImages: pageImages,
    );
  }

  static List<HomeImage> _parseImages(dynamic raw, String apiBaseUrl) =>
      (raw as List? ?? const [])
          .whereType<Map>()
          .toList(growable: false)
          .asMap()
          .entries
          .map(
            (entry) => HomeImage.fromMap(
              entry.value.cast<String, dynamic>(),
              apiBaseUrl,
              fallbackZIndex: entry.key,
            ),
          )
          .toList(growable: false);

  static String _resolveAsset(String apiBaseUrl, String path) {
    if (path.isEmpty) return '';
    final documentUri = Uri.tryParse(path);
    if (documentUri != null && documentUri.path.endsWith('/document')) {
      final objectPath = documentUri.queryParameters['objectPath'] ??
          documentUri.queryParameters['objectName'] ??
          '';
      final normalizedObjectPath = objectPath.replaceFirst(RegExp(r'^/+'), '');
      if (RegExp(r'^(?:static/files/)?theme-logos/')
          .hasMatch(normalizedObjectPath)) {
        final query = Map<String, String>.from(documentUri.queryParameters)
          ..remove('branchId')
          ..['branch_id'] = '0';
        return Uri.parse(apiBaseUrl)
            .resolveUri(documentUri.replace(queryParameters: query))
            .toString();
      }
    }
    if (path.startsWith('/static/files/')) {
      return Uri.parse(apiBaseUrl)
          .resolve(
              '/document?objectPath=${Uri.encodeComponent(path.substring(1))}')
          .toString();
    }
    return Uri.parse(apiBaseUrl).resolve(path).toString();
  }
}

class ThemePageStyle {
  const ThemePageStyle({
    required this.background,
    required this.backgroundGradientColor,
    required this.backgroundGradientRange,
    required this.headlineSelfie,
    required this.headlineEdit,
    required this.headlinePublish,
    required this.button,
    required this.buttonText,
    required this.primary,
    required this.surface,
    required this.text,
  });

  final Color background;
  final Color backgroundGradientColor;
  final double backgroundGradientRange;
  final Color headlineSelfie;
  final Color headlineEdit;
  final Color headlinePublish;
  final Color button;
  final Color buttonText;
  final Color primary;
  final Color surface;
  final Color text;
}

class HomeImage {
  const HomeImage({
    required this.url,
    required this.x,
    required this.y,
    required this.scale,
    required this.width,
    required this.height,
    required this.rotation,
    required this.zIndex,
  });

  final String url;
  final double x;
  final double y;
  final double scale;
  final double? width;
  final double? height;
  final double rotation;
  final int zIndex;

  factory HomeImage.fromMap(
    Map<String, dynamic> data,
    String apiBaseUrl, {
    required int fallbackZIndex,
  }) {
    final path = data['url'] as String? ?? '';
    return HomeImage(
      url: HomeTheme._resolveAsset(apiBaseUrl, path),
      x: (data['x'] as num?)?.toDouble().clamp(0, 1).toDouble() ?? .5,
      y: (data['y'] as num?)?.toDouble().clamp(0, 1).toDouble() ?? .5,
      scale:
          (data['scale'] as num?)?.toDouble().clamp(.05, 3).toDouble() ?? .25,
      width: (data['width'] as num?)?.toDouble().clamp(.01, 1).toDouble(),
      height: (data['height'] as num?)?.toDouble().clamp(.01, 1).toDouble(),
      rotation: (data['rotation'] as num?)?.toDouble() ?? 0,
      zIndex: (data['zIndex'] as num?)?.toInt() ?? fallbackZIndex,
    );
  }
}

final homeThemeProvider = StreamProvider.autoDispose.family<HomeTheme, int>(
  (ref, branchId) async* {
    final environment = ref.watch(configurationsNotifierProvider).environment;
    final baseUrl = environment.bffApiUrl.replaceFirst(RegExp(r'/+$'), '');
    if (baseUrl.isEmpty) {
      yield HomeTheme.defaults;
      return;
    }

    // Recreate this provider when the BFF key or device headers change.
    final headers = await ref.watch(requiredHttpHeadersProvider.future);

    var theme = HomeTheme.defaults;
    while (true) {
      try {
        final requestUri = Uri.parse(
          '$baseUrl/configuration/theme/active',
        ).replace(queryParameters: {'branch_id': '$branchId'});
        final response = await http.get(
          requestUri,
          headers: {
            ...headers,
            'Accept': 'application/json',
          },
        ).timeout(const Duration(seconds: 10));
        if (response.statusCode >= 200 && response.statusCode < 300) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;
          print('[home-theme] GET ${response.request?.url} returned '
              'HTTP ${response.statusCode} for branch=$branchId: '
              '${response.body}');
          theme = HomeTheme.fromMap(data, baseUrl);
          if (kDebugMode) {
            debugPrint(
              '[home-theme] branch=$branchId active=${theme.activeTheme} '
              'background=${theme.background} primary=${theme.primary} '
              'headlineSelfie=${theme.headlineSelfie} '
              'headlineEdit=${theme.headlineEdit} '
              'headlinePublish=${theme.headlinePublish} '
              'images=${theme.images.length}',
            );
          }
        } else if (kDebugMode) {
          debugPrint(
            '[home-theme] GET ${response.request?.url} returned '
            'HTTP ${response.statusCode} for branch=$branchId: '
            '${response.body}; retaining ${theme.activeTheme}',
          );
        }
      } catch (error) {
        // Keep the last successful theme while the BFF is temporarily unavailable.
        if (kDebugMode) {
          debugPrint(
              '[home-theme] request failed for branch=$branchId: $error');
        }
      }

      yield theme;
      await Future<void>.delayed(const Duration(seconds: 30));
    }
  },
);
