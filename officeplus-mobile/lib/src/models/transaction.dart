enum TransactionState {
  paid,
  pending,
  failed,
  refunded
}

enum TransactionMode {
  ipaymu,
  credit,
  debit,
  employeeCredit
}

extension TransactionStateIndex on TransactionState {
  operator [](String key) => (type) {
    switch (type) {
      case "PAID":
        return TransactionState.paid;
      case "PENDING":
        return TransactionState.pending;
      case "FAILED":
        return TransactionState.failed;
      case "REFUNDED":
        return TransactionState.refunded;
    }
  }(key);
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


extension TransactionModeIndex on TransactionMode {
  operator [](String key) => (type) {
    switch (type) {
      case "IPAYMU":
        return TransactionMode.ipaymu;
      case "CREDIT":
        return TransactionMode.credit;
      case "DEBIT":
        return TransactionMode.debit;
      case "EMPLOYEE_CREDIT":
        return TransactionMode.employeeCredit;
    }
  }(key);
}

extension TransactionModeString on TransactionMode {
  String get str {
    switch (this) {
      case TransactionMode.ipaymu:
        return "IPAYMU";
      case TransactionMode.credit:
        return "CREDIT";
      case TransactionMode.debit:
        return "DEBIT";
      case TransactionMode.employeeCredit:
        return "EMPLOYEE_CREDIT";
    }
  }
}

class Transactions {
  int? id;
  int? subscriptionId;
  TransactionState? state;
  String? code;
  TransactionMode? mode;
  double? amount;

  Map<String, dynamic> json() => {
    'subscription_id': subscriptionId,
    'state': state?.index,
    'transaction_code': code,
    'mode': mode?.index,
    'amount': amount
  };
}