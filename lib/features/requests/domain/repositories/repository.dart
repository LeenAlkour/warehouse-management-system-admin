import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/customer_registration_request_entity.dart';

abstract class RegistrationRequestRepository {
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>>getAllRequestReg();
  Future<Either<Failure, CustomerRegistrationRequestEntity>>getSpecificRequestReg(int id);
  Future<Either<Failure, Unit>>updateRequestStatus(String status,int id);
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>> getAllRequestInstallments();
  Future<Either<Failure, Unit>>addStatusInstallments(String status,int id);

}