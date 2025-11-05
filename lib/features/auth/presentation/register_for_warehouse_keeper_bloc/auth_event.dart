import 'package:equatable/equatable.dart';


abstract class AuthEventForWarehouseKeeper extends Equatable {
  const AuthEventForWarehouseKeeper();

  @override
  List<Object> get props => [];
}

class RegisterEvent extends AuthEventForWarehouseKeeper {
  final String email;
  final String password;
  final String confirmPassword;
  final String name;

  const RegisterEvent({required this.email, required this.password,required this.confirmPassword,required this.name});

  @override
  List<Object> get props => [email, password];
}



