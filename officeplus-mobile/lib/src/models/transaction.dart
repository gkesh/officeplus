import 'package:dart_casing/dart_casing.dart';
import 'package:officeplus/src/models/subscription.dart';

enum TransactionState {
  paid,
  pending,
  failed,
  refunded
}

enum TransactionMode {
  midtrans,
  credit,
  debit,
  cash
}

extension TransactionStateString on TransactionState {
  String get str {
    switch (this) {
      case TransactionState.paid:
        return "PAID";
      case TransactionState.pending:
        return "PENDING";
      case TransactionState.failed:
        return "FAILED";
      case TransactionState.refunded:
        return "REFUNDED";
    }
  }
}

extension TransactionModeString on TransactionMode {
  String get str {
    switch (this) {
      case TransactionMode.midtrans:
        return "MIDTRANS";
      case TransactionMode.credit:
        return "CREDIT";
      case TransactionMode.debit:
        return "DEBIT";
      case TransactionMode.cash:
        return "CASH";
    }
  }
}

class Transaction {
  int? id;
  Subscription? subscription;
  TransactionState? state;
  String? code;
  TransactionMode? mode;
  double? amount;

  Transaction({
    this.id,
    this.subscription,
    this.state,
    this.code,
    this.mode,
    this.amount
  });

  Map<String, dynamic> json() => {
    'subscription_id': subscription!.id.toString(),
    'state': state!.str,
    'code': code,
    'mode': mode!.str,
    'amount': amount.toString()
  };

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as int,
      subscription: json['subscription'] != null ? Subscription.fromJson(json['subscription']): null,
      state: TransactionState.values.byName(Casing.camelCase(json['state'])),
      code: json['transaction_code'],
      mode: TransactionMode.values.byName(Casing.camelCase(json['mode'])),
      amount: double.parse(json['amount'])
    );
  }
}