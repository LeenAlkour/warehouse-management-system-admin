import 'dart:convert';

import 'package:admin/features/suppliers/presentation/bloc/purchase_order/purchase_order_event.dart';
import 'package:admin/features/suppliers/presentation/bloc/purchase_order/purchase_order_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as client;

import '../../../../../core/error/failures.dart';
import '../../../../../core/strings/failures.dart';
import '../../../../../core/strings/url.dart';
import '../../../data/models/order_data_model.dart';

class CreatePurchaseOrderBloc
    extends Bloc<PurchaseOrderEvent, PurchaseOrderState> {
  CreatePurchaseOrderBloc() : super(CreatePurchaseOrderInitial()) {
    on<SubmitPurchaseOrderEvent>((event, emit) async {
      emit(CreatePurchaseOrderLoading());
      final result = await _createOrderApiCall(event.orderData);
      result.fold(
        (failure) =>
            emit(CreatePurchaseOrderFailure(_mapFailureToMessage(failure))),
        (_) => emit(CreatePurchaseOrderSuccess()),
      );
    });
  }

  Future<Either<Failure, Unit>> _createOrderApiCall(OrderData orderData) async {
    print(jsonEncode(orderData.toJson()));
    final response = await client.post(
      Uri.parse("${BASE_URL}purchase-orders"),

      body: jsonEncode(orderData.toJson()),
      headers: header,
    );
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 201) {
      print(response.statusCode);
      print(response.body);

      return Right(unit);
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
