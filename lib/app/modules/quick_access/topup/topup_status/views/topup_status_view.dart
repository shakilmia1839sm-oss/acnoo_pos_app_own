import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../controllers/topup_status_controller.dart';

class TopupStatusView extends GetView<TopupStatusController> {
  const TopupStatusView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => Get.offAllNamed('/home'),
            icon: Icon(Icons.close),
          ),
        ],
      ),
      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          padding: REdgeInsets.fromLTRB(24, 32, 24, 0),
          child: Column(
            children: [
              //Status Image
              Container(
                height: 158.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/acnoo_assets/topup_success.png',
                    ),
                  ),
                ),
              ),
              RSizedBox.vertical(14),

              //Transaction Status
              Text.rich(
                TextSpan(
                  text: 'Your Top Up is ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 20.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: 'Successful',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 20.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k09,
                      ),
                    ),
                  ],
                ),
              ),
              RSizedBox.vertical(32),

              //Customer info
              DecoratedBox(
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
                child: ListTile(
                  leading: AcnooInitialsAvatar(fullName: 'Shaidul Islam'),
                  title: Text(
                    'Shaidul Islam',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text('01655671614'),
                ),
              ),
              RSizedBox.vertical(16),

              //Transaction Summary
              Container(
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
                    Padding(
                      padding:
                          REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Date & Time',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                DateFormat('dd/mm/yyyy-hh:mm').format(
                                  DateTime.now(),
                                ),
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          Center(
                            child: Container(
                              height: 43.h,
                              width: 1.5,
                              color: AcnooAppColors.kLine,
                            ),
                          ),
                          RSizedBox.horizontal(35),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Transaction ID',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                'A235N21464',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding:
                          REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.symmetric(
                          horizontal: BorderSide(color: AcnooAppColors.kLine),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Recharge',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                '৳${controller.rechargeAmount}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '+ No Charge',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 13.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Center(
                            child: Container(
                              height: 43.h,
                              width: 1.5,
                              color: AcnooAppColors.kLine,
                            ),
                          ),
                          RSizedBox.horizontal(35),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'New Balnace',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                '৳${controller.newTopUpBalance}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Type',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                '${controller.topUpType}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                          Spacer(),
                          Center(
                            child: Container(
                              height: 43.h,
                              width: 1.5,
                              color: AcnooAppColors.kLine,
                            ),
                          ),
                          RSizedBox.horizontal(35),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Mobile Operator',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Text(
                                '${controller.operator.key}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              RSizedBox.vertical(40),
              TextButton(
                onPressed: () => Get.offAllNamed('/home'),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Back to Home'),
                    RSizedBox.horizontal(10),
                    Icon(
                      UniconsLine.arrow_right,
                      size: 24.spMax,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
