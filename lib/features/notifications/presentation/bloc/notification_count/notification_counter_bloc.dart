import 'package:flutter_bloc/flutter_bloc.dart';

import '../notification_event.dart';
import '../notification_state.dart';
import 'notification_counter_event.dart';
import 'notification_counter_state.dart';

class CounterNotificationBloc extends Bloc<CounterNotificationEvent, CounterNotificationState> {
  CounterNotificationBloc() : super(const CounterNotificationState(0)) {
    on<IncrementNotification>(_onIncrement);
    on<ResetNotification>(_onReset);
  }

  void _onIncrement(IncrementNotification event, Emitter<CounterNotificationState> emit) {
    print("صارو====================================${state.count+1}");

    emit(CounterNotificationState(state.count + 1));
  }

  void _onReset(ResetNotification event, Emitter<CounterNotificationState> emit) {
    emit(const CounterNotificationState(0));
  }
}