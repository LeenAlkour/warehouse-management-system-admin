import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/customer_registration_request_entity.dart';
import '../repositories/repository.dart';

class ShowSpecificRegistrationRequestUseCase {
  final RegistrationRequestRepository repository;
  ShowSpecificRegistrationRequestUseCase(this.repository);
  Future<Either<Failure, CustomerRegistrationRequestEntity>> call(int id) async {
    return await repository.getSpecificRequestReg(id);
  }
}