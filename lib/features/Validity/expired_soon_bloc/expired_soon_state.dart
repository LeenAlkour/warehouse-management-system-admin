
import 'package:equatable/equatable.dart';

import '../model/validity_model.dart';

abstract class ExpiredSoonState extends Equatable {
  const ExpiredSoonState();

  @override
  List<Object> get props => [];
}

class ExpiredSoonStateInitial extends ExpiredSoonState {}

class ExpiredSoonStateLoading extends ExpiredSoonState {}

class ExpiredSoonStateLoaded extends ExpiredSoonState {
  final List<ValidityModel> expiredSoon;

  const ExpiredSoonStateLoaded({required this.expiredSoon});

  @override
  List<Object> get props => [expiredSoon];
}

class ExpiredSoonStateError extends ExpiredSoonState {
  final String message;

  const ExpiredSoonStateError({required this.message});

  @override
  List<Object> get props => [message];
}