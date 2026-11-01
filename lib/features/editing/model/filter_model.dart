import 'package:dart_mappable/dart_mappable.dart';

part 'filter_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class FilterModel with FilterModelMappable {
  const FilterModel({
    required this.filterId,
    required this.name,
    required this.fileUrl,
    this.filterPreview,
    required this.categoryId,
  });

  final int filterId;
  final String name;
  final String fileUrl;
  final String? filterPreview;
  final int categoryId;
}
