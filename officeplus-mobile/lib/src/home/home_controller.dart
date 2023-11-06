import './home_service.dart';
import '../models/invoice.dart';
import '../models/subscription.dart';

class HomeController {
  HomeController(this._homeService);

  final HomeService _homeService;

  Future<List<Subscription>> subscriptions() => _homeService.subscriptions();
  Future<List<Invoice>> invoices() => _homeService.invoices();
}