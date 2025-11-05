import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/customer_registration_request_entity.dart';
import '../repositories/repository.dart';

class UpdateRequestInstallmentsStatusUseCase {
  final RegistrationRequestRepository repository;
  UpdateRequestInstallmentsStatusUseCase(this.repository);
  Future<Either<Failure, Unit>> call(String status,int id) async {
    return await repository.addStatusInstallments(status,id);
  }
}