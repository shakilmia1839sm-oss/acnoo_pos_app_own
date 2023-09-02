import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Notifications'), actions: [
          PopupMenuButton(
            color: AcnooAppColors.kWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8.r)),
            ),
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  onTap: () => Future.delayed(
                    Duration(milliseconds: 0),
                    () => Get.dialog(MuteNotiPopup(),
                        arguments: controller.dontDisturb),
                  ),
                  child: Text(
                    'Mute Notification',
                    style: AcnooTextStyle.kSubtitleText,
                  ),
                ),
                PopupMenuItem(
                  child: Text(
                    'Clear All',
                    style: AcnooTextStyle.kSubtitleText,
                  ),
                ),
              ];
            },
          )
        ]),
        body: AcnooScaffoldContainer(
            child: ListView.builder(
          padding: REdgeInsets.fromLTRB(24, 16, 24, 0),
          itemCount: controller.notificationList.length,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(bottom: 15),
            child: InkWell(
              onTap: () => Get.dialog(NotificationDetailsPopup(),
                  arguments: controller.notificationList[index]),
              child: Container(
                padding: REdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            color: AcnooAppColors.k03.withOpacity(0.2)))),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon
                    Container(
                      padding: REdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: controller.notificationList[index].title
                                .contains("alarm")
                            ? AcnooAppColors.k05.withOpacity(0.2)
                            : AcnooAppColors.k07.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        controller.notificationList[index].title
                                .contains("alarm")
                            ? Icons.alarm
                            : FeatherIcons.bell,
                        size: 15.sp,
                        color: controller.notificationList[index].title
                                .contains("alarm")
                            ? AcnooAppColors.k05
                            : AcnooAppColors.k07,
                      ),
                    ),
                    SizedBox(width: 12.w),

                    // Notification Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.notificationList[index].title,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w600,
                                  color: AcnooAppColors.k02,
                                ),
                              ),
                              Text(
                                controller.notificationList[index].date,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.sp, color: AcnooAppColors.k03),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          SizedBox(
                            width: ScreenUtil().screenWidth * 0.74,
                            child: Text(
                              controller.notificationList[index].description,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 12.sp,
                                color: AcnooAppColors.k03,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )));
  }
}

//NotificationDetailsPopup
class NotificationDetailsPopup extends StatelessWidget {
  const NotificationDetailsPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final notification = Get.arguments;
    return Dialog(
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            //Heading
            Container(
              padding: REdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: AcnooAppColors.k03.withOpacity(0.2)))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('View Notification',
                      style: AcnooTextStyle.kHeadingText.copyWith(
                          fontSize: 16.sp, color: AcnooAppColors.k02)),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: CircleAvatar(
                        radius: 16.sp,
                        backgroundColor: AcnooAppColors.kbg2,
                        foregroundColor: AcnooAppColors.k02,
                        child: Icon(Icons.close, size: 20.sp)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 13.sp),

            //Notification Content
            Text(
              notification.title,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
            ),
            Text(
              notification.description,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
            )
          ],
        ),
      ),
    );
  }
}

//MuteNotificationPopup
class MuteNotiPopup extends StatelessWidget {
  const MuteNotiPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final dontDisturb = Get.arguments;
    return Dialog(
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.fromLTRB(16, 20, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
                alignment: Alignment.topRight,
                child: InkResponse(
                    onTap: () => Get.close(1),
                    child: Icon(MdiIcons.closeCircleOutline,
                        size: 24.sp, color: AcnooAppColors.k03))),
            Container(
                height: 100.h,
                width: 100.h,
                decoration: BoxDecoration(
                    color: const Color(0xff567DF4).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6)),
                child: Icon(FeatherIcons.bell,
                    size: 58.sp, color: const Color(0xff567DF4))),
            RSizedBox(height: 32),
            Text('Do not disturb',
                style: AcnooTextStyle.kHeadingText.copyWith(
                    fontSize: 20.sp, color: AcnooAppColors.kMenuTitle)),
            RSizedBox(height: 10),
            RSizedBox(
                width: ScreenUtil().screenWidth * 0.75,
                child: Text(
                    'Lorem ipsum dolor sit amet, consectetur elit. Interdum cons.',
                    textAlign: TextAlign.center,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 12.sp, color: AcnooAppColors.k03))),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(dontDisturb.value ? 'On' : 'Off',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
                Obx(() => AcnooSwitch.medium(
                    value: dontDisturb.value,
                    onChanged: (value) => dontDisturb.value = value)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
