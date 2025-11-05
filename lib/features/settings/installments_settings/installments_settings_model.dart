
import 'package:equatable/equatable.dart';

class InstallmentsSettingsModel extends Equatable{
  final bool? enableInstallments;
  final dynamic? firstPaymentPercentage;
  final dynamic? minimumPaymentPercentage;
  final int? paymentIntervalDays;
  final int? maxDurationDays;
  final bool? enforceAmountLimit;
  final int? maxInstallmentAmount;
  final bool? rejectIfInsufficientAmount;


  InstallmentsSettingsModel({
    this.enableInstallments,
    this.firstPaymentPercentage,
    this.minimumPaymentPercentage,
    this.paymentIntervalDays,
    this.maxDurationDays,
    this.enforceAmountLimit,
    this.maxInstallmentAmount,
    this.rejectIfInsufficientAmount,

  });

  InstallmentsSettingsModel copyWith({
    bool? enableInstallments,
    dynamic? firstPaymentPercentage,
    dynamic? minimumPaymentPercentage,
    int? paymentIntervalDays,
    int? maxDurationDays,
    bool? enforceAmountLimit,
    int? maxInstallmentAmount,
    bool? rejectIfInsufficientAmount,
    bool? enforcePointsLimit,
    int? minPointsRequired,
    bool? rejectIfInsufficientPoints,
  }) =>
      InstallmentsSettingsModel(
        enableInstallments: enableInstallments ?? this.enableInstallments,
        firstPaymentPercentage: firstPaymentPercentage ?? this.firstPaymentPercentage,
        minimumPaymentPercentage: minimumPaymentPercentage ?? this.minimumPaymentPercentage,
        paymentIntervalDays: paymentIntervalDays ?? this.paymentIntervalDays,
        maxDurationDays: maxDurationDays ?? this.maxDurationDays,
        enforceAmountLimit: enforceAmountLimit ?? this.enforceAmountLimit,
        maxInstallmentAmount: maxInstallmentAmount ?? this.maxInstallmentAmount,
        rejectIfInsufficientAmount: rejectIfInsufficientAmount ?? this.rejectIfInsufficientAmount,

      );

  factory InstallmentsSettingsModel.fromJson(Map<String, dynamic> json) => InstallmentsSettingsModel(
    enableInstallments: json["enable_installments"],
    firstPaymentPercentage: json["first_payment_percentage"]?.toDouble(),
    minimumPaymentPercentage: json["minimum_payment_percentage"]?.toDouble(),
    paymentIntervalDays: json["payment_interval_days"],
    maxDurationDays: json["max_duration_days"],
    enforceAmountLimit: json["enforce_amount_limit"],
    maxInstallmentAmount: json["max_installment_amount"],
    rejectIfInsufficientAmount: json["reject_if_insufficient_amount"],

  );


  Map<String, dynamic> toJson() => {
    "enable_installments": "${enableInstallments!?1:0}",
    "first_payment_percentage": firstPaymentPercentage.toString(),
    "minimum_payment_percentage": minimumPaymentPercentage.toString(),
    "payment_interval_days": paymentIntervalDays.toString(),
    "max_duration_days": maxDurationDays.toString(),
    "enforce_amount_limit": "${enforceAmountLimit!?1:0}",
    "max_installment_amount": maxInstallmentAmount.toString(),
    "reject_if_insufficient_amount": "${rejectIfInsufficientAmount!?1:0}",

  };
  @override
  // TODO: implement props
  List<Object?> get props => [
    enableInstallments,
    firstPaymentPercentage,
    minimumPaymentPercentage,
    paymentIntervalDays,
     maxDurationDays,
     enforceAmountLimit,
   maxInstallmentAmount,
     rejectIfInsufficientAmount,
    ];
}
