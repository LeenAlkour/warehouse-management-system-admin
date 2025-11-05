import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/customer_registration_request_entity.dart';
import '../repositories/repository.dart';

class ShowAllInstallmentsRequetUsecase {
  final RegistrationRequestRepository repository;
  ShowAllInstallmentsRequetUsecase(this.repository);
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>> call() async {
    return await repository.getAllRequestInstallments();
  }
}