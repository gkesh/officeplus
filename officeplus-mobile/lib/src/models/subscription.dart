import 'package:dart_casing/dart_casing.dart';
import 'package:officeplus/src/models/user.dart';

import '../models/location.dart';

enum DurationUnit { hour, day }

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
  User? user;
  int? duration;
  DurationUnit? unit;
  bool? active;
  DateTime? expiryDate;
  DateTime? createdAt;

  Subscription({
    this.id,
    this.locationId,
    this.location,
    this.userId,
    this.duration,
    this.unit,
    this.expiryDate,
    this.createdAt,
    this.user,
    this.active = true
  });

  Map<String, dynamic> json() => {
    'location_id': locationId.toString(),
    'duration': duration.toString(),
    'duration_unit': unit!.str
  };

  factory Subscription.fromJson(Map<String, dynamic> json) {
    return Subscription(
      id: (json['id'] is String ? int.parse(json['id']) : json['id'] as int),
      locationId: (json['location_id'] is String ? int.parse(json['location_id']) : json['location_id'] as int),
      location: json['location'] != null
        ? Location.fromJson(json['location'])
        : null,
      userId: (json['user_id'] is String ? int.parse(json['user_id']) : json['user_id'] as int),
      duration: (json['duration'] is String ? int.parse(json['duration']) : json['duration'] as int),
      unit: DurationUnit.values.byName(
        Casing.camelCase(json['duration_unit'])
      ),
      expiryDate: DateTime.parse(json['expiry_date']),
      createdAt: DateTime.parse(json['created_at'])
    );
  }

  double get total {
    double rate = (unit == DurationUnit.hour ? location!.rateHourly: location!.rateDaily)!;
    return rate * duration!;
  }
}
