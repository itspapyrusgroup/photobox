import 'package:dart_mappable/dart_mappable.dart';

part 'customer_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class CustomerModel with CustomerModelMappable {
  const CustomerModel({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.instagram,
  });

  final String name;
  final String email;
  final String phoneNumber;
  final String instagram;
}
