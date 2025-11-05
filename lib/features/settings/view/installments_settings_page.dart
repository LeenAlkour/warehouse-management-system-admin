import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/strings/colors.dart';
import '../../../core/widgets/custon_elevated_button.dart';
import '../../../core/widgets/responsive_padding.dart';
import '../../../core/widgets/responsive_sized_box.dart';
import '../../item/presentation/widgets/border_with_name.dart';
import '../../item/presentation/widgets/switch_widget.dart';
import 'inc_dec/inc_dec_num_widget.dart';
import '../installments_settings/bloc/installments_settings_bloc.dart';
import '../installments_settings/bloc/installments_settings_event.dart';
import '../installments_settings/bloc/installments_settings_state.dart';
import '../installments_settings/installments_settings_model.dart';

class InstallmentsSettingsPage extends StatefulWidget {
  const InstallmentsSettingsPage({super.key});

  @override
  State<InstallmentsSettingsPage> createState() =>
      _InstallmentsSettingsPageState();
}

class _InstallmentsSettingsPageState extends State<InstallmentsSettingsPage> {
  bool isEditInstallments = false;
  bool isInstallments = false;

  InstallmentsSettingsModel? _initialInstallmentsSettings;
  InstallmentsSettingsModel? _currentInstallmentsSettings;
  bool _settingsInitialized = false;
  @override
  void initState() {
    BlocProvider.of<InstallmentsSettingsBloc>(
      context,
    ).add(GetInstallmentsSettingsEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BorderWithName(
          edit: !isEditInstallments,
          onPressed: () {
            setState(() {
              isEditInstallments = true;
            });
          },
          name: 'اعدادات التقسيط',
          child:
              BlocBuilder<InstallmentsSettingsBloc, InstallmentsSettingsState>(
                builder: (BuildContext context, state) {
                  if (state is InstallmentsSettingsLoadingState) {
                    return const Center(child: Padding(
                      padding: EdgeInsets.all(18.0),
                      child: CircularProgressIndicator(),
                    ));
                  } else if (state is InstallmentsSettingsLoadedState) {
                    if (!_settingsInitialized) {
                      _initialInstallmentsSettings = state.installmentsSettingsModel;
                      _currentInstallmentsSettings = state.installmentsSettingsModel
                          .copyWith();
                      _settingsInitialized = true;
                    }
                    return Column(
                      children: [
                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "تفعيل ميزة التقسيط",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),
                              SwitchWidget(
                                value:
                                    _currentInstallmentsSettings?.enableInstallments ??
                                    false,
                                onChanged: (val) {
                                  if (isEditInstallments) {
                                    setState(() {
                                      _currentInstallmentsSettings =
                                          _currentInstallmentsSettings?.copyWith(
                                            enableInstallments: val,
                                          );
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        if(_currentInstallmentsSettings?.enableInstallments ??
                            true)...[
                        Divider(),
                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "وضع حد مبلغ لقبول التقسيط",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),
                              SwitchWidget(
                                value:
                                    _currentInstallmentsSettings?.enforceAmountLimit ??
                                    false,
                                onChanged: (val) {
                                  if (isEditInstallments) {
                                    setState(() {
                                      _currentInstallmentsSettings =
                                          _currentInstallmentsSettings?.copyWith(
                                            enforceAmountLimit: val,
                                          );
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(),
                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "رفض تلقائي لعدم تحقيق حد الفاتورة و مراجعة الطلب",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),
                              SwitchWidget(
                                value:
                                    _currentInstallmentsSettings
                                        ?.rejectIfInsufficientAmount ??
                                    false,
                                onChanged: (val) {
                                  if (isEditInstallments) {
                                    setState(() {
                                      _currentInstallmentsSettings =
                                          _currentInstallmentsSettings?.copyWith(
                                            rejectIfInsufficientAmount: val,
                                          );
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),


                        Divider(),

                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "نسبة اول دفعة",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),

                              IncDecNumWidget(
                                edit: isEditInstallments,
                                initialValue: _currentInstallmentsSettings!
                                    .firstPaymentPercentage!,
                                onChanged: (val) {
                              setState(() {
                                _currentInstallmentsSettings = _currentInstallmentsSettings
                                    ?.copyWith(firstPaymentPercentage: val);
                              });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(),

                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "اصغر حد للدفعة ",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),

                              IncDecNumWidget(
                                edit: isEditInstallments,
                                initialValue: _currentInstallmentsSettings!
                                    .minimumPaymentPercentage!,
                                onChanged: (val) {
                                 setState(() {
                                   _currentInstallmentsSettings = _currentInstallmentsSettings
                                       ?.copyWith(minimumPaymentPercentage: val);
                                 });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(),

                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "الفترة بين الدفعات ",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),

                              IncDecNumWidget(
                                edit: isEditInstallments,
                                initialValue:
                                    _currentInstallmentsSettings!.paymentIntervalDays!,
                                onChanged: (val) {
                                setState(() {
                                  _currentInstallmentsSettings = _currentInstallmentsSettings
                                      ?.copyWith(paymentIntervalDays: val);
                                });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(),

                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "اقصى مدة للتسديد ",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),

                              IncDecNumWidget(
                                edit: isEditInstallments,
                                initialValue:
                                    _currentInstallmentsSettings!.maxDurationDays!,
                                onChanged: (val) {
                           setState(() {
                             _currentInstallmentsSettings = _currentInstallmentsSettings
                                 ?.copyWith(maxDurationDays: val);
                           });
                                },
                              ),
                            ],
                          ),
                        ),
                        Divider(),

                        ResponsivePadding(
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "حد مبلغ الفاتورة لقبول التقسيط",
                                  style: TextStyle(fontSize: titleFontSize),
                                ),
                              ),

                              IncDecNumWidget(
                                edit: isEditInstallments,
                                initialValue: _currentInstallmentsSettings!
                                    .maxInstallmentAmount!,
                                onChanged: (val) {
                                  setState(() {
                                    _currentInstallmentsSettings = _currentInstallmentsSettings
                                        ?.copyWith(maxInstallmentAmount: val);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                       ]
                      ],
                    );
                  } else if (state is ErrorInstallmentsSettingsState) {
                    return Center(child: Text('خطأ: ${state.message}'));
                  } else {
                    return const Center(child: Text('لا يوجد بيانات'));
                  }
                },
              ),
        ),
        ResponsiveSizedBox(heightPercent: 0.02),

        if (isEditInstallments)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    context.read<InstallmentsSettingsBloc>().add(
                      UpdateInstallmentsSettingsEvent(
                        installmentsSettingsModel: _currentInstallmentsSettings!,
                      ),
                    );
                    print(
                      "$_initialInstallmentsSettings  ===============_initialOrderSettings",
                    );
                    _initialInstallmentsSettings = _currentInstallmentsSettings;
                    print(
                      "$_initialInstallmentsSettings  =============== بعد الاسناد _initialOrderSettings",
                    );

                    isEditInstallments = false;
                  });
                },
                text: 'حفظ التغييرات',
                color: colorApp,
              ),
              ResponsiveSizedBox(widthPercent: 0.01),
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    print("قبل الالغاء$_currentInstallmentsSettings");
                    _currentInstallmentsSettings = _initialInstallmentsSettings;
                    print("بعد الالغاء$_currentInstallmentsSettings");

                    isEditInstallments = false;
                  });
                },
                text: 'إالغاء',
                color: colorApp,
              ),
            ],
          ),
        ResponsiveSizedBox(heightPercent: 0.02),
      ],
    );
  }
}
