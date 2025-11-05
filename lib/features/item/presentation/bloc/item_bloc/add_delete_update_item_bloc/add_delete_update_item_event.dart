
import 'package:equatable/equatable.dart';

import '../../../../domain/entities/item_entity.dart';

abstract class AddDeleteUpdateItemEvent extends Equatable {
  const AddDeleteUpdateItemEvent();

  @override
  List<Object> get props => [];
}

class AddItemEvent extends AddDeleteUpdateItemEvent {
  final ItemEntities item;

  const AddItemEvent({required this.item});

  @override
  List<Object> get props => [item];
}

class UpdateItemEvent extends AddDeleteUpdateItemEvent {
  final ItemEntities item;

  const UpdateItemEvent({required this.item});

  @override
  List<Object> get props => [item];
}

class DeleteItemEvent extends AddDeleteUpdateItemEvent {
  final int id;

  const DeleteItemEvent({required this.id});

  @override
  List<Object> get props => [id];
}
