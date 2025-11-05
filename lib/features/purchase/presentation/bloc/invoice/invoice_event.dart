
import 'package:equatable/equatable.dart';

abstract class InvoiceEvent extends Equatable {
  const InvoiceEvent();

  @override
  List<Object> get props => [];
}

class LoadInvoice extends InvoiceEvent {
  final int orderId;

  const LoadInvoice(this.orderId);

  @override
  List<Object> get props => [orderId];
}