import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as client;

import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/strings/failures.dart';
import '../../../../../core/strings/url.dart';
import '../../../../../core/strings/colors.dart';
import '../../order_settings_model.dart';
import 'orders_settings_event.dart';
import 'orders_settings_state.dart';

class OrdersSettingsBloc
    extends Bloc<OrdersSettingsEvent, OrdersSettingsState> {
  OrdersSettingsBloc() : super(OrdersSettingsInitialState()) {
    on<GetOrdersSettingsEvent>(_onGetSettings);
    on<RefreshOrdersSettingsEvent>(_onGetSettings);
    on<UpdateOrdersSettingsEvent>(_onUpdateSettings);
  }

  Future<void> _onGetSettings(
    OrdersSettingsEvent event,
    Emitter<OrdersSettingsState> emit,
  ) async {
    emit(OrdersSettingsLoadingState());
    try {
      final orders = await getAllOrdersSettings();
      emit(OrdersSettingsLoadedState(orders: orders));
    } catch (_) {
      emit(const ErrorOrdersSettingsState(message: SERVER_FAILURE_MESSAGE));
    }
  }

  Future<void> _onUpdateSettings(
    UpdateOrdersSettingsEvent event,
    Emitter<OrdersSettingsState> emit,
  ) async {
    emit(OrdersSettingsLoadingState());

    final either = await postUpdateUnitEvent(event.orderSettingsModel);

    either.fold(
      (failure) => emit(
        ErrorOrdersSettingsState(message: _mapFailureToMessage(failure)),
      ),
      (result) {
        final (message, model) = result;
        emit(OrdersSettingsLoadedState(orders: model));
        // emit(MessagePointSettingsState(message: message));
      },
    );
  }

  Future<OrderSettingsModel> getAllOrdersSettings() async {
    final response = await client.get(
      Uri.parse("${BASE_URL}showOrdersSettings"),
      headers: header,
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------getAllOrdersSettings");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonData = json.decode(response.body);
      return OrderSettingsModel.fromJson(jsonData);
    } else {
      throw ServerException();
    }
  }

  Future<Either<Failure, (String, OrderSettingsModel)>> postUpdateUnitEvent(
    OrderSettingsModel set,
  ) async {
    final body = {
      if (set.daysToSentNotification != null)
        "days_to_sent_notification": set.daysToSentNotification.toString(),
      if (set.delayedDaysLimit != null)
        "delayed_days_limit": set.delayedDaysLimit.toString(),
      if (set.autoCancelDelayedOrders != null)
        "auto_cancel_delayed_orders": set.autoCancelDelayedOrders! ? 1.toString() : 0.toString(),
      if (set.notifyOnDelay != null)
        "notify_on_delay": set.notifyOnDelay! ? 1.toString() : 0.toString(),
    };
    print(jsonEncode(body));
    final response = await client.put(
      Uri.parse("${BASE_URL}updateOrdersSettings"),
headers: header,
      body: body
    );
    print(response.statusCode);
    print(response.body);
    print("${response.statusCode}------------------------------updateOrdersSettings");

    if (response.statusCode == 200) {
      print(response.statusCode);
      print(response.body);
      final jsonResponse = json.decode(response.body);
      final message = jsonResponse['message'] ?? '';
      final data = await OrderSettingsModel.fromJson(jsonResponse['data']);
      return Right((message, data));
    } else {
      return Left(ServerFailure());
    }
  }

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
