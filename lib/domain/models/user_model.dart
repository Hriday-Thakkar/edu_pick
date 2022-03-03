import 'dart:convert';

UserModel userFromJson(String str) => UserModel.fromJson(json.decode(str));

String userToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  UserModel({
    this.id,
    this.name,
    this.email,
    this.password,
    this.phone,
    this.role,
    this.balance,
    this.createdAt,
  });

  String? id;
  String? name;
  String? email;
  String? password;
  String? phone;
  String? role;
  dynamic balance;
  dynamic createdAt;

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        role: json["role"] ?? 'student',
        balance: json["balance"] ?? 0,
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "phone": phone,
        "role": role,
        'balance': balance,
        "createdAt": createdAt,
      };
}
