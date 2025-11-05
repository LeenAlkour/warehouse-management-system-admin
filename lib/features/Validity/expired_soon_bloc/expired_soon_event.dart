

import 'package:equatable/equatable.dart';

abstract class ExpiredSoonEvent extends Equatable {
  const ExpiredSoonEvent();

  @override
  List<Object> get props => [];
}

class FetchExpiredSoonEvent extends ExpiredSoonEvent {
  final int? targetDate;

   const FetchExpiredSoonEvent( this.targetDate);

  @override
  List<Object> get props => [];
}