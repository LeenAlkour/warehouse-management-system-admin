import 'package:equatable/equatable.dart';
import '../../point_settings_model.dart';

abstract class PointSettingsState extends Equatable {
  const PointSettingsState();

  @override
  List<Object?> get props => [];
}

class PointSettingsInitialState extends PointSettingsState {}

class PointSettingsLoadingState extends PointSettingsState {}

class PointSettingsLoadedState extends PointSettingsState {
  final PointSettingsModel item;

  const PointSettingsLoadedState({required this.item});

  @override
  List<Object?> get props => [item];
}

class MessagePointSettingsState extends PointSettingsState {
  final String message;

  const MessagePointSettingsState({required this.message});

  @override
  List<Object?> get props => [message];
}

class ErrorPointSettingsState extends PointSettingsState {
  final String message;

  const ErrorPointSettingsState({required this.message});

  @override
  List<Object?> get props => [message];
}
