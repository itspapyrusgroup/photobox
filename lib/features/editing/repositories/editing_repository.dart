import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/editing/model/background_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/model/photos_submit_request_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_model.dart';
import 'package:papyrusphotobox/features/editing/model/submitted_photo_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'editing_repository.g.dart';

const editingAssetPageSize = 20;

@riverpod
EditingRepository editingRepository(Ref ref) => EditingRepository(ref);

class EditingRepository {
  const EditingRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<SubmittedPhotoModel>>> submitPhotos(
    PhotosSubmitRequestModel photosSubmitRequest,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await http.post(
        Uri.parse('${env.bffApiUrl}/transaction/photos/submit'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: photosSubmitRequest.toJson(),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as List<dynamic>);
        final result =
            data.map((e) => SubmittedPhotoModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<AppFailure, List<FilterCategoryModel>>>
      getFilterCategories() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "filter_categories",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "filter_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "filters"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result =
          data.map((e) => FilterCategoryModelMapper.fromMap(e)).toList();

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<FilterModel>>> getFilters(
    int categoryId,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "filters",
          "skip": 0,
          "limit": 100,
          "filter": {
            "category_id": categoryId,
          },
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result = data.map((e) => FilterModelMapper.fromMap(e)).toList();

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<LayoutModel>>> getLayouts() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "layouts",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "layout_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "layout_background"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result = data.map((e) => LayoutModel.fromMap(e)).toList();

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<BackgroundCategoryModel>>>
      getBackgroundCategories(int layoutId) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "background_categories",
          "skip": 0,
          "limit": 100,
          "filter": {"layout_background.layout_id": layoutId},
          "sort": {},
          "distinct": true,
          "distinct_on": "background_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "layout_background"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result =
          data.map((e) => BackgroundCategoryModelMapper.fromMap(e)).toList();

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<LayoutBackgroundModel>>> getLayoutBackgrounds(
    int layoutId,
    int? backgroundCategoryId, {
    int skip = 0,
    int limit = editingAssetPageSize,
  }) async {
    final branchId = _ref.read(branchNotifierProvider)?.branchId;
    if (branchId == null ||
        branchId <= 0 ||
        layoutId <= 0 ||
        (backgroundCategoryId != null && backgroundCategoryId <= 0)) {
      return Left(
        AppFailure(
          'A valid branch and layout are required, with a positive background category when provided.',
        ),
      );
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);
    final queryParameters = <String, String>{
      'branch_id': '$branchId',
      'layout_id': '$layoutId',
      'skip': '$skip',
      'limit': '$limit',
    };
    if (backgroundCategoryId != null) {
      queryParameters['background_category_id'] = '$backgroundCategoryId';
    }

    return handleHttp(
      request: () async => await http.get(
        Uri.parse('${env.bffApiUrl}/configuration/layout/background').replace(
          queryParameters: queryParameters,
        ),
        headers: {'Content-Type': 'application/json', ...headers},
      ),
      validate: (res) {
        if (res.statusCode == 404) return const Right([]);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => LayoutBackgroundModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, List<StickerCategoryModel>>>
      getStickerCategories() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: jsonEncode({
          "table_name": "sticker_categories",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "sticker_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "stickers"}
          ]
        }),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => StickerCategoryModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, List<StickerModel>>> getStickers(
    int? categoryId, {
    int skip = 0,
    int limit = editingAssetPageSize,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await http.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: jsonEncode({
          "table_name": "stickers",
          "skip": skip,
          "limit": limit,
          "filter": {"category_id": categoryId}
        }),
      ),
      validate: (res) {
        if (res.statusCode == 404) return const Right([]);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result = data.map((e) => StickerModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }
}
