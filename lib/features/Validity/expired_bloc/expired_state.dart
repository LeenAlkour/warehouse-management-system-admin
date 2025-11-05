
import 'package:equatable/equatable.dart';

import '../model/validity_model.dart';

abstract class ExpiredState extends Equatable {
  const ExpiredState();

  @override
  List<Object> get props => [];
}

class ExpiredStateInitial extends ExpiredState {}

class ExpiredStateLoading extends ExpiredState {}

class ExpiredStateLoaded extends ExpiredState {
  final  List<ValidityModel> expired;

  const ExpiredStateLoaded({required this.expired});

  @override
  List<Object> get props => [expired];
}

class ExpiredStateError extends ExpiredState {
  final String message;

  const ExpiredStateError({required this.message});

  @override
  List<Object> get props => [message];
}