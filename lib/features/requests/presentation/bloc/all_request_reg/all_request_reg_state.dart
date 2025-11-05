import 'package:equatable/equatable.dart';

import '../../../domain/entities/customer_registration_request_entity.dart';

abstract class RequestBlocState extends Equatable{}

class RequestsInitialState extends RequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props =>[];
}

class LoadingRequestsState extends RequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadedRequestsState extends RequestBlocState {
  final List<CustomerRegistrationRequestEntity> requests;

  LoadedRequestsState({required this.requests});

  @override
  // TODO: implement props
  List<Object?> get props => [requests];
}

class ErrorRequestsState extends RequestBlocState {
  final String message;

  ErrorRequestsState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];

}

class LoadingUpdateStatusItemState extends RequestBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class MessageUpdateStatusState extends RequestBlocState {
  final String message;

  MessageUpdateStatusState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];

}

class ErrorUpdateStatusState extends RequestBlocState {
  final String message;

  ErrorUpdateStatusState({required this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
