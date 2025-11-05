import 'package:equatable/equatable.dart';

class IncDecState extends Equatable {
   final dynamic value;

  const IncDecState(this.value);

  @override
  List<Object> get props => [value];
}
