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
  
  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] as int,
      subscription: json['subscription'] != null ? Subscription.fromJson(json['subscription']): null,
      total: json['total'] is int ? (json['total'] as int).toDouble() : json['total'] as double,
      createdAt: DateTime.parse(json['created_at'])
    );
  }
}