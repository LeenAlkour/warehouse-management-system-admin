import 'package:admin/features/notifications/presentation/bloc/notification_event.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/customer/customer_model.dart';
import 'features/chart/top_moving_report/bloc/top_moving_report_bloc.dart';
import 'features/chart/top_moving_report/bloc/top_moving_report_event.dart';
import 'features/chart/top_moving_report/top_moving_report_screen.dart';
import 'features/notifications/presentation/bloc/notification_bloc.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_bloc.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_event.dart';
import 'features/notifications/presentation/bloc/notification_count/notification_counter_state.dart';
import 'features/notifications/presentation/pages/notifications_page.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
@override
  void initState() {

    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerScrimColor: Colors.transparent,

      appBar: AppBar(
        backgroundColor: Colors.transparent,


        leading: Row(
          children: [
            Expanded(
              child: Builder(
                builder: (context) => IconButton(
                  icon: Stack(
                    children: [
                      Icon(
                        Icons.notifications_none_rounded,
                        color: Colors.black,size: 30,
                      ),
      BlocBuilder<CounterNotificationBloc, CounterNotificationState>(
        builder: (context, state) {
          return state.count!=0?
          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.red,
            ),
            child: Center(child: Text("${state.count}",style: TextStyle(fontSize: 10,color: Colors.white),)),
          ):SizedBox();
        },
      ),

                    ],
                  ),
                  onPressed: (){ Scaffold.of(context).openDrawer();
                  context.read<CounterNotificationBloc>().add(ResetNotification() );},
                  tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                ),
              ),
            ),Expanded(
              child: IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  context.read<WarehouseBloc>().add(FetchWarehouseData());
                },
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        width: MediaQuery.of(context).size.width * 0.25,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: NotificationsPage(),
        ),
      ),
      body:
      WarehouseScreen(),
    );
  }
}
