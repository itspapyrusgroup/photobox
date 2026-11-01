import 'dart:typed_data';

import 'package:dart_mappable/dart_mappable.dart';

part 'photo_file_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotoFileModel with PhotoFileModelMappable {
  const PhotoFileModel({
    required this.filePath,
    required this.fileBytes,
  });

  final String filePath;
  final Uint8List fileBytes;
}
