import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/topup_controller.dart';

class TopupView extends GetView<TopupController> {
  const TopupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Top Up'),
        actions: [
          Row(
            children: [
              Obx(() =>
                  CustomBalanceWidget(balance: controller.topUpBalance.value)),
              Obx(
                () => Visibility(
                  visible: controller.isIDVerified.value,
                  child: Container(
                    height: 32.h,
                    width: 32.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AcnooAppColors.kWhite),
                    ),
                    child: PopupMenuButton(
                      child: Icon(MdiIcons.dotsVertical),
                      offset: Offset(0, 40),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(
                                IconlyLight.document,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                              RSizedBox.horizontal(8),
                              Text(
                                'Statements',
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 16.spMax),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(
                                IconlyLight.wallet,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                              RSizedBox.horizontal(8),
                              Text(
                                'Add Balance',
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 16.spMax),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          child: Row(
                            children: [
                              Icon(
                                IconlyLight.ticket,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                              RSizedBox.horizontal(8),
                              Text(
                                'Update NID',
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 16.spMax),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).marginOnly(right: 16.w),
                ),
              ),
            ],
          )
        ],
      ),
      body: Obx(
        () => AcnooScaffoldContainer(
          topBar: Visibility(
            visible: controller.topUpBalance.value <= 0,
            child: ShowZeroBalance(
              onPressed: () => Get.toNamed(
                controller.isIDVerified.value
                    ? '/add-balance'
                    : '/id-verification',
              ),
            ),
          ),
          child: Visibility(
            visible: controller.topUpBalance.value > 0,
            child: SingleChildScrollView(
              padding: REdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                children: [
                  //Name or Phone number
                  Container(
                    padding: REdgeInsets.fromLTRB(16, 12, 16, 16),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Phone Number',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        RSizedBox.vertical(8),
                        TextFormField(
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: 'Enter name or number',
                            hintText: 'Enter name or number',
                            suffixIcon: InkWell(
                              onTap: () => Get.bottomSheet(
                                SelectOperatorBottomSheet(
                                  ontap: () {
                                    Get.close(1);
                                    Get.toNamed('/topup-amount');
                                  },
                                ),
                                backgroundColor: AcnooAppColors.kWhite,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(30),
                                  ),
                                ),
                              ),
                              child: Container(
                                height: 50.h,
                                width: 50.h,
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.kPrimary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  UniconsLine.arrow_right,
                                  size: 24.spMax,
                                  color: AcnooAppColors.kWhite,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  RSizedBox.vertical(16),

                  //Recent Recharge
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
                        Container(
                          width: context.width,
                          padding: REdgeInsets.fromLTRB(16, 12, 0, 8),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: AcnooAppColors.kLine,
                              ),
                            ),
                          ),
                          child: Text(
                            'Recent Recharge',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        ...List.generate(
                          2,
                          (index) => Container(
                            margin: REdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              border: index == 0
                                  ? Border(
                                      bottom: BorderSide(
                                        color: AcnooAppColors.kLine,
                                      ),
                                    )
                                  : null,
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: AcnooInitialsAvatar(
                                  fullName: 'Shaidul Islam'),
                              title: Text('Shaidul Islam'),
                              horizontalTitleGap: 10,
                              subtitle: Text('01655671613'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  RSizedBox.vertical(16),

                  //All Contact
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
                        Container(
                          width: context.width,
                          padding: REdgeInsets.fromLTRB(16, 12, 0, 8),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: AcnooAppColors.kLine,
                              ),
                            ),
                          ),
                          child: Text(
                            'All Contact',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        TextFormField(
                          decoration:
                              AcnooInputDecoration.kSearchTextField.copyWith(
                            prefixIcon: Icon(UniconsLine.search),
                            hintText: 'Search here...',
                          ),
                        ).paddingSymmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        ...List.generate(
                          15,
                          (index) => Container(
                            margin: REdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              border: index + 1 != 15
                                  ? Border(
                                      bottom: BorderSide(
                                        color: AcnooAppColors.kLine,
                                      ),
                                    )
                                  : null,
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: AcnooInitialsAvatar(
                                  fullName: 'Shaidul Islam'),
                              title: Text('Shaidul Islam'),
                              horizontalTitleGap: 10,
                              subtitle: Text('01655671613'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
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
      height: 274,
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
        mainAxisSize: MainAxisSize.min,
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

class SelectOperatorBottomSheet extends StatelessWidget {
  const SelectOperatorBottomSheet({Key? key, this.ontap}) : super(key: key);
  final Function()? ontap;

  @override
  Widget build(BuildContext context) {
    Map<String, String> operators = {
      'Airtel': 'assets/images/mobile_operators/airtel_logo.png',
      'Banglalink': 'assets/images/mobile_operators/banglalink_logo.png',
      'Grameenphone': 'assets/images/mobile_operators/grameenphone_logo.png',
      'Robi': 'assets/images/mobile_operators/robi_logo.png',
      'Teletalk': 'assets/images/mobile_operators/teletalk_logo.png',
    };
    return Column(
      children: [
        Container(
          padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AcnooAppColors.kLine,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select The Current Operator',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () => Get.close(1),
                child: Icon(Icons.close),
              ),
            ],
          ),
        ),
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 1 / 1,
            crossAxisCount: 3,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16.w,
          ),
          padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shrinkWrap: true,
          itemCount: operators.length,
          itemBuilder: (context, index) => InkWell(
            onTap: ontap,
            child: Container(
              padding: REdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AcnooAppColors.kWhite,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 2.5,
                    spreadRadius: 0.5,
                  ),
                ],
              ),
              child: Image.asset(
                operators.values.toList()[index],
              ),
            ),
          ),
        )
      ],
    );
  }
}
