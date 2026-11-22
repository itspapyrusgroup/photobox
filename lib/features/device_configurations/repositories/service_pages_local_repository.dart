import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/model/service_page_model.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';

final servicePagesLocalRepositoryProvider =
    Provider<ServicePagesLocalRepository>(ServicePagesLocalRepository.new);

class ServicePagesLocalRepository {
  const ServicePagesLocalRepository(this._ref);

  final Ref _ref;

  static const _storageKey = 'servicePages';

  List<ServicePageModel>? read() {
    final json = _ref.read(sharedPrefsNotifierProvider)?.getString(_storageKey);
    if (json == null) return null;

    try {
      final rows = jsonDecode(json) as List<dynamic>;
      return rows
          .map((row) => ServicePageModelMapper.fromMap(
                Map<String, dynamic>.from(row as Map),
              ))
          .toList(growable: false);
    } on Object {
      // A corrupt or outdated cache should not prevent a fresh server request.
      return null;
    }
  }

  Future<void> write(List<ServicePageModel> servicePages) async {
    final rows = servicePages.map((page) => page.toMap()).toList();
    await _ref
        .read(sharedPrefsNotifierProvider)
        ?.setString(_storageKey, jsonEncode(rows));
  }
}
