import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as context;

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/strings/failures.dart';
import '../../../../../../core/strings/messages.dart';
import '../../../../domain/usecases/add_item_use_case.dart';
import '../../../../domain/usecases/add_unit_use_case.dart';
import '../../../../domain/usecases/delete_item_usecase.dart';
import '../show_item_bloc/items_bloc.dart';
import '../show_item_bloc/items_event.dart';
import 'add_delete_update_item_event.dart';
import 'add_delete_update_item_state.dart';

class AddDeleteUpdateItemBloc
    extends Bloc<AddDeleteUpdateItemEvent, AddDeleteUpdateItemState> {
  final AddItemUseCase addItemUseCase;
  final DeleteItemUsecase deleteItemUsecase;
  AddDeleteUpdateItemBloc({
    required this.addItemUseCase,
    required this.deleteItemUsecase,
  }) : super(AddDeleteUpdateItemInitial()) {
    on<AddDeleteUpdateItemEvent>((event, emit) async {
      if (event is AddItemEvent) {
        emit(LoadingAddDeleteUpdateItemState());

        final failureOrDoneMessage = await addItemUseCase(event.item);

        emit(
          _eitherDoneMessageOrErrorState(
            failureOrDoneMessage,
            ADD_UNIT_SUCCESS_MESSAGE,
          ),
        );
      }
    },);
    on<DeleteItemEvent>((event, emit) async {
      if (event is DeleteItemEvent) {
        emit(DeleteUpdateItemState(event.id));

        final failureOrDoneMessage = await deleteItemUsecase(event.id);


        emit(
          _eitherDoneMessageOrErrorState(
            failureOrDoneMessage,
            ADD_UNIT_SUCCESS_MESSAGE,
          ),
        );
      }
    },);
  }

  AddDeleteUpdateItemState _eitherDoneMessageOrErrorState(
    Either<Failure, Unit> either,
    String message,
  ) {
    return either.fold(
      (failure) =>
          ErrorAddDeleteUpdateItemState(message: _mapFailureToMessage(failure)),
      (_) => MessageAddDeleteUpdateItemState(message: message),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error , Please try again later .";
    }
  }
}
