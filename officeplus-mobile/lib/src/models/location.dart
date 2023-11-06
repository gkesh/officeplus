import 'package:dart_casing/dart_casing.dart';
import 'package:officeplus/src/models/device.dart';

enum LocationType {
  desk,
  room,
  storage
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

class Location {
  int? id;
  String? title;
  String? address;
  String? description;
  double? longitude;
  double? latitude;
  LocationType? type;
  bool? active;
  String? image;
  List<Device>? devices;

  Location({
    this.id,
    this.title,
    this.address,
    this.description,
    this.longitude,
    this.latitude,
    this.type,
    this.devices,
    this.active = true,
    this.image = ''
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'] as int,
      title: json['title'],
      address: json['address'],
      description: json['description'],
      longitude: json['longitude'] as double,
      latitude: json['latitude'] as double,
      type: LocationType.values.byName(Casing.camelCase(json['type'])),
      devices: json['devices'] != null ? json['devices'].map<Device>((dynamic device) => Device.fromJson(device as Map<String, dynamic>)).toList(): [],
      active: json['active'],
      image: json['image']
    );
  }
}