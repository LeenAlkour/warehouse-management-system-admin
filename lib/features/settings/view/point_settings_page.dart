import 'package:admin/features/settings/points_settings/point_settings_model.dart';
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

import '../points_settings/bloc/show_points_settings/point_settings_bloc.dart';
import '../points_settings/bloc/show_points_settings/point_settings_event.dart';
import '../points_settings/bloc/show_points_settings/point_settings_state.dart';

class PointSettingsPage extends StatefulWidget {
  const PointSettingsPage({super.key});

  @override
  State<PointSettingsPage> createState() =>
      _PointSettingsPageState();
}

class _PointSettingsPageState extends State<PointSettingsPage> {
  bool isEditPoint = false;
  PointSettingsModel? _initialPointSettings;
  PointSettingsModel? _currentPointSettings;
  bool _settingsInitialized = false;
  @override
  void initState() {
    BlocProvider.of<PointSettingsBloc>(context).add(GetPointSettingsEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BorderWithName(
          edit: !isEditPoint,
          onPressed: () {
            setState(() {
              isEditPoint = true;
            });
          },
          name: 'اعدادات النقاط',
          child:
          BlocBuilder<PointSettingsBloc, PointSettingsState>(
            builder: (BuildContext context, state) {
              if (state is PointSettingsLoadingState) {
                return const Center(child: Padding(
                  padding: EdgeInsets.all(18.0),
                  child: CircularProgressIndicator(),
                ));
              } else if (state is PointSettingsLoadedState) {
                if (!_settingsInitialized) {
                  _initialPointSettings = state.item;
                  _currentPointSettings = state.item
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
                              "قيمة الليرة السورية لكل نقطة ",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),

                          IncDecNumWidget(
                            edit: isEditPoint,
                            initialValue:
                            _currentPointSettings!.syLiraPerPoint!,
                            onChanged: (val) {
                              setState(() {
                                _currentPointSettings = _currentPointSettings
                                    ?.copyWith(syLiraPerPoint: val);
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
                              "عدد النقاط لكل حد فاتورة ",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),

                          IncDecNumWidget(
                            edit: isEditPoint,
                            initialValue:
                            _currentPointSettings!.pointsPerThreshold!,
                            onChanged: (val) {
                              setState(() {
                                _currentPointSettings = _currentPointSettings
                                    ?.copyWith(pointsPerThreshold: val);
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
                              "مبلغ الحد الأدنى للفواتير",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),

                          IncDecNumWidget(
                            edit: isEditPoint,
                            initialValue: _currentPointSettings!
                                .invoiceThresholdAmount!,
                            onChanged: (val) {
                              setState(() {
                                _currentPointSettings = _currentPointSettings
                                    ?.copyWith(invoiceThresholdAmount: val);
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                  ],
                );
              } else if (state is ErrorPointSettingsState) {
                return Center(child: Text('خطأ: ${state.message}'));
              } else {
                return const Center(child: Text('لا يوجد بيانات'));
              }
            },
          ),
        ),
        ResponsiveSizedBox(heightPercent: 0.02),

        if (isEditPoint)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    context.read<PointSettingsBloc>().add(
                      UpdatePointSettingsEvent(
                        pointSettings: _currentPointSettings!,
                      ),
                    );

                    _initialPointSettings = _currentPointSettings;


                    isEditPoint = false;
                  });
                },
                text: 'حفظ التغييرات',
                color: colorApp,
              ),
              ResponsiveSizedBox(widthPercent: 0.01),
              CustomElevatedButton(
                onPressed: () {
                  setState(() {

                    _currentPointSettings = _initialPointSettings;

                    isEditPoint = false;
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
