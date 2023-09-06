// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/topup_controller.dart';

class TopupView extends GetView<TopupController> {
  const TopupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupController>(
      init: TopupController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Top Up'),
            actions: [
              CustomBalanceWidget(balance: controller.topUpBalance.value),
            ],
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              child: controller.topUpBalance.value <= 0
                  ? ShowZeroBalance(
                      onPressed: () => Get.toNamed(
                        controller.isIDVerified.value
                            ? '/add-balance'
                            : '/id-verification',
                      ),
                    )
                  : Column(),
            ),
          ),
        );
      },
    );
  }
}

class ShowZeroBalance extends StatelessWidget {
  const ShowZeroBalance({Key? key, required this.onPressed}) : super(key: key);
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.all(24),
      padding: REdgeInsets.fromLTRB(44, 16, 44, 24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AcnooAppColors.kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 2.5,
            spreadRadius: 0.5,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            IconlyBold.info_circle,
            size: 80.spMax,
            color: AcnooAppColors.k05,
          ),
          RSizedBox.vertical(24),
          Text(
            'You have no balance',
            style: AcnooTextStyle.kHeadingText
                .copyWith(fontWeight: FontWeight.w500),
          ),
          RSizedBox.vertical(34),
          RSizedBox(
            width: 186,
            height: 48,
            child: TextButton(
              onPressed: onPressed,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Add Balance'),
            ),
          )
        ],
      ),
    );
  }
}
