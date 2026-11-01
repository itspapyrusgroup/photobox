import 'package:dart_mappable/dart_mappable.dart';

part 'sticker_category_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class StickerCategoryModel with StickerCategoryModelMappable {
  const StickerCategoryModel({
    required this.stickerCategoryId,
    required this.name,
    required this.description,
  });

  final int stickerCategoryId;
  final String name;
  final String description;
}
