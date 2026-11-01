import 'package:dart_mappable/dart_mappable.dart';

part 'layout_background_model.mapper.dart';

@MappableEnum()
enum BackgroundPosition { front, back }

@MappableClass(caseStyle: CaseStyle.snakeCase)
class LayoutBackgroundModel with LayoutBackgroundModelMappable {
  const LayoutBackgroundModel({
    required this.backgroundCategoryId,
    required this.backgroundId,
    required this.backgroundName,
    required this.backgroundPosition,
    required this.categoryName,
    required this.imageUrl,
    required this.layoutBackgroundId,
  });

  final int backgroundCategoryId;
  final int backgroundId;
  final String backgroundName;
  final BackgroundPosition backgroundPosition;
  final String categoryName;
  final String imageUrl;
  final String layoutBackgroundId;
}
