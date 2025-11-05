import '../../../../../imports.dart';


class UserModel {
  final int id;
  final String name;
  final String email;
  final String? emailVerifiedAt;
  final String userType;
  final int isActive;
  final String? token;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.userType,
    required this.isActive,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, {String? token}) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      emailVerifiedAt: json['email_verified_at'],
      userType: json['user_type'],
      isActive: json['is_active'],
      token: token,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'email_verified_at': emailVerifiedAt,
      'user_type': userType,
      'is_active': isActive,
      'token': token,
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      id: id.toString(),
      name: name,
      email: email,
      token: token,
    );
  }
}