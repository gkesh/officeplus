import 'package:officeplus/src/models/location.dart';

enum DurationUnit {
  hour,
  day
}

extension DurationUnitIndex on DurationUnit {
  operator [](String key) => (type) {
    switch (type) {
      case "DAY":
        return DurationUnit.day;
      case "HOUR":
        return DurationUnit.hour;
    }
  }(key);
}

extension DurationUnitString on DurationUnit {
  String get str {
    switch (this) {
      case DurationUnit.day:
        return "DAY";
      case DurationUnit.hour:
        return "HOUR";
    }
  }
}

class Subscription {
  int? id;
  int? locationId;
  Location? location;
  int? userId;
  int? duration;
  DurationUnit? unit;
  bool? active;

  Map<String, dynamic> json() => {
    'user_id': userId,
    'location_id': locationId,
    'duration': duration,
    'duration_unit': unit?.index
  };
}