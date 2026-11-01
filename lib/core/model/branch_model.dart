import 'package:dart_mappable/dart_mappable.dart';

part 'branch_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class BranchModel with BranchModelMappable {
  const BranchModel({
    required this.branchCode,
    required this.branchId,
    required this.branchName,
    this.image,
    required this.notificationMethods,
  });

  final int branchCode;
  final int branchId;
  final String branchName;
  final String? image;
  final String notificationMethods;
}
