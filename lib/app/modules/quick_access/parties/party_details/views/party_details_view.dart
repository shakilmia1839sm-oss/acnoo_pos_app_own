// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/party_details_controller.dart';
import '../widgets/transaction_info.dart';

class PartyDetailsView extends GetView<PartyDetailsController> {
  const PartyDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Party Details'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(FeatherIcons.edit2),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(MdiIcons.trashCanOutline),
          ),
        ],
      ),

      //Action Button
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () => Get.toNamed(
            '/ledger-details',
            arguments: {'customer': controller.customer},
          ),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('View Ledger'),
        ),
      ),

      body: AcnooScaffoldContainer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: REdgeInsets.fromLTRB(24, 28, 24, 31 - 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: AcnooInitialsAvatar(
                          fullName: controller.customer.fullName,
                          size: 100.spMax),
                    ),
                    RSizedBox(height: 12),

                    //Name & Phone number
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Text(
                            "${controller.customer.fullName} (${controller.customer.role})",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 17.sp,
                            ),
                          ),
                          Text(
                            controller.customer.phoneNumber ?? '',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax, color: AcnooAppColors.k03),
                          )
                        ],
                      ),
                    ),
                    RSizedBox(height: 12 * 2),
                    //CTA Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Container(
                            height: 78.h,
                            width: 110.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(5),
                              color: AcnooAppColors.kbg,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  FeatherIcons.phone,
                                  size: 36.sp,
                                ),
                                RSizedBox(height: 6),
                                Text(
                                  'Call',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k02),
                                )
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          child: Container(
                            height: 78.h,
                            width: 110.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(5),
                                color: AcnooAppColors.kbg),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  MdiIcons.messageTextOutline,
                                  size: 36.sp,
                                ),
                                RSizedBox(height: 6),
                                Text(
                                  'Message',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k02),
                                )
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          child: Container(
                            height: 78.h,
                            width: 110.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(5),
                                color: AcnooAppColors.kbg),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.email_outlined,
                                  size: 36.sp,
                                ),
                                RSizedBox(height: 6),
                                Text(
                                  'Email',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k02),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    RSizedBox(height: 12 * 2),

                    //Details
                    Text(
                      'Details',
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    RSizedBox(height: 8),
                    AcnooInfoRow(
                        title: 'Name', value: controller.customer.fullName),
                    AcnooInfoRow(
                        title: 'Phone Number',
                        value: controller.customer.phoneNumber ?? ''),
                    AcnooInfoRow(title: 'Address', value: 'N/A'),
                    AcnooInfoRow(
                      title: 'Reward Point',
                      value: '500',
                      valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax, color: AcnooAppColors.k05),
                    ),
                    RSizedBox(height: 6),

                    //Recent Transaction
                    Text(
                      'Recent Transactions',
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              //Recent Transaction
              ...List.generate(
                3,
                (index) => TransactionInfoWidget(
                  status: index % 2 != 0 ? 'Paid' : 'Unpaid',
                  customerName: controller.customer.fullName,
                  dateTime: DateTime.now(),
                  totalAmount: 2000,
                  paidAmount: 1500,
                  dueAmount: 500,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
