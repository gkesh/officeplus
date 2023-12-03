import '../models/location.dart';
import './subscription_service.dart';

class SubscriptionController {
  SubscriptionController(this._subscriptionService);

  final SubscriptionService _subscriptionService;

  Future<void> toggleDevice(id) => _subscriptionService.toggleDevice(id);
  Future<Location> fetchLocation(id) => _subscriptionService.fetchLocation(id);
  Future<bool> updateMaintenance(id, status) => _subscriptionService.updateMaintenance(id, status);
  Future<void> saveMaintenanceLocation(location) => _subscriptionService.saveMaintenanceLocation(location);
  Future<int?> fetchMaintenanceLocation() => _subscriptionService.fetchMaintenanceLocation();
  Future<void> clearMaintenanceLocation() => _subscriptionService.clearMaintenanceLocation();
}
