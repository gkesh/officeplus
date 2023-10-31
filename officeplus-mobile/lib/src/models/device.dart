enum DeviceType {
  light,
  lock
}

extension DeviceTypeIndex on DeviceType {
  operator [](String key) => (type) {
    switch (type) {
      case "LIGHT":
        return DeviceType.light;
      case "LOCK":
        return DeviceType.lock;
    }
  }(key);
}

extension DeviceTypeString on DeviceType {
  String get str {
    switch (this) {
      case DeviceType.lock:
        return "DESK";
      case DeviceType.light:
        return "STORAGE";
    }
  }
}

class Device {
  int? id;
  DeviceType? type;
  String? code;
  bool? status;

  Device({
    this.id,
    this.type,
    this.code,
    this.status
  });
}