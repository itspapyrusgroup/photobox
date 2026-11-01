import 'package:dart_mappable/dart_mappable.dart';

part 'editing_page_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class EditingPageModel with EditingPageModelMappable {
  const EditingPageModel({
    required this.pageName,
    required this.path,
    required this.enabled,
  });

  final String pageName;
  final String path;
  final bool enabled;
}
