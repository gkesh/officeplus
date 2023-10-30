enum LocationType {
  desk,
  room,
  storage
}

extension LocationTypeIndex on LocationType {
  operator [](String key) => (type) {
    switch (type) {
      case "DESK":
        return LocationType.desk;
      case "ROOM":
        return LocationType.room;
      case "STORAGE":
        return LocationType.storage;
    }
  }(key);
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
}