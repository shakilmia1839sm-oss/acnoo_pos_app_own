import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/party_details_controller.dart';

class PartyDetailsView extends StatelessWidget {
  const PartyDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyDetailsController>(
      init: PartyDetailsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.partyDetails.tr),
          actions: [
            IconButton(
              onPressed: () async =>
                  await Get.toNamed('/add-parties', arguments: {
                "isEditMode": true,
                "editPartyValue": controller.party,
              })?.then((value) async {
                if (value != null && value is Map) {
                  controller.getParty(controller.party?.id);
                }
                controller.update();
              }),
              icon: Icon(FeatherIcons.edit2),
            ),
            IconButton(
              onPressed: () => Get.dialog(
                ShowRemoveAlert(
                  msg: LangKeys.areYouSureYouWantToDeleteThisParty.tr,
                  onCancel: () => Get.close(1),
                  onYes: () async {
                    String? _status = await controller.deleteParty(
                      controller.party?.id,
                      loadingWidget: AcnooLoadingWidget(),
                    );

                    if (_status != null) {
                      Get.close(1);
                      return showScaffoldToast(
                        context: context,
                        message: _status,
                      );
                    }

                    Get.back(closeOverlays: true);
                  },
                ),
              ),
              icon: Icon(MdiIcons.trashCanOutline),
            ),
          ],
        ),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            // onPressed: () => Get.toNamed(
            //   '/ledger-details',
            //   arguments: {'party': controller.party},
            // ),
            onPressed: () => showScaffoldToast(
              context: context,
              message: LangKeys.comingSoon.tr,
            ),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text(LangKeys.viewLedger.tr),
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
                          fullName: controller.party?.name ?? '',
                          size: 100.spMax,
                        ),
                      ),
                      const RSizedBox(height: 12),

                      //Name & Phone number
                      Align(
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            Text(
                              "${controller.party?.name}",
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 17.sp,
                              ),
                            ),
                            Text(
                              "(${controller.getPartyType()})",
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 13.spMax,
                                  color: AcnooAppColors.k03),
                            )
                          ],
                        ),
                      ),
                      const RSizedBox(height: 12 * 2),

                      //CTA Button
                      SizedBox(
                        height:
                            MediaQuery.of(context).size.height * (0.078 * 1.35),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //Phone
                            Expanded(
                              child: InkWell(
                                onTap: () => controller
                                    .handleCall(controller.party?.phone),
                                child: AspectRatio(
                                  aspectRatio: 110 / 78,
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.rectangle,
                                      borderRadius: BorderRadius.circular(5),
                                      color: AcnooAppColors.kbg,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Icon(
                                            FeatherIcons.phone,
                                            size: 36.sp,
                                          ),
                                        ),
                                        Gap(6),
                                        Flexible(
                                          child: Text(
                                            LangKeys.call.tr,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                                    fontSize: 14.sp,
                                                    color: AcnooAppColors.k02),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),

                            //Message
                            Expanded(
                              child: InkWell(
                                onTap: () => controller
                                    .handleSMS(controller.party?.phone),
                                child: AspectRatio(
                                  aspectRatio: 110 / 78,
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(5),
                                        color: AcnooAppColors.kbg),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Icon(
                                            MdiIcons.messageTextOutline,
                                            size: 36.sp,
                                          ),
                                        ),
                                        const Gap(6),
                                        Flexible(
                                          child: Text(
                                            LangKeys.message.tr,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                                    fontSize: 14.sp,
                                                    color: AcnooAppColors.k02),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const Gap(10),

                            Expanded(
                              child: //Email
                                  InkWell(
                                onTap: () => controller
                                    .handleEmail(controller.party?.email),
                                child: AspectRatio(
                                  aspectRatio: 110 / 78,
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        borderRadius: BorderRadius.circular(5),
                                        color: AcnooAppColors.kbg),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Icon(
                                            Icons.email_outlined,
                                            size: 36.sp,
                                          ),
                                        ),
                                        const Gap(6),
                                        Flexible(
                                          child: Text(
                                            LangKeys.email.tr,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                                    fontSize: 14.sp,
                                                    color: AcnooAppColors.k02),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      const RSizedBox(height: 12 * 2),

                      //Details
                      Text(
                        LangKeys.details.tr,
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      const RSizedBox(height: 8),
                      AcnooInfoRow(
                          title: LangKeys.name.tr, value: controller.party?.name ?? ''),
                      AcnooInfoRow(
                          title: LangKeys.phoneNumber.tr,
                          value: controller.party?.phone ?? ''),
                      AcnooInfoRow(
                          title: LangKeys.address.tr,
                          value: controller.party?.address ?? 'N/A'),
                      /*AcnooInfoRow(
                        title: 'Reward Point',
                        value: 0.toString(),
                        valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax, color: AcnooAppColors.k05),
                      ),*/
                      AcnooInfoRow(
                        title: LangKeys.openingBalance.tr,
                        value:
                            "${AcnooUtils.businessCurrency}${(num.tryParse(controller.party?.balanceInfo?.openingBalance ?? '0') ?? 0).addCommaSeparator}",
                        valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: switch (controller.party?.openingBalanceType) {
                            "Advance" => AcnooAppColors.kPrimary,
                            _ => AcnooAppColors.k05,
                          },
                        ),
                      ),
                      Visibility(
                        // visible: controller.party?.partyType != "1",
                        child: AcnooInfoRow(
                          title: LangKeys.creditLimit.tr,
                          value:
                              "${AcnooUtils.businessCurrency}${(controller.party?.creditLimit ?? 0).addCommaSeparator}",
                          valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax, color: AcnooAppColors.k02),
                        ),
                      ),
                      AcnooInfoRow(
                        title: LangKeys.closingBalance.tr,
                        value:
                            "${AcnooUtils.businessCurrency}${(controller.party?.closingBalance ?? 0).addCommaSeparator}",
                        valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color:
                              (controller.party?.closingBalance?.isNegative ==
                                      true)
                                  ? AcnooAppColors.kPrimary
                                  : AcnooAppColors.k05,
                        ),
                      ),
                      const RSizedBox(height: 6),

                      //Recent Transaction
                      // Text(
                      //   'Recent Transactions',
                      //   style: AcnooTextStyle.kSubtitleText
                      //       .copyWith(fontWeight: FontWeight.w600),
                      // ),
                    ],
                  ),
                ),

                //Recent Transaction
                // ...List.generate(
                //   3,
                //   (index) => TransactionInfoWidget(
                //     status: index % 2 != 0 ? 'Paid' : 'Unpaid',
                //     customerName: controller.party.name,
                //     dateTime: DateTime.now(),
                //     totalAmount: 2000,
                //     paidAmount: 1500,
                //     dueAmount: 500,
                //   ),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
