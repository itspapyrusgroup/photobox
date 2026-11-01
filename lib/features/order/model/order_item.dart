import 'package:dart_mappable/dart_mappable.dart';

part 'order_item.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderItem with OrderItemMappable {
  const OrderItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.quantity,
  });

  final dynamic id;
  final String name;
  final int price;

  /// Enum: "TAX", "PACKAGE", "DISCOUNT", "ADD-ON".
  final String category;
  final int quantity;
}
