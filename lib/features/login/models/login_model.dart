// lib/features/login/models/login_model.dart
import 'package:equatable/equatable.dart';

class LoginModel {
  final String email;
  final String password;
  final String? token;
  final String? name;

  LoginModel({
    required this.email,
    required this.password,
    this.token,
    this.name,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      token: json['token'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

// User Model for response
class UserModel extends Equatable{
  final String id;
  final String name;
  final String email;

  UserModel({required this.id, required this.name, required this.email});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }

  @override
  List<Object?> get props => [
    id,
    email,
    name,
  ];
}
