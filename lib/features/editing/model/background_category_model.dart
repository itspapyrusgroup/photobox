import 'package:dart_mappable/dart_mappable.dart';

part 'background_category_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class BackgroundCategoryModel with BackgroundCategoryModelMappable {
  const BackgroundCategoryModel({
    required this.backgroundCategoryId,
    required this.name,
  });

  final int backgroundCategoryId;
  final String name;
}
