
import 'package:equatable/equatable.dart';

import '../installments_settings_model.dart';

abstract class InstallmentsSettingsState extends Equatable {
  const InstallmentsSettingsState();

  @override
  List<Object?> get props => [];
}

class InstallmentsSettingsInitialState extends InstallmentsSettingsState {}

class InstallmentsSettingsLoadingState extends InstallmentsSettingsState {}

class InstallmentsSettingsLoadedState extends InstallmentsSettingsState {
  final InstallmentsSettingsModel installmentsSettingsModel;

  const InstallmentsSettingsLoadedState({required this.installmentsSettingsModel});

  @override
  List<Object?> get props => [installmentsSettingsModel];
}

class MessageInstallmentsSettingsState extends InstallmentsSettingsState {
  final String message;

  const MessageInstallmentsSettingsState({required this.message});

  @override
  List<Object?> get props => [message];
}

class ErrorInstallmentsSettingsState extends InstallmentsSettingsState {
  final String message;

  const ErrorInstallmentsSettingsState({required this.message});

  @override
  List<Object?> get props => [message];
}
