import 'package:officeplus/src/models/subscription.dart';

class Invoice {
  int? id;
  Subscription? subscription;
  bool? paid;
  double? total;
  DateTime? createdAt;

  Invoice({
    this.id,
    this.subscription,
    this.total,
    this.createdAt,
    this.paid = false
  });
}