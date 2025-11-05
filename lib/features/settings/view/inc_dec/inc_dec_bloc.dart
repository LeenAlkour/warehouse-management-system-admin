import 'package:flutter_bloc/flutter_bloc.dart';
import 'inc_dec_event.dart';
import 'inc_dec_state.dart';

class IncDecBloc extends Bloc<IncDecEvent, IncDecState> {
  IncDecBloc({dynamic initialValue = 1}) : super(IncDecState(initialValue)) {
    on<IncrementEvent>((event, emit) => emit(IncDecState(state.value + 1)));
    on<DecrementEvent>((event, emit) {
      if (state.value > 1) {
        emit(IncDecState(state.value - 1));
      }
    });
  }
}
