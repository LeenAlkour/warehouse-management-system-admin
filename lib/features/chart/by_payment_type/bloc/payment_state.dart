
import 'package:admin/features/chart/by_payment_type/payment_model.dart';
import 'package:equatable/equatable.dart';


abstract class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object> get props => [];
}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentLoaded extends PaymentState {
  final List<PaymentData> paymentData;

  const PaymentLoaded({required this.paymentData});

  @override
  List<Object> get props => [paymentData];
}

class PaymentError extends PaymentState {
  final String message;

  const PaymentError({required this.message});

  @override
  List<Object> get props => [message];
}