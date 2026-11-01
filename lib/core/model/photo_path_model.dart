import 'package:dart_mappable/dart_mappable.dart';

part 'photo_path_model.mapper.dart';

@MappableClass()
class PhotoPathModel with PhotoPathModelMappable {
  const PhotoPathModel({required this.filePath});

  final String filePath;
}
