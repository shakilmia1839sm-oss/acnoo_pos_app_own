import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/buy_sms_controller.dart';

class BuySmsView extends GetView<BuySmsController> {
  const BuySmsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 135.w,
        leading: Row(
          children: [
            IconButton(
                onPressed: () => Get.back(), icon: Icon(Icons.arrow_back)),
            Text(
              'SMS',
              style: AcnooTextStyle.kHeadingText.copyWith(fontSize: 18.sp),
            )
          ],
        ),
        actions: [
          Row(
            children: [
              Container(
                height: 35.h,
                width: 111.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AcnooAppColors.kWhite.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(55),
                  border: Border.all(color: AcnooAppColors.kWhite),
                ),
                child: Text(
                  'SMS Left: 5',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.sp,
                    color: AcnooAppColors.kWhite,
                  ),
                ),
              ),
              ConstrainedBox(constraints: BoxConstraints(minWidth: 55.w)),
              Center(
                child: InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: REdgeInsets.only(right: 24),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(child: Icon(Icons.history, size: 20.sp)),
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Get.toNamed('/sms-history'),
                            text: " History",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.sp,
                              color: AcnooAppColors.kWhite,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: TextButton(
          onPressed: () => Get.toNamed('/confirm-payment'),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: const Text('Continue'),
        ),
      ),
      body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Your message remains",
                      style: AcnooTextStyle.kHeadingText
                          .copyWith(fontSize: 18.sp)),
                  Text('5',
                      style:
                          AcnooTextStyle.kHeadingText.copyWith(fontSize: 18.sp))
                ],
              ),
              RSizedBox(height: 16),
              ...List.generate(
                controller.smsOffers.length,
                (index) => Padding(
                  padding: REdgeInsets.only(bottom: 16),
                  child: Obx(
                    () => InkWell(
                      onTap: () => controller.selectedOffer.value = index,
                      child: Container(
                        padding: REdgeInsets.fromLTRB(16, 10, 20, 10),
                        decoration: BoxDecoration(
                          color: controller.selectedOffer == index
                              ? AcnooAppColors.kbg
                              : AcnooAppColors.kWhite,
                          border: Border.all(
                              color: controller.selectedOffer == index
                                  ? AcnooAppColors.kPrimary
                                  : AcnooAppColors.kLine),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Row(
                              children: [
                                Text.rich(
                                  TextSpan(
                                    text: controller.smsOffers[index].smsCount
                                        .toString(),
                                    style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 22.sp,
                                      color: AcnooAppColors.kPrimary,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '\nSMS',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          letterSpacing: 4,
                                          fontSize: 14.sp,
                                          color: AcnooAppColors.kPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Container(
                                  height: 48.h,
                                  width: 1,
                                  color: AcnooAppColors.k03.withOpacity(0.2),
                                ),
                              ],
                            ),
                            SizedBox(width: 16.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '৳${controller.smsOffers[index].discountPrice ?? controller.smsOffers[index].regularPrice}',
                                      style:
                                          AcnooTextStyle.kHeadingText.copyWith(
                                        fontSize: 16.sp,
                                        color: AcnooAppColors.k02,
                                      ),
                                    ),
                                    SizedBox(width: 7.w),
                                    Text(
                                      controller.smsOffers[index]
                                                  .discountPrice !=
                                              null
                                          ? '৳${controller.smsOffers[index].regularPrice}'
                                          : '',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 12.sp,
                                        color: AcnooAppColors.k03,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    if (controller
                                            .smsOffers[index].discountPrice !=
                                        null)
                                      Container(
                                        padding: REdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 1.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AcnooAppColors.k05,
                                          borderRadius:
                                              BorderRadius.circular(30),
                                        ),
                                        child: Text(
                                          '25% OFF',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 12.sp,
                                            color: AcnooAppColors.kWhite,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                Text(
                                  'Per sms ${controller.smsOffers[index].perSMSCost} Taka  only',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 13.sp,
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Icon(
                              UniconsLine.angle_right,
                              color: AcnooAppColors.k03,
                              size: 24.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Text('Select Payment Method',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(fontSize: 18.sp, color: AcnooAppColors.k02)),
              RSizedBox(height: 16),
              ...List.generate(controller.paymentOptions.length, (index) {
                return Padding(
                  padding: REdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: () => controller.selectedMethod.value =
                        controller.paymentOptions[index],
                    child: Container(
                      padding: REdgeInsets.fromLTRB(8, 0, 16, 0),
                      decoration: BoxDecoration(
                        color: AcnooAppColors.kWhite,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: AcnooAppColors.kPrimary),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 44.h,
                                width: 44.h,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: AssetImage(controller
                                        .paymentOptions[index].imageUrl),
                                  ),
                                ),
                              ),
                              SizedBox(width: 14.w),
                              Text(
                                controller.paymentOptions[index].title,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 15.sp,
                                  color: AcnooAppColors.k02,
                                ),
                              ),
                            ],
                          ),
                          Obx(
                            () => Radio(
                              value: controller.paymentOptions[index],
                              groupValue: controller.selectedMethod.value,
                              onChanged: (value) {
                                controller.selectedMethod.value = value!;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              })
            ],
          ),
        ),
      )),
    );
  }
}
