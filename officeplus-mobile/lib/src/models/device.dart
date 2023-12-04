import 'package:dart_casing/dart_casing.dart';

enum DeviceType {
  light,
  lock
}

extension DeviceTypeString on DeviceType {
  String get str {
    switch (this) {
      case DeviceType.lock:
        return "LOCK";
      case DeviceType.light:
        return "LIGHT";
    }
  }
}

class Device {
  int? id;
  DeviceType? type;
  String? code;
  bool? status;
  bool? active;

  Device({
    this.id,
    this.type,
    this.code,
    this.status,
    this.active
  });
  
  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      id: json['id'] as int,
      type: DeviceType.values.byName(Casing.camelCase(json['type'])),
      code: json['code'],
      status: json['status'],
      active: json['active']
    );
  }
}