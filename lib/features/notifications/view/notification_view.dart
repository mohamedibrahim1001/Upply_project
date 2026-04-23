import 'package:flutter/material.dart';
import 'package:upply_app/core/constants/app_colors.dart';
import 'package:upply_app/features/notifications/widget/notifications_card.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/shared/custom_appbar_main.dart';
import 'package:upply_app/shared/custom_text.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  final int itemCount = 10;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary2,

      appBar: CustomAppbar(
        text: 'Notifications',
        onTap: () {
          Navigator.pop(context);
        },
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: itemCount,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: 8,
                    top: index == 0 ? 20 : 0,
                    left: 15,
                    right: 15,
                  ),
                  child: NotificationsCard(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
