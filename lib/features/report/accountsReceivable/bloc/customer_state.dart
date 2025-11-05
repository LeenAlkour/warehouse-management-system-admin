
import 'package:admin/features/report/accountsReceivable/customer_model.dart' show CustomerResponse;
import 'package:equatable/equatable.dart';

abstract class CustomerState extends Equatable {
  const CustomerState();

  @override
  List<Object> get props => [];
}

class CustomerInitial extends CustomerState {}

class CustomerLoading extends CustomerState {}

class CustomerLoaded extends CustomerState {
  final CustomerResponse customerResponse;

  const CustomerLoaded(this.customerResponse);

  @override
  List<Object> get props => [customerResponse];
}

class CustomerError extends CustomerState {
  final String message;

  const CustomerError(this.message);

  @override
  List<Object> get props => [message];
}