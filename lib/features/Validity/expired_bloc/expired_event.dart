

import 'package:equatable/equatable.dart';

abstract class ExpiredEvent extends Equatable {
  const ExpiredEvent();

  @override
  List<Object> get props => [];
}

class FetchExpiredEvent extends ExpiredEvent {

  const FetchExpiredEvent();

  @override
  List<Object> get props => [];
}