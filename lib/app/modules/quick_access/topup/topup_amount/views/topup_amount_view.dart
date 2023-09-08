import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../widget/operator_selector.dart';
import '../../widget/topup_tile_widget.dart';
import '../controllers/topup_amount_controller.dart';

class TopupAmountView extends GetView<TopupAmountController> {
  const TopupAmountView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    List<Widget> tabChildren = [
      AmountTab(),
      InternetOfferTab(),
      MinutesOfferTab(),
      SMSOfferTab(),
    ];
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Top Up'),
          actions: [
            Row(
              children: [
                Obx(() => CustomBalanceWidget(
                    balance: controller.topUpBalance.value)),
                Container(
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
              ],
            )
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(24, 18, 24, 16),
            child: Container(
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
                      'For',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: AcnooInitialsAvatar(fullName: 'Shaidul Islam'),
                    title: Text('Shaidul Islam'),
                    horizontalTitleGap: 10,
                    subtitle: Text('01655671613'),
                    trailing: RSizedBox(
                      height: 40,
                      width: 40,
                      child: InkWell(
                        onTap: () => Get.bottomSheet(
                          SelectOperatorBottomSheet(
                            ontap: (value) {
                              Get.close(1);
                              controller.selectedOperator.value = value;
                            },
                          ),
                          backgroundColor: AcnooAppColors.kWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(30),
                            ),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Obx(
                              () => Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image:
                                      controller.selectedOperator.value == null
                                          ? null
                                          : DecorationImage(
                                              fit: BoxFit.contain,
                                              image: AssetImage(
                                                controller.selectedOperator
                                                    .value!.value,
                                              ),
                                            ),
                                  border: Border.all(
                                    color: AcnooAppColors.kPrimary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                height: 16.h,
                                width: 16.h,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AcnooAppColors.kPrimary,
                                ),
                                child: Icon(
                                  IconlyBold.edit,
                                  color: AcnooAppColors.kWhite,
                                  size: 8.5.spMax,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          child: Padding(
            padding: REdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Container(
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
                  //Tabbar
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kLine,
                        ),
                      ),
                    ),
                    child: TabBar(
                      controller: controller.tabController,
                      labelColor: AcnooAppColors.kPrimary,
                      unselectedLabelColor: AcnooAppColors.k03,
                      isScrollable: true,
                      tabs:
                          controller.tabItems.map((e) => Tab(text: e)).toList(),
                    ),
                  ),

                  Flexible(
                    child: tabChildren[controller.tabController.index],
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

class AmountTab extends StatefulWidget {
  const AmountTab({super.key});

  @override
  State<AmountTab> createState() => _AmountTabState();
}

class _AmountTabState extends State<AmountTab> {
  List<int> quickAmounts = [50, 100, 200, 300];

  final TextEditingController amountController = TextEditingController();
  bool showNextBtn = false;
  int amount = 0;
  void updateAmount(String? value) {
    if (value != null && value.isNotEmpty) {
      int tempAmount = int.parse(value);
      amount = tempAmount;

      setState(() => amount);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) => Padding(
        padding: REdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                quickAmounts.length,
                (index) => Padding(
                  padding: REdgeInsets.only(
                    bottom: index + 1 == quickAmounts.length ? 0 : 14,
                  ),
                  child: InkWell(
                    onTap: () => setState(() {
                      amount = quickAmounts[index];
                      amountController.text = quickAmounts[index].toString();
                      showNextBtn = true;
                    }),
                    child: Container(
                      height: 32.h,
                      width: (32 * 2).w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: AcnooAppColors.kPrimary,
                        ),
                      ),
                      child: Text(
                        quickAmounts[index].toString(),
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: amountController,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 24.spMax),
                    decoration:
                        AcnooInputDecoration.kUnstyledTextField.copyWith(
                      hintText: '৳0',
                      hintStyle: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 24.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                    ),
                    onChanged: (value) {
                      updateAmount(value);
                      if (amountController.text.isNotEmpty) {
                        if (amount > 0) {
                          showNextBtn = true;
                        }
                      } else {
                        showNextBtn = false;
                      }
                      setState(() => showNextBtn);
                    },
                  ),
                  RSizedBox.vertical(showNextBtn ? 24 : 34 + 24),
                  Visibility(
                    visible: showNextBtn,
                    child: InkWell(
                      onTap: () => Get.toNamed(
                        '/topup-type',
                        arguments: {
                          'operator': controller.selectedOperator.value,
                          'rechargeAmount': amount,
                        },
                      ),
                      child: Container(
                        height: 46.h,
                        width: 46.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AcnooAppColors.kPrimary,
                        ),
                        child: Icon(
                          UniconsLine.arrow_right,
                          color: AcnooAppColors.kWhite,
                          size: 24.spMax,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class InternetOfferTab extends StatelessWidget {
  const InternetOfferTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) => ListView.builder(
        padding: REdgeInsets.all(16),
        itemCount: 20,
        itemBuilder: (context, index) => Padding(
          padding: REdgeInsets.only(bottom: 12),
          child: TopupTileWidget(
            offerTypes: TopUpOfferTypes.Internet,
            title: '15 GB',
            price: 200,
            duration: '15 Days',
            hasCashback: index < 4,
            cashbackAmount: 10,
            onTap: () => Get.toNamed(
              '/topup-type',
              arguments: {
                'operator': controller.selectedOperator.value,
                'rechargeAmount': 200,
              },
            ),
          ),
        ),
      ),
    );
  }
}

class MinutesOfferTab extends StatelessWidget {
  const MinutesOfferTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) {
        return ListView.builder(
          padding: REdgeInsets.all(16),
          itemCount: 20,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(bottom: 12),
            child: TopupTileWidget(
              offerTypes: TopUpOfferTypes.Minutes,
              title: '190 Mins',
              price: 200,
              duration: '15 Days',
              hasCashback: index < 4,
              cashbackAmount: 10,
              onTap: () => Get.toNamed(
                '/topup-type',
                arguments: {
                  'operator': controller.selectedOperator.value,
                  'rechargeAmount': 200
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class SMSOfferTab extends StatelessWidget {
  const SMSOfferTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TopupAmountController>(
      init: TopupAmountController(),
      builder: (controller) {
        return ListView.builder(
          padding: REdgeInsets.all(16),
          itemCount: 20,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(bottom: 12),
            child: TopupTileWidget(
              offerTypes: TopUpOfferTypes.SMS,
              title: '500 SMS',
              price: 100,
              duration: '15 Days',
              hasCashback: index < 4,
              cashbackAmount: 10,
              onTap: () => Get.toNamed(
                '/topup-type',
                arguments: {
                  'operator': controller.selectedOperator.value,
                  'rechargeAmount': 200,
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
