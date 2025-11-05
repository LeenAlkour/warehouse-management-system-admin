class ReportCustomer {
  final int id;
  final int userId;
  final String commercialCertificate;
  final int points;
  final String phoneNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User user;

  ReportCustomer({
    required this.id,
    required this.userId,
    required this.commercialCertificate,
    required this.points,
    required this.phoneNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory ReportCustomer.fromJson(Map<String, dynamic> json) {
    return ReportCustomer(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      commercialCertificate: json['commercial_certificate'] ?? '',
      points: json['points'] ?? 0,
      phoneNumber: json['phone_number'] ?? '',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toString()),
      user: User.fromJson(json['user'] ?? {}),
    );
  }
}

class User {
  final int id;
  final String name;
  final String email;
  final DateTime? emailVerifiedAt;
  final String userType;
  final String? deviceToken;
  final int isActive;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.userType,
    this.deviceToken,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.parse(json['email_verified_at'])
          : null,
      userType: json['user_type'] ?? '',
      deviceToken: json['device_token'],
      isActive: json['is_active'] ?? 0,
    );
  }
}