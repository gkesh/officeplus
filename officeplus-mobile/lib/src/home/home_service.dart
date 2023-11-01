import '../models/device.dart';
import '../models/invoice.dart';
import '../models/location.dart';
import '../models/subscription.dart';

class HomeService {
  List<Invoice> invoices() {
    return [];
  }

  List<Subscription> subscriptions() {
    return [
      Subscription(
        id: 1,
        createdAt: DateTime(2023, 10, 14, 9, 50, 41),
        expiryDate: DateTime(2023, 11, 10, 8, 52, 48),
        location: Location(
            id: 1,
            title: "DESK Main Loc A21",
            address: "Roan St. 12, Alonso Road, RT",
            description: "",
            image: "https://assets.wfcdn.com/im/65594355/compr-r85/1345/134556540/hubbert-55-unfinished-desk.jpg",
            latitude: -1.42112,
            longitude: 0.21311,
            type: LocationType.desk,
            devices: [
              Device(
                  id: 1,
                  code: "Ax01921",
                  type: DeviceType.light,
                  status: true
              ),
            ]
        ),
      ),
      Subscription(
        id: 2,
        createdAt: DateTime(2023, 10, 12, 9, 50, 41),
        expiryDate: DateTime(2023, 12, 11, 8, 52, 48),
        location: Location(
            id: 1,
            title: "Room Main Loc A21",
            address: "Sloan St. 11, Minor Road, CN",
            description: "",
            image: "https://assets.wfcdn.com/im/65594355/compr-r85/1345/134556540/hubbert-55-unfinished-desk.jpg",
            latitude: -1.42112,
            longitude: 0.21311,
            type: LocationType.room,
            devices: [
              Device(
                  id: 5,
                  code: "Zx01881",
                  type: DeviceType.lock,
                  status: true
              ),
              Device(
                  id: 2,
                  code: "Bx01138",
                  type: DeviceType.light,
                  status: false
              ),
            ]
        ),
      ),
    ];
  }
}