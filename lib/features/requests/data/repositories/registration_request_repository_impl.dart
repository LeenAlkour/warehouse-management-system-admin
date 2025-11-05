import 'package:admin/core/error/failures.dart';


import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../network_info.dart';
import '../../domain/entities/customer_registration_request_entity.dart';
import '../../domain/repositories/repository.dart';
import '../datasources/remote_data_source_settings.dart';
typedef Update = Future<Unit> Function();

class RegistrationRequestRepositoryImpl extends RegistrationRequestRepository{
  RemoteDataSourceSettings remoteDataSourceSettings;
  final NetworkInfo networkInfo;

  
  RegistrationRequestRepositoryImpl({required this.remoteDataSourceSettings, required this.networkInfo});
  @override
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>> getAllRequestReg()async {
    try{
      final remote = await remoteDataSourceSettings.getAllRequestReg();
      return Right(remote);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, CustomerRegistrationRequestEntity>> getSpecificRequestReg(int id) {
    // TODO: implement getSpecificRequestReg
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> updateRequestStatus(String status,int id)async {
       return await _getMessage(() {
    return remoteDataSourceSettings.addStatusRegistration(status, id);
    });
  }
  Future<Either<Failure, Unit>> _getMessage(
      Update addOrUpdateOrDelete,
      ) async {
    // if (await networkInfo.isConnected) {
      try {
        await addOrUpdateOrDelete();
        return const Right(unit);
      } on ServerException {
        return Left(ServerFailure());
      }
    // }
    // else {
    //   return Left(OfflineFailure());
    // }
  }

  @override
  Future<Either<Failure, Unit>> addStatusInstallments(String status, int id) async {
    return await _getMessage(() {
      return remoteDataSourceSettings.addStatusInstallments(status, id);
    });
  }

  @override
  Future<Either<Failure, List<CustomerRegistrationRequestEntity>>> getAllRequestInstallments() async {
    try{
      final remote = await remoteDataSourceSettings.getAllRequestInstallments();
      return Right(remote);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}