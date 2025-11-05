import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/error/failures.dart';
import '../../../domain/usecase/get_items_by_supplier_usecase.dart';
import 'items_supplier_event.dart';
import 'items_supplier_state.dart';



class ItemsSupplierBloc extends Bloc<ItemsSupplierEvent, ItemsSupplierState> {
  final GetItemsBySupplierUseCase getItemsBySupplierUseCase ;

  ItemsSupplierBloc({required this.getItemsBySupplierUseCase}) : super(ItemInitial()) {
    on<LoadItemsEvent>(_onLoadItems);

  }

  Future<void> _onLoadItems(
      LoadItemsEvent event,
      Emitter<ItemsSupplierState> emit,
      ) async {
    emit(ItemLoading());
    final result = await getItemsBySupplierUseCase(
      event.supplierId,
       event.categoryId,
    );
    result.fold(
          (failure) => emit(ItemError(message: _mapFailureToMessage(failure))),
          (items) => emit(ItemLoaded(items: items)),
    );
  }


  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server Error';
      case NetworkFailure:
        return 'Network Error';
      default:
        return 'Unexpected Error';
    }
  }
}