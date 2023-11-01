import 'package:officeplus/src/home/home_service.dart';

import '../models/invoice.dart';
import '../models/subscription.dart';

class HomeController {
  HomeController(this._homeService);

  final HomeService _homeService;

  List<Subscription> subscriptions() => _homeService.subscriptions();
  List<Invoice> invoices() => _homeService.invoices();
}