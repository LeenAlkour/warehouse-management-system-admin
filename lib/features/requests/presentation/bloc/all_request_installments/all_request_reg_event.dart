import 'package:equatable/equatable.dart';

abstract class InstallmentsRequestBlocEvent extends Equatable{}

class GetAllInstallmentsRequestRegEvent extends InstallmentsRequestBlocEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class UpdateInstallmentsStatusEvent extends InstallmentsRequestBlocEvent {
  final String status;
  final int id;

  UpdateInstallmentsStatusEvent({required this.status, required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [status,id];
}
