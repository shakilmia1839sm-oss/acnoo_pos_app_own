import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';

class ProductSettingsDrawer extends StatelessWidget {
  const ProductSettingsDrawer({
    super.key,
    required this.controller,
  });
  final AddNewProductController controller;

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
              padding: const EdgeInsets.all(16),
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
                    LangKeys.itemSetting.tr,
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Navigator.pop(context),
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
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Items Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  LangKeys.addProductOrItem.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (controller.drawerSettings["item_info"] !=
                                  null)
                                ...controller
                                    .drawerSettings["item_info"]!.entries
                                    .map(
                                  (entry) => (entry.value is! bool)
                                      ? SizedBox.shrink()
                                      : BuildToggleRow(
                                          title: controller
                                                  .businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .PRODUCT.titlePrefix +
                                                    entry.key,
                                              ) ??
                                              '',
                                          value: entry.value,
                                          onChanged: (value) {
                                            controller.drawerSettings[
                                                    "item_info"]![entry.key] =
                                                value;
                                            controller.update();
                                          },
                                        ),
                                ),
                              /*
                                //Barcode Scanner Type
                              Visibility(
                                visible: controller.drawerSettings["item_info"]![
                                        "barcode_scanning"]!
                                    ,
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Select barcode scanner type',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(fontSize: 16.spMax),
                                      ),
                                      SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: widget
                                            .controller.barcodeScannerType
                                            .map(
                                              (e) => Row(
                                                children: [
                                                  SizedBox(
                                                    height: 18,
                                                    width: 18,
                                                    child: Obx(
                                                      () => Radio<String>(
                                                        value: e,
                                                        groupValue: widget
                                                            .controller
                                                            .selectedBarcodeScannerType
                                                            ,
                                                        onChanged: (value) {
                                                          widget
                                                              .controller
                                                              .selectedBarcodeScannerType
                                                              .value = value!;
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    e,
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                            fontSize: 15.spMax),
                                                  ),
                                                ],
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            
                            */
                            ],
                          ),
                          const SizedBox(height: 24),

                          //Items Stock
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  LangKeys.productItemStock.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (controller.drawerSettings["item_stock"] !=
                                  null)
                                ...controller
                                    .drawerSettings["item_stock"]!.entries
                                    .map(
                                  (entry) => (entry.value is! bool)
                                      ? SizedBox.shrink()
                                      : BuildToggleRow(
                                          title: controller
                                                  .businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .PRODUCT.titlePrefix +
                                                    entry.key,
                                              ) ??
                                              '',
                                          value: entry.value,
                                          onChanged: (value) {
                                            controller.drawerSettings[
                                                    "item_stock"]![entry.key] =
                                                value;
                                            controller.update();
                                          },
                                        ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          //Items Variation
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  LangKeys.productItemsVariation.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (controller.drawerSettings["variation"] !=
                                  null)
                                ...controller
                                    .drawerSettings["variation"]!.entries
                                    .map(
                                  (entry) => (entry.value is! bool)
                                      ? SizedBox.shrink()
                                      : BuildToggleRow(
                                          title: controller
                                                  .businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .PRODUCT.titlePrefix +
                                                    entry.key,
                                              ) ??
                                              '',
                                          value: entry.value,
                                          onChanged: (value) {
                                            controller.drawerSettings[
                                                    "variation"]![entry.key] =
                                                value;
                                            controller.update();
                                          },
                                        ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          //Items Price
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  LangKeys.productItemPrice.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (controller.drawerSettings["price"] != null)
                                ...controller.drawerSettings["price"]!.entries
                                    .map(
                                  (entry) => (entry.value is! bool)
                                      ? SizedBox.shrink()
                                      : BuildToggleRow(
                                          title: controller
                                                  .businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .PRODUCT.titlePrefix +
                                                    entry.key,
                                              ) ??
                                              '',
                                          value: entry.key == 'sale_price' ||
                                                  entry.key == 'purchase_price'
                                              ? true
                                              : entry.value,
                                          onChanged: entry.key ==
                                                      'sale_price' ||
                                                  entry.key == 'purchase_price'
                                              ? null
                                              : (value) {
                                                  controller.drawerSettings[
                                                          "price"]![entry.key] =
                                                      value;
                                                  controller.update();
                                                },
                                        ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          //Taxes & Discount
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  LangKeys.vatTaxAndDiscount.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (controller.drawerSettings["taxes_discount"] !=
                                  null)
                                ...controller
                                    .drawerSettings["taxes_discount"]!.entries
                                    .map(
                                  (entry) => (entry.value is! bool)
                                      ? SizedBox.shrink()
                                      : BuildToggleRow(
                                          title: controller
                                                  .businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .PRODUCT.titlePrefix +
                                                    entry.key,
                                              ) ??
                                              '',
                                          value: entry.value,
                                          onChanged: (value) {
                                            controller.drawerSettings[
                                                    "taxes_discount"]![
                                                entry.key] = value;
                                            controller.update();
                                          },
                                        ),
                                ),
                            ],
                          ),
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
