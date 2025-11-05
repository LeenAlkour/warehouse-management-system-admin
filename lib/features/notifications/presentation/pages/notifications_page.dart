import 'package:admin/core/strings/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/notification_entity.dart';
import '../bloc/notification_bloc.dart';
import '../bloc/notification_event.dart';
import '../bloc/notification_state.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}
class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    context.read<NotificationBloc>().add(LoadNotifications());

    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Directionality(textDirection: TextDirection.rtl,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("الاشعارات ",style: TextStyle(color: colorApp,fontSize: 18),),
        ),
          Divider(),
          Expanded(
            child: BlocBuilder<NotificationBloc, NotificationState>(
              builder: (context, state) {
                if (state.status == NotificationStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.status == NotificationStatus.failure) {
                  return Center(child: Text(state.errorMessage ?? 'حدث خطأ'));
                } else if (state.notifications.isEmpty) {
                  return const Center(child: Text('لا توجد إشعارات'));
                }

                return ListView.builder(
                  itemCount: state.notifications.length,
                  itemBuilder: (context, index) {
                    final notification = state.notifications[index];
                    return NotificationItem(
                      notification: notification,
                      onTap: () {
                        // Mark as read when tapped
                        context.read<NotificationBloc>().add(
                          MarkNotificationAsReadEvent(notification.id),
                        );

                        // Navigate to the appropriate screen
                        _navigateToScreen(context, notification);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToScreen(BuildContext context, NotificationEntity notification) {
    final screen = notification.data.screen;
    final orderId = notification.data.orderId;

    switch (screen) {
      case 'PendingOrders':
        Navigator.pushNamed(
          context,
          '/pending-orders',

        );
        break;
    // Add more cases for other view
      default:
      // Default action or show a message
        break;
    }
  }
}

class NotificationItem extends StatelessWidget {
  final NotificationEntity notification;
  final VoidCallback onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          ListTile(
            title: Text(notification.title),
            subtitle: Text(notification.body),

            onTap: onTap,
          ),
          Divider()
        ],
      ),
    );
  }
}