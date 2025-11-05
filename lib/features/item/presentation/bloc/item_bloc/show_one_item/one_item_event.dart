import 'package:equatable/equatable.dart';


abstract class OneItemEvent extends Equatable{

  const OneItemEvent();

  @override
  List<Object> get props => [];

}

class RefreshItemEvent extends OneItemEvent{
  final int id;

  const RefreshItemEvent(this.id);

  @override
  List<Object> get props => [id];
}

class GetOneItemEvent extends OneItemEvent{
  final int id;

  const GetOneItemEvent(this.id);

  @override
  List<Object> get props => [id];

}
