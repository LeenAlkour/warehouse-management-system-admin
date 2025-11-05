import 'package:equatable/equatable.dart';

class CustomerRegistrationRequestEntity extends Equatable {
  final int id;
  final String name;
  final String email;
  final dynamic? emailVerifiedAt;
  final String phoneNumber;
  final String requestStatus;
  final String commercialCertificate;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CustomerRegistrationRequestEntity({
    required this.id,
    required this.name,
    required this.email,
     this.emailVerifiedAt,
    required this.phoneNumber,
    required this.requestStatus,
    required this.commercialCertificate,
    this.createdAt,
     this.updatedAt,
  });
  List<Object?> get props => [
    id,
    name,
    email,
    emailVerifiedAt,
    phoneNumber,
    requestStatus,
    commercialCertificate,
    createdAt,
    updatedAt,
  ];
}
