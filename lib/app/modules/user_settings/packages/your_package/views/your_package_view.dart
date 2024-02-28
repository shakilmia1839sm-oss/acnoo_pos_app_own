// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/common_widgets.dart';
import '../controllers/your_package_controller.dart';

class YourPackageView extends StatelessWidget {
  const YourPackageView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<YourPackageController>(
        init: YourPackageController(),
        builder: (controller) {
          return Scaffold(
            appBar: AppBar(title: Text('Your Package')),
            body: AcnooScaffoldContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Package Overview
                  Container(
                    padding: REdgeInsets.all(24),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AcnooAppColors.kLine),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Active Plan',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 20.spMax,
                            fontWeight: FontWeight.w500,
                            color: AcnooAppColors.k02,
                          ),
                        ),
                        RSizedBox.vertical(16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircularPercentIndicator(
                              radius: 132 / 2.10,
                              lineWidth: 16.w,
                              backgroundColor:
                                  AcnooAppColors.kPrimary.withOpacity(0.20),
                              percent: 0.55,
                              animation: true,
                              curve: Curves.easeInToLinear,
                              animationDuration: 750,
                              circularStrokeCap: CircularStrokeCap.round,
                              progressColor: AcnooAppColors.kPrimary,
                              center: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Days Left',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16.spMax,
                                      fontWeight: FontWeight.w500,
                                      color: AcnooAppColors.kParagraphColor,
                                    ),
                                  ),
                                  RSizedBox.vertical(4),
                                  Text(
                                    '250',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 20.spMax,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            RSizedBox.horizontal(20),
                            Padding(
                              padding: REdgeInsets.symmetric(vertical: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //Status Indicator Badge
                                  Container(
                                    padding: REdgeInsets.symmetric(
                                        horizontal: 16, vertical: 4),
                                    decoration: BoxDecoration(
                                      color:
                                          AcnooAppColors.k09.withOpacity(0.20),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Text(
                                      'Active',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 16.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.k09,
                                      ),
                                    ),
                                  ),
                                  RSizedBox.vertical(8),

                                  Text(
                                    'Standard Package',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16.spMax,
                                    ),
                                  ),
                                  RSizedBox.vertical(16),
                                  Text.rich(
                                    TextSpan(
                                      text: 'Use For :  ',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 16.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'Mobile',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 16.spMax,
                                            fontWeight: FontWeight.w500,
                                            color: AcnooAppColors.k05,
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // TODO: Enable for next version
                  /*
                //Purchase Banner with Button
                Container(
                  margin: REdgeInsets.all(24),
                  padding: REdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AcnooAppColors.kbg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Upgrade your  premium Plan by acnoo POS ',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 15.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.toNamed('/subscription', arguments: true),
                        child: Container(
                          padding:
                              REdgeInsets.symmetric(horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color: AcnooAppColors.kPrimary,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'Buy Now',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kWhite),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                //Purchase History
                Text(
                  'History',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 20.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ).paddingOnly(left: 24),
                Expanded(
                  child: ListView.builder(
                    padding: REdgeInsets.symmetric(horizontal: 20),
                    itemCount: 3,
                    itemBuilder: (context, index) => PackagePurchaseHistoryCard(
                      packageStatus: index == 0
                          ? PackageStatus.ongoing
                          : PackageStatus.expired,
                    ).paddingOnly(bottom: 8),
                  ),
                ),
                */
                ],
              ),
            ),
          );
        });
  }
}

class PackagePurchaseHistoryCard extends StatelessWidget {
  const PackagePurchaseHistoryCard({
    Key? key,
    required this.packageStatus,
  }) : super(key: key);
  final PackageStatus packageStatus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Standard Package',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '\$80.00',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.kPrimary,
                ),
              ),
            ],
          ),
          RSizedBox.vertical(4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '05 Jan 2022' +
                    "${packageStatus == PackageStatus.expired ? ' - Expired' : ''}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
              Text(
                'Mobile',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.k05,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum PackageStatus { ongoing, expired }
