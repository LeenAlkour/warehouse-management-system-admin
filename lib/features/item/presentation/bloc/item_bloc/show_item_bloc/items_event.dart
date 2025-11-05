import 'package:admin/features/item/domain/entities/unit_entities.dart';
import 'package:equatable/equatable.dart';

import '../../../../domain/entities/item_entity.dart';

abstract class ItemEvent extends Equatable{

  const ItemEvent();

  @override
  List<Object> get props => [];

}

class RefreshItemEvent extends ItemEvent{}

class GetAllItemEvent extends ItemEvent{}
