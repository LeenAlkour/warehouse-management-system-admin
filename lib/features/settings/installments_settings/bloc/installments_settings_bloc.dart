
import 'dart:convert';

import 'package:admin/features/settings/installments_settings/bloc/installments_settings_event.dart';
import 'package:admin/features/settings/installments_settings/bloc/installments_settings_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as client;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/strings/failures.dart';
import '../../../../core/strings/url.dart';
import '../../../../core/strings/colors.dart';
import '../installments_settings_model.dart';

class InstallmentsSettingsBloc extends Bloc<InstallmentsSettingsEvent, InstallmentsSettingsState> {
  InstallmentsSettingsBloc() : super(InstallmentsSettingsInitialState()) {
    on<GetInstallmentsSettingsEvent>(_onGetSettings);
    on<RefreshInstallmentsSettingsEvent>(_onGetSettings);
    on<UpdateInstallmentsSettingsEvent>(_onUpdateSettings);
  }

  Future<void> _onGetSettings(
      InstallmentsSettingsEvent event,
      Emitter<InstallmentsSettingsState> emit,
      ) async {
    emit(InstallmentsSettingsLoadingState());
    try {
      final item = await getAllPointsSettings();
      emit(InstallmentsSettingsLoadedState( installmentsSettingsModel: item));
    } catch (_) {
      emit(const ErrorInstallmentsSettingsState(message: SERVER_FAILURE_MESSAGE));
    }
  }

  Future<void> _onUpdateSettings(
      UpdateInstallmentsSettingsEvent event,
      Emitter<InstallmentsSettingsState> emit,
      ) async {
    emit(InstallmentsSettingsLoadingState());

    final either = await postUpdateUnitEvent(event.installmentsSettingsModel);

    either.fold(
          (failure) =>
          emit(ErrorInstallmentsSettingsState(message: _mapFailureToMessage(failure))),
          (result) {
        final (message, model) = result;
        emit(InstallmentsSettingsLoadedState( installmentsSettingsModel: model));
        // emit(MessagePointSettingsState(message: message));
      },
    );
  }

  Future<InstallmentsSettingsModel> getAllPointsSettings() async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showInstallmentsSettings"),
      headers: header,
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------getAllPointsSettings");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonData = json.decode(response.body);
      return InstallmentsSettingsModel.fromJson(jsonData);
    } else {
      throw ServerException();
    }
  }

  Future<Either<Failure, (String, InstallmentsSettingsModel)>> postUpdateUnitEvent(
      InstallmentsSettingsModel set,
      ) async {
print("========================${set.toJson()}");
    final response = await client.put(
      Uri.parse("${BASE_URL}updateInstallmentsSettings"),headers: header,

      body: set.toJson(),
    );
    print(response.statusCode);
    print(response.body);
print("${response.statusCode}------------------------------postUpdateUnitEvent");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonResponse = json.decode(response.body);
      final message = jsonResponse['message'] ?? '';
      final data = await InstallmentsSettingsModel.fromJson(jsonResponse['data']);
      return Right((message, data));
    } else {
      return Left(ServerFailure());
    }
  }

  //
  // Future<Either<Failure, Unit>> _getMessage(Future<Unit> Function() fn) async {
  //   try {
  //     await fn();
  //     return const Right(unit);
  //   } on ServerException {
  //     return Left(ServerFailure());
  //   }
  // }
  //
  // PointSettingsState _eitherDoneMessageOrErrorState(
  //     Either<Failure, Unit> either,
  //     String message,
  //     ) {
  //   return either.fold(
  //         (failure) => ErrorPointSettingsState(message: _mapFailureToMessage(failure)),
  //         (_) => MessagePointSettingsState(message: message),
  //   );
  // }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error , Please try again later.";
    }
  }
}
