import 'package:admin/core/strings/colors.dart';
import 'package:admin/core/widgets/responsive_padding.dart';
import 'package:admin/core/widgets/responsive_sized_box.dart';
import 'package:admin/features/settings/orders_settings/bloc/show_orders_settings/orders_settings_bloc.dart';
import 'package:admin/features/settings/orders_settings/bloc/show_orders_settings/orders_settings_event.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custon_elevated_button.dart';
import '../../auth/presentation/pages/register_screen.dart';
import '../../../injection_container.dart' as di;
import '../../item/presentation/widgets/border_with_name.dart';
import '../../item/presentation/widgets/switch_widget.dart';
import 'installments_settings_page.dart';
import '../orders_settings/bloc/show_orders_settings/orders_settings_state.dart';
import '../orders_settings/order_settings_model.dart';
import 'order_settings_page.dart';
import '../points_settings/bloc/show_points_settings/point_settings_bloc.dart';
import '../points_settings/bloc/show_points_settings/point_settings_event.dart';
import '../points_settings/bloc/show_points_settings/point_settings_state.dart';
import 'point_settings_page.dart';
import '../points_settings/point_settings_model.dart';
import 'inc_dec/inc_dec_bloc.dart';
import 'inc_dec/inc_dec_num_widget.dart';


class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      leading: PopupMenuButton(
      icon: Icon(Icons.menu, color: colorApp, size: 30),
      itemBuilder: (context) => [
        PopupMenuItem(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Text("انشاء حساب امين مستودع"),
          ),
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return RegisterScreen();
              },
            );
          },
        ),

      ],
    ) ,actions:  [


    ],),
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: Alignment.centerRight,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              children: [
                PointSettingsPage(),
                //////////////////////////////////////////////////order
                OrdersSettingsPage(),
                /////////////////////////////////////////////////////////////////////////////////////////////
                InstallmentsSettingsPage(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
