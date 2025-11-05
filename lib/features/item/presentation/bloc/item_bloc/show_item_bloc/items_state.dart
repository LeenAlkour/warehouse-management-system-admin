import 'package:admin/features/item/domain/entities/item_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ItemState extends Equatable {
  const ItemState();
  @override
  List<Object> get props => [];
}

class ItemsInitialState extends ItemState {}

class LoadingItemsState extends ItemState {}

class LoadedItemsState extends ItemState {
  final List<ItemEntities> item;

  const LoadedItemsState({required this.item});

  @override
  List<Object> get props => [item];
}

class ErrorItemsState extends ItemState {
  final String message;

  const ErrorItemsState({required this.message});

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
