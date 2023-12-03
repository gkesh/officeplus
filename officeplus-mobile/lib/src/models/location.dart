import 'package:dart_casing/dart_casing.dart';
import 'package:officeplus/src/models/device.dart';
import 'package:officeplus/src/utilities.dart';

enum LocationType {
  desk,
  room,
  storage
}

enum LocationState {
  occupied,
  maintenance,
  available
}

extension LocationTypeString on LocationType {
  String get str {
    switch (this) {
      case LocationType.desk:
        return "DESK";
      case LocationType.storage:
        return "STORAGE";
      case LocationType.room:
        return "ROOM";
    }
  }
}

extension LocationStateString on LocationState {
  String get str {
    switch (this) {
      case LocationState.maintenance:
        return "MAINTENANCE";
      case LocationState.available:
        return "AVAILABLE";
      case LocationState.occupied:
        return "OCCUPIED";
    }
  }
}

class Location {
  int? id;
  String? title;
  String? address;
  String? description;
  double? longitude;
  double? latitude;
  LocationType? type;
  LocationState? state;
  bool? active;
  String? image;
  double? rateHourly;
  double? rateDaily;
  List<Device>? devices;

  Location({
    this.id,
    this.title,
    this.address,
    this.description,
    this.longitude,
    this.latitude,
    this.type,
    this.state,
    this.devices,
    this.rateHourly,
    this.rateDaily,
    this.active = true,
    this.image = ''
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as int,
      title: json['title'],
      address: json['address'],
      description: json['description'],
      longitude: Utilities.parseDouble(json['longitude']),
      latitude: Utilities.parseDouble(json['latitude']),
      type: LocationType.values.byName(Casing.camelCase(json['type'])),
      state: LocationState.values.byName(Casing.camelCase(json['state'])),
      devices: json['devices'] != null ? json['devices'].map<Device>((dynamic device) => Device.fromJson(device as Map<String, dynamic>)).toList(): [],
      rateHourly: Utilities.parseDouble(json['rate_hourly']),
      rateDaily: Utilities.parseDouble(json['rate_daily']),
      active: json['active'],
      image: json['image']
    );
  }
}