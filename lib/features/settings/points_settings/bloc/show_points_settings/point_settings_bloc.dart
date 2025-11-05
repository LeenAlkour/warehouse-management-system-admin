import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as client;
import 'point_settings_event.dart';
import 'point_settings_state.dart';

import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/strings/failures.dart';
import '../../../../../core/strings/messages.dart';
import '../../../../../core/strings/url.dart';
import '../../../../../core/strings/colors.dart';
import '../../point_settings_model.dart';

class PointSettingsBloc extends Bloc<PointSettingsEvent, PointSettingsState> {
  PointSettingsBloc() : super(PointSettingsInitialState()) {
    on<GetPointSettingsEvent>(_onGetSettings);
    on<RefreshPointSettingsEvent>(_onGetSettings);
    on<UpdatePointSettingsEvent>(_onUpdateSettings);
  }

  Future<void> _onGetSettings(
    PointSettingsEvent event,
    Emitter<PointSettingsState> emit,
  ) async {
    emit(PointSettingsLoadingState());
    try {
      final item = await getAllPointsSettings();
      emit(PointSettingsLoadedState(item: item));
    } catch (_) {
      emit(const ErrorPointSettingsState(message: SERVER_FAILURE_MESSAGE));
    }
  }

  Future<void> _onUpdateSettings(
    UpdatePointSettingsEvent event,
    Emitter<PointSettingsState> emit,
  ) async {
    emit(PointSettingsLoadingState());

    final either = await postUpdateUnitEvent(event.pointSettings);

    either.fold(
      (failure) =>
          emit(ErrorPointSettingsState(message: _mapFailureToMessage(failure))),
      (result) {
        final (message, model) = result;
        emit(PointSettingsLoadedState(item: model));
        // emit(MessagePointSettingsState(message: message));
      },
    );
  }

  Future<PointSettingsModel> getAllPointsSettings() async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showPointsSettings"),
      headers: header,
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------showPointsSettings");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonData = json.decode(response.body);
      return PointSettingsModel.fromJson(jsonData);
    } else {
      throw ServerException();
    }
  }

  Future<Either<Failure, (String, PointSettingsModel)>> postUpdateUnitEvent(
    PointSettingsModel set,
  ) async {
    final body = {
      if (set.pointsPerThreshold != null)
        "points_per_threshold": set.pointsPerThreshold.toString(),
      if (set.syLiraPerPoint != null)
        "sy_lira_per_point": set.syLiraPerPoint.toString(),
      if (set.invoiceThresholdAmount != null)
        "invoice_threshold_amount": set.invoiceThresholdAmount.toString(),
    };

    final response = await client.put(
      Uri.parse("${BASE_URL}updatePointsSettings"),
headers: header,
      body: body,
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------updatePointsSettings");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonResponse = json.decode(response.body);
      final message = jsonResponse['message'] ?? '';
      final data = await PointSettingsModel.fromJson(jsonResponse['data']);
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
