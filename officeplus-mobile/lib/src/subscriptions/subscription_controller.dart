import '../models/location.dart';
import './subscription_service.dart';

class SubscriptionController {
  SubscriptionController(this._subscriptionService);

  final SubscriptionService _subscriptionService;

  Future<Location> fetchLocation(id) => _subscriptionService.fetchLocation(id);
  Future<void> toggleDevice(id) => _subscriptionService.toggleDevice(id);
}