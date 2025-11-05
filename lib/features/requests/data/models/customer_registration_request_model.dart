import '../../domain/entities/customer_registration_request_entity.dart';

class CustomerRegistrationRequestModel extends CustomerRegistrationRequestEntity {
  const CustomerRegistrationRequestModel({
    required super.id,
    required super.name,
    required super.email,
    super.emailVerifiedAt,
    required super.phoneNumber,
    required super.requestStatus,
    required super.commercialCertificate,
    super.createdAt,
    super.updatedAt,
  });

  factory CustomerRegistrationRequestModel.fromJson(Map<String, dynamic> json) => CustomerRegistrationRequestModel(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    phoneNumber: json["phone_number"],
    requestStatus: json["request_status"],
    commercialCertificate: json["commercial_certificate"],
    createdAt: json["created_at"] != null ? DateTime.parse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "email_verified_at": emailVerifiedAt,
    "phone_number": phoneNumber,
    "request_status": requestStatus,
    "commercial_certificate": commercialCertificate,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}