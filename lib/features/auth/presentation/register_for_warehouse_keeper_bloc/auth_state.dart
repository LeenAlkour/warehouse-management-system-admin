
import 'package:equatable/equatable.dart';

import '../../domain/entities/user_entity.dart';

abstract class AuthStateForWarehouseKeeper extends Equatable {
  const AuthStateForWarehouseKeeper();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthStateForWarehouseKeeper {}

class AuthLoading extends AuthStateForWarehouseKeeper {}

class AuthSuccess extends AuthStateForWarehouseKeeper {
  final String message;

  const AuthSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class AuthError extends AuthStateForWarehouseKeeper {
  final String message;

  const AuthError(this.message);

  @override
  List<Object> get props => [message];
}