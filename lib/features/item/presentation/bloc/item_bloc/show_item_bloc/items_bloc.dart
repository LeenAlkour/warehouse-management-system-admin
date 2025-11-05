import 'package:admin/features/item/domain/entities/item_entity.dart';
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

import 'items_event.dart';

class ItemBloc extends Bloc<ItemEvent, ItemState> {
  final GetAllItemsUseCase getAllItemsUseCase;

  ItemBloc({
    required this.getAllItemsUseCase,
  }) : super(ItemsInitialState()) {
    on<ItemEvent>((event, emit) async {
      if (event is GetAllItemEvent) {
        emit(LoadingItemsState());
        final failureOrItems = await getAllItemsUseCase();
        emit(_mapFailureOrItemsToState(failureOrItems));
      }  else if (event is RefreshItemEvent) {
        emit(LoadingItemsState());
        final failureOrItems = await getAllItemsUseCase();

        emit(_mapFailureOrItemsToState(failureOrItems));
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

  ItemState _mapFailureOrItemsToState(
    Either<Failure, List<ItemEntities>> either,
  ) {
    return either.fold(
      (failure) => ErrorItemsState(message: _mapFailureToMessage(failure)),
      (items) => LoadedItemsState(item: items),
    );
  }
}
