import 'package:equatable/equatable.dart';

import '../../../domain/entities/customer_registration_request_entity.dart';

abstract class InstallmentsRequestBlocState extends Equatable{}

class InstallmentsRequestsInitialState extends InstallmentsRequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props =>[];
}

class LoadingInstallmentsRequestsState extends InstallmentsRequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadedInstallmentsRequestsState extends InstallmentsRequestBlocState {
  final List<CustomerRegistrationRequestEntity> requests;

  LoadedInstallmentsRequestsState({required this.requests});

  @override
  // TODO: implement props
  List<Object?> get props => [requests];
}

class ErrorInstallmentsRequestsState extends InstallmentsRequestBlocState {
  final String message;

  ErrorInstallmentsRequestsState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];

}

class LoadingUpdateInstallmentsStatusItemState extends InstallmentsRequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class MessageUpdateInstallmentsStatusState extends InstallmentsRequestBlocState {
  final String message;

  MessageUpdateInstallmentsStatusState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];

}

class ErrorUpdateStatusState extends InstallmentsRequestBlocState {
  final String message;

  ErrorUpdateStatusState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
