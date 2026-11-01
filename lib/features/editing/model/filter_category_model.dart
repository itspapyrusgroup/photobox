import 'package:dart_mappable/dart_mappable.dart';

part 'filter_category_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class FilterCategoryModel with FilterCategoryModelMappable {
  const FilterCategoryModel({
    required this.filterCategoryId,
    required this.name,
  });

  final int filterCategoryId;
  final String name;
}
