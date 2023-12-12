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
  String? password;
  String? accessToken;
  bool? active;

  User({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.type,
    this.profile,
    this.accessToken,
    this.password,
    this.active = true
  });

  Map<String, dynamic> json() => {
    'name': name,
    'email': email,
    'phone': phone,
    'type': type!.str,
    'profile': profile ?? '',
    'password': password
  };

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['user']['id'] as int,
      name: json['user']['name'],
      email: json['user']['email'],
      phone: json['user']['phone'],
      type: UserType.values.byName(Casing.camelCase(json['user']['type'])),
      profile: json['user']['profile'],
      accessToken: json['access_token']
    );
  }
}