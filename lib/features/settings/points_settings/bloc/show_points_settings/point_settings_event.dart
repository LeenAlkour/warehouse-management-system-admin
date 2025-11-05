import 'package:equatable/equatable.dart';
import '../../point_settings_model.dart';

abstract class PointSettingsEvent extends Equatable {
  const PointSettingsEvent();

  @override
  List<Object?> get props => [];
}

class GetPointSettingsEvent extends PointSettingsEvent {}

class RefreshPointSettingsEvent extends PointSettingsEvent {}

class UpdatePointSettingsEvent extends PointSettingsEvent {
  final PointSettingsModel pointSettings;

  const UpdatePointSettingsEvent({required this.pointSettings});

  @override
  List<Object?> get props => [pointSettings];
}
