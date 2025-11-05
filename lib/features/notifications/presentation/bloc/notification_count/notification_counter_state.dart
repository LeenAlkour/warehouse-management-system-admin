import 'package:equatable/equatable.dart';

class CounterNotificationState extends Equatable {
  final int count;

  const CounterNotificationState(this.count);

  @override
  List<Object> get props => [count];
}