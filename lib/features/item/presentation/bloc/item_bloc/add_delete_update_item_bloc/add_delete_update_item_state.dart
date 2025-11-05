

import 'package:equatable/equatable.dart';

abstract class AddDeleteUpdateItemState extends Equatable {
  const AddDeleteUpdateItemState();

  @override
  List<Object> get props => [];
}

class AddDeleteUpdateItemInitial extends AddDeleteUpdateItemState {}

class LoadingAddDeleteUpdateItemState extends AddDeleteUpdateItemState {}
class DeleteUpdateItemState extends AddDeleteUpdateItemState {
  final int Id;

  DeleteUpdateItemState(this.Id);
}

class ErrorAddDeleteUpdateItemState extends AddDeleteUpdateItemState {
  final String message;

  const ErrorAddDeleteUpdateItemState({required this.message});

  @override
  List<Object> get props => [message];
}

class MessageAddDeleteUpdateItemState extends AddDeleteUpdateItemState {
  final String message;

  const MessageAddDeleteUpdateItemState({required this.message});

  @override
  List<Object> get props => [message];
}
