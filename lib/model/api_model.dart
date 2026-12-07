// To parse this JSON data, do
//
//     final login = loginFromJson(jsonString);

import 'dart:convert';

Login loginFromJson(String str) => Login.fromJson(json.decode(str));

String loginToJson(Login data) => json.encode(data.toJson());

class Login {
    User user;
    String token;
    int expiresInSeconds;

    Login({
        required this.user,
        required this.token,
        required this.expiresInSeconds,
    });

    factory Login.fromJson(Map<String, dynamic> json) => Login(
        user: User.fromJson(json["user"]),
        token: json["token"],
        expiresInSeconds: json["expiresInSeconds"],
    );

    Map<String, dynamic> toJson() => {
        "user": user.toJson(),
        "token": token,
        "expiresInSeconds": expiresInSeconds,
    };
}

class User {
    int id;
    String name;
    String email;
    DateTime createdAt;

    User({
        required this.id,
        required this.name,
        required this.email,
        required this.createdAt,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        createdAt: DateTime.parse(json["createdAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "createdAt": createdAt.toIso8601String(),
    };
}
