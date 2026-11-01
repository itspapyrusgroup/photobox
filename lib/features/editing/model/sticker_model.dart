import 'package:dart_mappable/dart_mappable.dart';

part 'sticker_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class StickerModel with StickerModelMappable {
  const StickerModel({
    required this.categoryId,
    required this.imageUrl,
    required this.name,
    required this.stickerId,
  });

  final int categoryId;
  final String imageUrl;
  final String name;
  final int stickerId;
}

// {
//   "category_id": 1,
//   "created_at": "2025-02-27T18:23:20.258395",
//   "created_by": "superadm",
//   "image_url": "stickers/7f59f4a0-5626-4136-8901-f102089fca97",
//   "name": "Hat",
//   "sticker_categories": {
//     "data": {
//       "created_at": "2025-02-27T09:03:40.478751",
//       "created_by": "superadm",
//       "description": "Emojies Categories Stickers",
//       "name": "Emojies",
//       "sticker_category_id": 1,
//       "updated_at": "2025-02-27T09:03:40.478751",
//       "updated_by": null
//     },
//     "id": 1
//   },
//   "sticker_id": 1,
//   "updated_at": "2025-02-27T18:23:20.258395",
//   "updated_by": null
// }
