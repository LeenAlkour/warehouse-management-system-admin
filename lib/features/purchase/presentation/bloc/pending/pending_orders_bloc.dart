import 'dart:async';
import 'package:admin/features/purchase/domain/entities/pending_order_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';


import '../../../../../core/error/failures.dart';
import '../../../data/models/pending_order_model.dart';
import '../../../domain/usecases/get_pending_orders.dart';

part 'pending_orders_event.dart';
part 'pending_orders_state.dart';

class PendingOrdersBloc extends Bloc<PendingOrdersEvent, PendingOrdersState> {
  final GetPendingOrders getPendingOrders;

  PendingOrdersBloc({required this.getPendingOrders}) : super(PendingOrdersInitial()) {
    on<LoadPendingOrders>(_onLoadPendingOrders);
  }

  Future<void> _onLoadPendingOrders(
      LoadPendingOrders event,
      Emitter<PendingOrdersState> emit,
      ) async {
    emit(PendingOrdersLoading());
    final Either<Failure, List<PendingOrderEntity>> result = await getPendingOrders();

    result.fold(
          (failure) => emit(PendingOrdersError(_mapFailureToMessage(failure))),
          (orders) => emit(PendingOrdersLoaded(orders)),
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