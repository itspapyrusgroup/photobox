import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/order_editing_addons/model/package_addon_model.dart';

part 'order_item.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class OrderItem with OrderItemMappable {
  const OrderItem({
    required this.id,
    required this.addon,
    required this.quantity,
  });

  final String id;
  final PackageAddonModel addon;
  final int quantity;

  String get category => "ADD-ON";
}
