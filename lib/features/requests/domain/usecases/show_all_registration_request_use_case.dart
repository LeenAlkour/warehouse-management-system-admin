import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/customer_registration_request_entity.dart';
import '../repositories/repository.dart';

class ShowAllRegistrationRequestUseCase {
  final RegistrationRequestRepository repository;
  ShowAllRegistrationRequestUseCase(this.repository);
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>> call() async {
    return await repository.getAllRequestReg();
  }
}