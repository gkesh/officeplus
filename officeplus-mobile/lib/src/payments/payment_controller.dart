import '../models/subscription.dart';
import '../models/transaction.dart';
import './payment_service.dart';

class PaymentController {
  PaymentController(this._paymentService);

  final PaymentService _paymentService;

  Future<Transaction?> executeCashPayment(Subscription subscription) => _paymentService.executeCashPayment(subscription);
}