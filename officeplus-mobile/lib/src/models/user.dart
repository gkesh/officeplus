enum UserType {
  member,
  staff,
  admin
}

extension UserTypeIndex on UserType {
  operator [](String key) => (type) {
    switch (type) {
      case "MEMBER":
        return UserType.member;
      case "STAFF":
        return UserType.staff;
      case "ADMIN":
        return UserType.admin;
    }
  }(key);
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
}