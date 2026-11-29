import 'package:alshifa/features/notifications/presentation/pages/widgets/notification_view.dart';
import 'package:flutter/material.dart';


class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: NotificationsView()),
    );
  }
}