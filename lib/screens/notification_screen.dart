import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isaac_mobprog/widgets/notification.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: [
          NotificationWidget(
            description: 'You got an award!',
            post: 'Rebellions are build on hope!',
            name: 'Mon Mothma',
          ), // NotificationWidget
          Divider(),
          NotificationWidget(
            description: 'Anna Kin has posted a new photo!',
            post: "This could be us but you're with him!",
            name: 'Anna Kin',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
          NotificationWidget(
            description: 'Someone liked your photo!',
            post: "Me and my friends!",
            name: 'Someone',
          ),
          Divider(),
        ],
      ), // Column
    );
    // Container
  }
}
