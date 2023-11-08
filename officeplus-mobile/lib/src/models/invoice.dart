import '../models/subscription.dart';
import '../utilities.dart';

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
  
  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] as int,
      subscription: json['subscription'] != null ? Subscription.fromJson(json['subscription']): null,
      total: Utilities.parseDouble(json['total']),
      createdAt: DateTime.parse(json['created_at'])
    );
  }
}