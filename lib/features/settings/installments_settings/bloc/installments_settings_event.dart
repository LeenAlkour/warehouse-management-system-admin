
import 'package:equatable/equatable.dart';

import '../installments_settings_model.dart';

abstract class InstallmentsSettingsEvent extends Equatable {
  const InstallmentsSettingsEvent();

  @override
  List<Object?> get props => [];
}

class GetInstallmentsSettingsEvent extends InstallmentsSettingsEvent {}

class RefreshInstallmentsSettingsEvent extends InstallmentsSettingsEvent {}

class UpdateInstallmentsSettingsEvent extends InstallmentsSettingsEvent {
  final InstallmentsSettingsModel installmentsSettingsModel;

  const UpdateInstallmentsSettingsEvent({required this.installmentsSettingsModel});

  @override
  List<Object?> get props => [installmentsSettingsModel];
}
