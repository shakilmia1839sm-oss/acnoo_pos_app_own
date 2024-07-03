import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_sales_controller.dart';

class AddSalesSettingsDrawer extends StatelessWidget {
  const AddSalesSettingsDrawer({super.key, required this.controller});
  final AddSalesController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            //Title
            Container(
              padding: REdgeInsets.fromLTRB(16, 24, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    LangKeys.setting.tr,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: Icon(Icons.close),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: REdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Transaction Header
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: const Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  LangKeys.transactionHeader.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const RSizedBox(height: 4),
                              if (controller
                                      .drawerSettings["transaction_header"] !=
                                  null)
                                ...controller
                                    .drawerSettings["transaction_header"]!
                                    .entries
                                    .map(
                                  (entry) => BuildToggleRow(
                                    title: controller.businessSettings.titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.SALE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) {
                                      controller.drawerSettings[
                                              "transaction_header"]
                                          ?[entry.key] = value;
                                      controller.update();
                                    },
                                  ),
                                ),
                            ],
                          ),
                          const RSizedBox(height: 24),

                          //Item Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: const Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  LangKeys.itemSection.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const RSizedBox(height: 4),
                              if (controller.drawerSettings["item_info"] !=
                                  null)
                                ...controller
                                    .drawerSettings["item_info"]!.entries
                                    .map(
                                  (entry) => BuildToggleRow(
                                    title: controller.businessSettings.titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.SALE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) {
                                      controller.drawerSettings["item_info"]
                                          ?[entry.key] = value;
                                      controller.update();
                                    },
                                  ),
                                ),
                            ],
                          ),
                          const RSizedBox(height: 24),

                          //Taxes, Discount & Total
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: const Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  LangKeys.taxDiscountTotal.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const RSizedBox(height: 4),
                              if (controller
                                      .drawerSettings["taxes_discount_total"] !=
                                  null)
                                ...controller
                                    .drawerSettings["taxes_discount_total"]!
                                    .entries
                                    .map(
                                  (entry) => BuildToggleRow(
                                    title: controller.businessSettings.titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.SALE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) {
                                      controller.drawerSettings[
                                              "taxes_discount_total"]
                                          ?[entry.key] = value;
                                      controller.update();
                                    },
                                  ),
                                ),
                            ],
                          ),
                          const RSizedBox(height: 24),

                          //Loan
                          Visibility(
                            visible: controller.selectedPaymentType == 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  color: const Color(0xffDFE7FF),
                                  padding: REdgeInsets.symmetric(horizontal: 4),
                                  child: Text(
                                    LangKeys.loan.tr,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                const RSizedBox(height: 4),
                                if (controller.drawerSettings["loan"] != null)
                                  ...controller.drawerSettings["loan"]!.entries
                                      .map(
                                    (entry) => BuildToggleRow(
                                      title: controller
                                              .businessSettings.titleDict
                                              .getSettingsTitle(
                                            ABSettingsType.SALE.titlePrefix +
                                                entry.key,
                                          ) ??
                                          '',
                                      value: entry.value,
                                      onChanged: (value) {
                                        controller.drawerSettings["loan"]
                                            ?[entry.key] = value;
                                        controller.update();
                                      },
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // const RSizedBox(height: 24),

                          // Invoice Prefix Navigation
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: const Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  LangKeys.invoicePrefix.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const RSizedBox(height: 6),
                              InkWell(
                                onTap: () async {
                                  Get.close(1);
                                  final _result = await Get.toNamed(
                                    '/invoice-prefix',
                                  );

                                  if (_result != null && _result is String) {
                                    final _lowerCaseResult =
                                        _result.trim().toLowerCase();
                                    if (_lowerCaseResult == 'updated') {
                                      await controller.setInvoicePrefix();
                                    }
                                  }
                                },
                                child: Container(
                                  padding: REdgeInsets.fromLTRB(0, 14, 0, 14),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        flex: 8,
                                        child: Text(
                                          LangKeys.manageInvoicePrefix.tr,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: AcnooTextStyle.kSubtitleText,
                                        ),
                                      ),
                                      Flexible(
                                        flex: 3,
                                        child: Icon(FeatherIcons.chevronRight),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          const RSizedBox(height: 24),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
