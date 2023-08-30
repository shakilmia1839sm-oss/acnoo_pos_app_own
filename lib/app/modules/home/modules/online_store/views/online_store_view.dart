import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/online_store_controller.dart';

class OnlineStoreView extends GetView<OnlineStoreController> {
  const OnlineStoreView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnlineStoreController>(
      init: OnlineStoreController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: SizedBox(),
            leadingWidth: 24.w,
            title: Text('Online Store'),
          ),
          body: AcnooScaffoldContainer(
            child: !controller.hasStore.value ? EmptyOnlineStore() : Column(),
          ),
        );
      },
    );
  }
}

class EmptyOnlineStore extends StatelessWidget {
  const EmptyOnlineStore({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 200.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    'assets/images/acnoo_assets/empty_online_store.png'),
              ),
            ),
          ),
          RSizedBox.vertical(24),
          InkWell(
            onTap: () => Get.toNamed('/add-new-store'),
            child: Container(
              height: 48.h,
              width: 182.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AcnooAppColors.kPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '+ Create Store',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  color: AcnooAppColors.kWhite,
                  fontSize: 18.spMax,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
