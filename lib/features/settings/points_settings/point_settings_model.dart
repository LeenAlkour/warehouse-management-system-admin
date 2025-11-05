import 'package:equatable/equatable.dart';

class PointSettingsModel extends Equatable {
  final int? syLiraPerPoint;
  final int? invoiceThresholdAmount;
  final int? pointsPerThreshold;

  const PointSettingsModel({
    this.syLiraPerPoint,
    this.invoiceThresholdAmount,
    this.pointsPerThreshold,
  });

  factory PointSettingsModel.fromJson(Map<String, dynamic> json) => PointSettingsModel(
    syLiraPerPoint: json["sy_lira_per_point"] as int?,
    invoiceThresholdAmount: json["invoice_threshold_amount"] as int?,
    pointsPerThreshold: json["points_per_threshold"] as int?,
  );

  Map<String, dynamic> toJson() => {
    "sy_lira_per_point": syLiraPerPoint,
    "invoice_threshold_amount": invoiceThresholdAmount,
    "points_per_threshold": pointsPerThreshold,
  };

  PointSettingsModel copyWith({

    int? syLiraPerPoint,
    int? invoiceThresholdAmount,

    int? pointsPerThreshold,

  }) =>
      PointSettingsModel(
        syLiraPerPoint:syLiraPerPoint??this.syLiraPerPoint,
        invoiceThresholdAmount:invoiceThresholdAmount??this.invoiceThresholdAmount,
        pointsPerThreshold:pointsPerThreshold??this.pointsPerThreshold,

      );
  @override
  List<Object?> get props => [
    syLiraPerPoint,
    invoiceThresholdAmount,
    pointsPerThreshold,
  ];
}
