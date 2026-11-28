import 'package:dart_mappable/dart_mappable.dart';

part 'environment_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class EnvironmentModel with EnvironmentModelMappable {
  const EnvironmentModel({
    this.deviceIp = '',
    this.bffApiUrl = '',
    this.bffApiKey = '',
    this.cameraApiUrl = '',
    this.cameraApiKey = '',
    this.photosPath = '',
    this.cloudPhotos = false,
  });

  final String deviceIp;
  final String bffApiUrl;
  final String bffApiKey;
  final String cameraApiUrl;
  final String cameraApiKey;
  final String photosPath;

  /// Mode full cloud: foto diunggah ke BFF (S3) dan dibaca lewat BFF, bukan lewat server kamera lokal.
  final bool cloudPhotos;
}
