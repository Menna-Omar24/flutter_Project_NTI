import 'package:ecommerce_app/core/network/api_keys.dart';
import 'order_type_model.dart';

class OrderModel {
  List<OrderTypeModel> active;
  List<OrderTypeModel> canceled;
  List<OrderTypeModel> completed;

  OrderModel(
      {required this.active, required this.canceled, required this.completed});

  factory OrderModel.fromJson(Map<String, dynamic> json) {

    List<OrderTypeModel> actives = [];

    for (var element in json[ApiKeys.active]) {
      actives.add(OrderTypeModel.fromJson(element));
    }
    List<OrderTypeModel> canceled = [];

    for (var element in json[ApiKeys.canceled]) {
      canceled.add(OrderTypeModel.fromJson(element));
    }
    List<OrderTypeModel> complete = [];

    for (var element in json[ApiKeys.completed]) {
      complete.add(OrderTypeModel.fromJson(element));
    }

    return OrderModel(
      active: actives,
      canceled: canceled,
      completed: complete,
    );
  }
}
