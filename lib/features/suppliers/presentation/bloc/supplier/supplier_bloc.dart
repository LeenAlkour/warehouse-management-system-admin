import 'dart:async';
import 'package:admin/features/suppliers/presentation/bloc/supplier/supplier_event.dart';
import 'package:admin/features/suppliers/presentation/bloc/supplier/supplier_state.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../../core/error/failures.dart';
import '../../../domain/entities/supplier.dart';
import '../../../domain/usecase/add_supplier_usecase.dart';
import '../../../domain/usecase/delete_supplier_usecase.dart';
import '../../../domain/usecase/show_supplier_usecase.dart';


class SupplierBloc extends Bloc<SupplierEvent, SupplierState> {

  final GetSuppliersUseCase getSuppliers;
  final DeleteSupplierUsecase deleteSupplierUsecase;
  final AddSupplierUseCase addSupplier;


  SupplierBloc({
    required this.deleteSupplierUsecase,
    required this.getSuppliers,
    required this.addSupplier,
  }) : super(Empty()) {
    on<LoadSuppliersEvent>(_onLoadSuppliers);
    on<AddSupplierEvent>(_onAddSupplier);
    on<DeleteSupplierEvent>(_onDeleteSupplier);

  }

  Future<void> _onLoadSuppliers(
      LoadSuppliersEvent event,
      Emitter<SupplierState> emit,
      ) async {
    emit(Loading());
    final result = await getSuppliers();
    result.fold(
          (failure) => emit(Error(message: _mapFailureToMessage(failure))),
          (supplier) => emit(Loaded(supplier: supplier)),
    );
  }

  Future<void> _onAddSupplier(
      AddSupplierEvent event,
      Emitter<SupplierState> emit,
      ) async {
    final provider = SupplierEntity(
      id: 0,
      name: event.name,
      phone: event.phone,
      email: event.email,
      address: event.address,
      type: event.type,
    );

    final result = await addSupplier(provider);
    result.fold(
          (failure) => emit(Error(message: _mapFailureToMessage(failure))),
          (_) => add(LoadSuppliersEvent()), // إعادة تحميل القائمة بعد الإضافة
    );
  }
  Future<void> _onDeleteSupplier(
      DeleteSupplierEvent event,
      Emitter<SupplierState> emit,
      ) async {


    final result = await deleteSupplierUsecase(event.Id);
    result.fold(
          (failure) => emit(Error(message: _mapFailureToMessage(failure))),
          (_) => add(LoadSuppliersEvent()),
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