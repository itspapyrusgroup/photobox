import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/model/branch_model.dart';
import 'package:papyrusphotobox/features/choose_branch/repositories/unused_branch_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'unused_branch_viewmodel.g.dart';

@riverpod
Future<List<BranchModel>> unusedGetBranches(Ref ref) async {
  final res =
      await ref.watch(unusedBranchRepositoryProvider).unusedGetBranches();

  return switch (res) {
    Left(value: final l) => throw l,
    Right(value: final r) => r,
  };
}
