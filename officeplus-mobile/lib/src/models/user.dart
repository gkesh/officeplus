import 'package:dart_casing/dart_casing.dart';

enum UserType {
  member,
  staff,
  admin
}

extension UserTypeString on UserType {
  String get str {
    switch (this) {
      case UserType.member:
        return "MEMBER";
      case UserType.admin:
        return "ADMIN";
      case UserType.staff:
        return "STAFF";
    }
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? phone;
  UserType? type;
  String? profile;
  bool? active;

  User({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.type,
    this.profile,
    this.active = true
  });

  Map<String, dynamic> json() => {
    'name': name,
    'email': email,
    'phone': phone,
    'type': type?.index,
    'profile': profile
  };

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      type: UserType.values.byName(Casing.camelCase(json['type'])),
      profile: json['profile']
    );
  }
}