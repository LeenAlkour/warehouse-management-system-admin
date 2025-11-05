import 'dart:async';
import 'package:admin/features/purchase/domain/entities/completed_order_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';


import '../../../../../core/error/failures.dart';
import '../../../data/models/completed_order_model.dart';
import '../../../data/models/pending_order_model.dart';
import '../../../domain/usecases/get_completed_orders.dart';
import '../../../domain/usecases/get_pending_orders.dart';

part 'completed_orders_event.dart';
part 'completed_orders_state.dart';

class CompletedOrdersBloc extends Bloc<CompletedOrdersEvent, CompletedOrdersState> {
  final GetCompletedOrders getCompletedOrders;

  CompletedOrdersBloc({required this.getCompletedOrders}) : super(CompletedOrdersInitial()) {
    on<LoadCompletedOrders>(_onLoadPendingOrders);
  }

  Future<void> _onLoadPendingOrders(
      LoadCompletedOrders event,
      Emitter<CompletedOrdersState> emit,
      ) async {
    emit(CompletedOrdersLoading());
    final Either<Failure, List<CompletedOrderEntity>> result = await getCompletedOrders();

    result.fold(
          (failure) => emit(CompletedOrdersError(_mapFailureToMessage(failure))),
          (orders) => emit(CompletedOrdersLoaded(orders)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure():
        return 'Server error: ${(failure as ServerFailure)}';
      case NetworkFailure():
        return 'Network error: ${(failure as NetworkFailure)}';
      default:
        return 'Unexpected error';
    }
  }
}