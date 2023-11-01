import 'package:action_slider/action_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/confirm_payment_controller.dart';

class ConfirmPaymentView extends GetView<ConfirmPaymentController> {
  const ConfirmPaymentView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Your Payment')),
      bottomNavigationBar: Container(
        padding: REdgeInsets.all(20),
        color: AcnooAppColors.kWhite,
        child: ActionSlider.standard(
          height: 56.h,
          boxShadow: [],
          backgroundColor: AcnooAppColors.kPrimary,
          toggleColor: AcnooAppColors.kWhite,
          icon: Icon(UniconsLine.arrow_right, color: AcnooAppColors.kPrimary),
          child: Text('Swipe to Pay',
              style: AcnooTextStyle.kHeadingText
                  .copyWith(fontSize: 20.sp, color: AcnooAppColors.kWhite)),
          action: (controller) async {
            controller.loading();
            await Future.delayed(const Duration(milliseconds: 300));
            controller.success();

            // ignore: use_build_context_synchronously
            showDialog(
              context: context,
              builder: (popupContext) => Dialog(
                  insetPadding: REdgeInsets.all(20),
                  child: Padding(
                    padding: REdgeInsets.fromLTRB(16, 16, 16, 17),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                            alignment: Alignment.topRight,
                            child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: Icon(Icons.close, size: 24.sp))),
                        Container(
                          height: 80,
                          width: 80,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/acnoo_assets/warning.png'),
                            ),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          'Payment Pending',
                          style: AcnooTextStyle.kHeadingText.copyWith(
                              fontSize: 20.sp, color: AcnooAppColors.k02),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          'One of our admin will verify\nthe payment',
                          textAlign: TextAlign.center,
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.sp, color: AcnooAppColors.k03),
                        ),
                        SizedBox(height: 24.h),
                        Container(
                          padding: REdgeInsets.fromLTRB(16, 16, 16, 13),
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: AcnooAppColors.k03.withOpacity(0.3),
                              ),
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: AcnooAppColors.kPrimary,
                                    foregroundColor: AcnooAppColors.kWhite,
                                    child: Text('NP'),
                                  ),
                                  SizedBox(width: 16.w),
                                  Text(
                                    'Shaidul Islam',
                                    style: AcnooTextStyle.kHeadingText.copyWith(
                                        fontSize: 18.sp,
                                        color: AcnooAppColors.k02),
                                  ),
                                ],
                              ),
                              const Divider(),
                              Row(
                                children: [
                                  const Expanded(
                                      child: TileContainer(
                                          title: 'Date',
                                          content: '25 Jun 2023')),
                                  SizedBox(width: 10.w),
                                  const Expanded(
                                    child: TileContainer(
                                        title: 'Transaction id',
                                        content: 'M265CDF2'),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                children: [
                                  const Expanded(
                                      child: TileContainer(
                                          title: 'Amount', content: '৳150')),
                                  SizedBox(width: 10.w),
                                  const Expanded(
                                    child: TileContainer(
                                        title: 'Payment Method',
                                        content: 'bkash'),
                                  )
                                ],
                              ),
                              SizedBox(height: 10.h),
                              Row(
                                children: [
                                  const Expanded(
                                      child: TileContainer(
                                          title: 'SMS', content: '500')),
                                  SizedBox(width: 10.w),
                                  const Expanded(
                                    child: TileContainer(
                                        title: 'Phone Number',
                                        content: '01855671645'),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )),
            );
          },
        ),
      ),
      body: AcnooScaffoldContainer(
          child: Padding(
        padding: REdgeInsets.fromLTRB(20, 24, 20, 0),
        child: Column(
          children: [
            Container(
              padding: REdgeInsets.fromLTRB(16, 16, 16, 13),
              decoration: BoxDecoration(
                  border:
                      Border.all(color: AcnooAppColors.k03.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  Row(children: [
                    CircleAvatar(
                      backgroundColor: AcnooAppColors.kPrimary,
                      foregroundColor: AcnooAppColors.kWhite,
                      child: Text('NP'),
                    ),
                    SizedBox(width: 16.w),
                    Text(
                      'Shaidul Islam',
                      style: AcnooTextStyle.kHeadingText
                          .copyWith(fontSize: 18.sp, color: AcnooAppColors.k02),
                    ),
                  ]),
                  const Divider(),
                  Row(
                    children: [
                      Expanded(
                          child:
                              TileContainer(title: 'Amount', content: '৳150')),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: TileContainer(
                            title: 'Payment Method', content: 'bkash'),
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Expanded(
                          child: TileContainer(title: 'SMS', content: '500')),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: TileContainer(
                            title: 'Phone Number', content: '01855671645'),
                      )
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      const Expanded(
                        child: TileContainer(
                            title: 'Transaction id', content: 'M265CDF2'),
                      ),
                      SizedBox(width: 10.w),
                      const Expanded(
                          child: TileContainer(
                              title: 'Payer name', content: 'Riead'))
                    ],
                  ),
                  SizedBox(height: 10.h),
                  const TileContainer(
                      title: 'Description',
                      content:
                          'Lorem ipsum dolor sit amet consectetur. Id adipiscing tristique anteg.')
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
