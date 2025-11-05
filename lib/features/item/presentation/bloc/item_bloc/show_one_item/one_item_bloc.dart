import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:admin/features/item/domain/usecases/get_one_item_use_case.dart';
import 'package:admin/features/item/presentation/bloc/item_bloc/show_item_bloc/items_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/error/failures.dart';
import '../../../../../../core/strings/failures.dart';
import '../../../../../../core/strings/messages.dart';
import '../../../../domain/usecases/add_item_use_case.dart';
import '../../../../domain/usecases/add_unit_use_case.dart';
import '../../../../domain/usecases/get_all_items_use_case.dart';
import '../../../../domain/usecases/get_all_units_use_case.dart';

import 'one_item_event.dart';
import 'one_item_state.dart';

class OneItemBloc extends Bloc<OneItemEvent,OneItemState> {
  // final AddItemUseCase addItemUseCase;
  // final AddUnitUseCase addUnitUseCase;
  final GetOneItemUseCase getOneItemUseCase;
  // final ShowUnitUseCase showUnitUseCase;

  OneItemBloc({
    required this.getOneItemUseCase,
    // required this.addItemUseCase,
  }) : super(ItemInitialState()) {
    on<OneItemEvent>((event, emit) async {
      if (event is GetOneItemEvent) {
        emit(LoadingItemState());
        final failureOrItems = await getOneItemUseCase(event.id);
        emit(_mapFailureOrItemToState(failureOrItems));
      }  else if (event is RefreshItemEvent) {
        emit(LoadingItemState());
        final failureOrItems = await getOneItemUseCase(event.id);

        emit(_mapFailureOrItemToState(failureOrItems));
      }
    });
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

  OneItemState _mapFailureOrItemToState(
    Either<Failure, ItemEntities> either,
  ) {
    return either.fold(
      (failure) => ErrorItemState(message: _mapFailureToMessage(failure)),
      (item) => LoadedItemState(item: item),
    );
  }
}
