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
import '../orders_settings/bloc/show_orders_settings/orders_settings_bloc.dart';
import '../orders_settings/bloc/show_orders_settings/orders_settings_event.dart';
import '../orders_settings/bloc/show_orders_settings/orders_settings_state.dart';
import '../orders_settings/order_settings_model.dart';

class OrdersSettingsPage extends StatefulWidget {
  const OrdersSettingsPage({super.key});

  @override
  State<OrdersSettingsPage> createState() =>
      _OrdersSettingsPageState();
}

class _OrdersSettingsPageState extends State<OrdersSettingsPage> {
  bool isEditOrder = false;
  OrderSettingsModel? _initialOrderSettings;
  OrderSettingsModel? _currentOrderSettings;
  bool _settingsInitialized = false;

  @override
  void initState() {
    BlocProvider.of<OrdersSettingsBloc>(
      context,
    ).add(GetOrdersSettingsEvent());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BorderWithName(
          edit: !isEditOrder,
          onPressed: () {
            setState(() {
              isEditOrder = true;
            });
          },
          name: 'اعدادات الطلبيات',
          child:
          BlocBuilder<OrdersSettingsBloc, OrdersSettingsState>(
            builder: (BuildContext context, state) {
              if (state is OrdersSettingsLoadingState) {
                return const Center(child: Padding(
                  padding: EdgeInsets.all(18.0),
                  child: CircularProgressIndicator(),
                ));
              } else if (state is OrdersSettingsLoadedState) {
                if (!_settingsInitialized) {
                  _initialOrderSettings = state.orders;
                  _currentOrderSettings = state.orders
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
                              "الإلغاء التلقائي للطلبات المتأخرة",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),
                          SwitchWidget(
                            value:
                            _currentOrderSettings?.autoCancelDelayedOrders ??
                                false,
                            onChanged: (val) {
                              if (isEditOrder) {
                                setState(() {
                                  _currentOrderSettings =
                                      _currentOrderSettings?.copyWith(
                                        autoCancelDelayedOrders: val,
                                      );
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  if( _currentOrderSettings?.autoCancelDelayedOrders??true)...[
                    Divider(),
                    ResponsivePadding(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "عدد أيام التأخير المسموح بها",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),

                          IncDecNumWidget(
                            edit: isEditOrder,
                            initialValue:
                            _currentOrderSettings!.delayedDaysLimit!,
                            onChanged: (val) {
                              setState(() {
                                _currentOrderSettings = _currentOrderSettings
                                    ?.copyWith(delayedDaysLimit: val);
                              });
                            },
                          ),
                        ],
                      ),
                    ),],
                    Divider(),
                    ResponsivePadding(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "إرسال إشعار عند التأخير",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),
                          SwitchWidget(
                            value:
                            _currentOrderSettings?.notifyOnDelay ??
                                false,
                            onChanged: (val) {
                              if (isEditOrder) {
                                setState(() {
                                  _currentOrderSettings =
                                      _currentOrderSettings?.copyWith(
                                        notifyOnDelay: val,
                                      );
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    if(_currentOrderSettings?.notifyOnDelay ??
                        true)...[
                    Divider(),
                    ResponsivePadding(
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "عدد أيام التأخير المسموح بها ",
                              style: TextStyle(fontSize: titleFontSize),
                            ),
                          ),

                          IncDecNumWidget(
                            edit: isEditOrder,
                            initialValue:
                            _currentOrderSettings!.daysToSentNotification!,
                            onChanged: (val) {
                              setState(() {
                                _currentOrderSettings = _currentOrderSettings
                                    ?.copyWith(daysToSentNotification: val);
                              });
                            },
                          ),
                        ],
                      ),
                    ),]
                  ],
                );
              } else if (state is ErrorOrdersSettingsState) {
                return Center(child: Text('خطأ: ${state.message}'));
              } else {
                return const Center(child: Text('لا يوجد بيانات'));
              }
            },
          ),
        ),
        ResponsiveSizedBox(heightPercent: 0.02),

        if (isEditOrder)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    context.read<OrdersSettingsBloc>().add(
                      UpdateOrdersSettingsEvent(
                        orderSettingsModel: _currentOrderSettings!,
                      ),
                    );

                    _initialOrderSettings = _currentOrderSettings;


                    isEditOrder = false;
                  });
                },
                text: 'حفظ التغييرات',
                color: colorApp,
              ),
              ResponsiveSizedBox(widthPercent: 0.01),
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                      _currentOrderSettings = _initialOrderSettings;

                    isEditOrder = false;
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
