import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:equatable/equatable.dart';

abstract class OneItemState extends Equatable {
  const OneItemState();
  @override
  List<Object> get props => [];
}

class ItemInitialState extends OneItemState {}

class LoadingItemState extends OneItemState {}

class LoadedItemState extends OneItemState {
  final ItemEntities item;

  const LoadedItemState({required this.item});

  @override
  List<Object> get props => [item];
}

class ErrorItemState extends OneItemState {
  final String message;

  const ErrorItemState({required this.message});

  @override
  List<Object> get props => [message];
}

// class Message extends ItemState {
//   final String message;
//
//   const Message({required this.message});
//   @override
//   List<Object> get props => [message];
// }
