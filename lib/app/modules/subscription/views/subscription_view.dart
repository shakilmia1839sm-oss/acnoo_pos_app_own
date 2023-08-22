import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../widgets/common_widgets.dart';
import '../../../widgets/constants.dart';
import '../controllers/subscription_controller.dart';
import '../data/subscription_data.dart';

class SubscriptionView extends GetView<SubscriptionController> {
  const SubscriptionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        automaticallyImplyLeading: !controller.fromSettings,
        centerTitle: false,
        title: Text('Purchase Premium Plan'),
        actions: [
          controller.fromSettings
              ? IconButton(
                  onPressed: () => Get.offAllNamed('/home'),
                  icon: Icon(Icons.close),
                )
              : SizedBox()
        ],
      ),

      //Buy Now Button
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
        child: TextButton(
          //TODO:Add Navigation to payment screen
          onPressed: () => Get.toNamed('/'),
          style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
              textStyle: MaterialStateProperty.all(
                  TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
          child: Text('Buy Now'),
        ),
      ),
      body: AcnooScaffoldContainer(
        child: Padding(
          padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
          child: ListView(
            physics: BouncingScrollPhysics(),
            children: [
              //Features and Description
              ...List.generate(
                controller.featureInfo.length,
                (index) => Container(
                  margin: REdgeInsets.only(bottom: 16),
                  padding: REdgeInsets.fromLTRB(6, 6, 16, 6),
                  decoration: BoxDecoration(
                      color: AcnooAppColors.kWhite,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                            color: AcnooAppColors.k03,
                            blurStyle: BlurStyle.outer,
                            blurRadius: 0.3),
                      ]),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //Icon and Title
                      Row(
                        children: [
                          Container(
                            height: 38.h,
                            width: 38.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(
                                    controller.featureInfo[index].icon),
                              ),
                            ),
                          ),
                          RSizedBox(width: 16),
                          Text(
                            controller.featureInfo[index].title,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.sp, color: AcnooAppColors.k02),
                          )
                        ],
                      ),
                      InkResponse(
                        onTap: () => controller.viewDetails(
                          index: index,
                          popupWidget: AcnooSubInfoPopup(),
                        ),
                        child: Icon(
                          FeatherIcons.alertCircle,
                          size: 20.sp,
                          color: AcnooAppColors.k03,
                        ),
                      )
                    ],
                  ),
                ),
              ),
              RSizedBox(height: 14),

              //Pricing
              Text('Our premium Plan',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(fontSize: 18.sp, color: AcnooAppColors.k02)),
              RSizedBox(height: 24),

              //Pricing Card
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  //1 Month Package
                  Container(
                    height: 114.h,
                    width: 115.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        border: Border.all(color: Color(0xffD8DDFF)),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('1 Month',
                            style: AcnooTextStyle.kSubtitleText
                                .copyWith(fontSize: 14.sp)),
                        RSizedBox(height: 12),
                        Text('\$350.00',
                            style: AcnooTextStyle.kHeadingText.copyWith(
                                fontSize: 20.sp,
                                color: AcnooAppColors.kPrimary))
                      ],
                    ),
                  ),

                  //Mobile App + Desktop Package
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 10),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 162.h,
                          width: 114.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Color(0xffFFE4D3),
                              border: Border.all(color: AcnooAppColors.k05),
                              borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Mobile App +\nDesktop',
                                  style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k02)),
                              RSizedBox(height: 10),
                              Text('1 Year',
                                  style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.k02)),
                              RSizedBox(height: 6),
                              Text('\$1350.00',
                                  style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 20.sp,
                                      color: AcnooAppColors.k05)),
                              Text('\$1350.00',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      decoration: TextDecoration.lineThrough,
                                      fontSize: 13.sp,
                                      color: AcnooAppColors.k03)),
                            ],
                          ),
                        ),

                        //Discount Chip
                        Positioned(
                          top: -10,
                          child: Container(
                            padding: REdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                                color: AcnooAppColors.k05,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8))),
                            child: Text(
                              'Save 65%',
                              style: AcnooTextStyle.kHeadingText.copyWith(
                                  fontSize: 12.sp,
                                  color: AcnooAppColors.kWhite),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  //Lifetime Package
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 123.h,
                        width: 114.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(color: Color(0xffE6DDFF)),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Lifetime \nPurchase',
                                textAlign: TextAlign.center,
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 14.sp)),
                            RSizedBox(height: 6),
                            Text('\$850.00',
                                style: AcnooTextStyle.kHeadingText.copyWith(
                                    fontSize: 20.sp, color: Color(0xff8752EE))),
                            Text('\$950.00',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 13.sp,
                                    color: AcnooAppColors.k03))
                          ],
                        ),
                      ),
                      //Discount Chip
                      Positioned(
                        top: -10,
                        child: Container(
                          padding:
                              REdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                              color: Color(0xff8752EE),
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  bottomRight: Radius.circular(8))),
                          child: Text(
                            'On Sale',
                            style: AcnooTextStyle.kHeadingText.copyWith(
                                fontSize: 12.sp, color: AcnooAppColors.kWhite),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class AcnooSubInfoPopup extends GetView {
  const AcnooSubInfoPopup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AcnooSubscriptionFeaturesModel content = Get.arguments;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.fromLTRB(20, 16, 20, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
                alignment: Alignment.topRight,
                child: InkResponse(
                  onTap: () => Get.close(1),
                  child: CircleAvatar(
                      radius: 16.r,
                      backgroundColor: AcnooAppColors.kbg,
                      foregroundColor: AcnooAppColors.k02,
                      child: Icon(Icons.close)),
                )),
            RSizedBox(height: 4),
            Container(
                height: 165.h,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.fitHeight,
                        image: AssetImage(content.image)))),
            RSizedBox(height: 30),
            Text(content.title,
                style: AcnooTextStyle.kHeadingText
                    .copyWith(fontSize: 20.sp, color: AcnooAppColors.k02)),
            RSizedBox(height: 16),
            Text(content.details,
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
          ],
        ),
      ),
    );
  }
}
