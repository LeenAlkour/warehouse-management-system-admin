import 'package:equatable/equatable.dart';

abstract class RequestBlocEvent extends Equatable{}

class GetAllRequestRegEvent extends RequestBlocEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class UpdateStatusEvent extends RequestBlocEvent {
  final String status;
  final int id;

  UpdateStatusEvent({required this.status, required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [status,id];
}
