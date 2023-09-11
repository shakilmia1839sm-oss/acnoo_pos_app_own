import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/constants.dart';
import '../controllers/item_detail_report_controller.dart';

class ItemDetailReportView extends GetView<ItemDetailReportController> {
  const ItemDetailReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Item Detail Report'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      // color: AcnooAppColors.kWhite.withOpacity(0.22),
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/sheet_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child:
                        Image.asset('assets/images/acnoo_assets/pdf_icon.png'),
                  ),
                ),
                RSizedBox.horizontal(16),
                InkWell(
                  child: Container(
                    height: 30.h,
                    width: 30.h,
                    padding: REdgeInsets.all(5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kWhite,
                        width: 1.2,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                        'assets/images/acnoo_assets/printer_icon.png'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Filters
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.fromDateController,
                      readOnly: true,
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.spMax),
                      decoration: InputDecoration(
                        labelText: 'From Date',
                        hintText: 'Select Date',
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ).then(
                        (value) => controller.fromDateController.text =
                            DateFormat('dd MMM yyyy').format(value!),
                      ),
                    ),
                  ),
                  RSizedBox(width: 12),

                  //To Date Selector
                  Expanded(
                    child: TextFormField(
                      controller: controller.toDateController,
                      readOnly: true,
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 14.spMax),
                      decoration: InputDecoration(
                        labelText: 'To Date',
                        hintText: 'Select Date',
                        contentPadding:
                            REdgeInsets.symmetric(horizontal: 8, vertical: 14),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ).then(
                        (value) => controller.toDateController.text =
                            DateFormat('dd MMM yyyy').format(value!),
                      ),
                    ),
                  ),
                  RSizedBox(width: 12),

                  //Frequency Selector
                  Expanded(
                    child: DropdownButton2(
                      underline: SizedBox(),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k03,
                      ),
                      dropdownStyleData: DropdownStyleData(width: 100),
                      customButton: InputDecorator(
                        decoration: InputDecoration(
                          label: Text(
                            'Daily',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 20.sp,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(controller.selectedFilterByFrequency.value),
                            Icon(
                              UniconsLine.angle_down,
                              size: 16.spMax,
                              color: AcnooAppColors.k03,
                            )
                          ],
                        ),
                      ),
                      items: controller.filterByFrequency
                          .map(
                              (e) => DropdownMenuItem(child: Text(e), value: e))
                          .toList(),
                      onChanged: (value) {
                        controller.selectedFilterByFrequency.value = value!;
                        controller.update();
                      },
                    ),
                  ),
                ],
              ),
            ),

            //Search Field
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                  hintText: 'Search here...',
                ),
              ),
            ),
          ],
        ),
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: 24),
          itemCount: 15,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
            child: ItemDetailCard(
              productName: 'Running Sports',
              freeQty: index * 5,
              articleCode: 'TR600$index',
              purchasePrice: 150,
              salesPrice: 200,
              stockQty: 50,
            ),
          ),
        ),
      ),
    );
  }
}

class ItemDetailCard extends StatelessWidget {
  const ItemDetailCard({
    Key? key,
    this.onTap,
    required this.productName,
    required this.freeQty,
    required this.articleCode,
    required this.purchasePrice,
    required this.salesPrice,
    this.discountPrice,
    required this.stockQty,
  }) : super(key: key);
  final Function()? onTap;
  final String productName;
  final int freeQty;
  final dynamic articleCode;
  final double purchasePrice;
  final double salesPrice;
  final double? discountPrice;
  final int stockQty;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: AcnooAppColors.kWhite,
          // borderRadius: BorderRadius.circular(8),
          border: Border(
            bottom: BorderSide(
              color: AcnooAppColors.kLine,
              // width: 2.5,
            ),
          ),
          // boxShadow: [
          //   BoxShadow(
          //     color: AcnooAppColors.k03.withOpacity(0.5),
          //     blurRadius: 1.5,
          //     blurStyle: BlurStyle.outer,
          //     spreadRadius: 0.5,
          //   )
          // ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  productName,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.k02,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Stock Value',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.k02,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                // freeQty <= 0
                //     ? SizedBox()
                //     : Text(
                //         'Free',
                //         style: AcnooTextStyle.kSubtitleText.copyWith(
                //           fontSize: 14.spMax,
                //           color: AcnooAppColors.k02,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
              ],
            ),
            RSizedBox(height: 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "$articleCode",
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),

                    Text(
                      '${(stockQty * salesPrice).toStringAsFixed(0)}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                        color: AcnooAppColors.kParagraphColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // freeQty <= 0
                    //     ? SizedBox()
                    //     : Text(
                    //         '$freeQty',
                    //         style: AcnooTextStyle.kSubtitleText.copyWith(
                    //           fontSize: 12.spMax,
                    //           color: AcnooAppColors.kParagraphColor,
                    //           fontWeight: FontWeight.w500,
                    //         ),
                    //       ),
                  ],
                ),
                RSizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    text: 'Free: ',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 13.spMax,
                    ),
                    children: [
                      TextSpan(
                        text: '$freeQty',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            RSizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Purchase Price',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text(
                      '\$${purchasePrice.toStringAsFixed(0)}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k02,
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sales Price',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text:
                            '\$${(discountPrice ?? salesPrice).toStringAsFixed(0)}  ',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.k02,
                        ),
                        children: [
                          TextSpan(
                            text: discountPrice == null
                                ? null
                                : "\$${salesPrice.toStringAsFixed(0)}",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 12.spMax,
                              color: AcnooAppColors.kParagraphColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Stock',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text(
                      stockQty <= 0 ? "0" : '$stockQty',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                        color: stockQty <= 5
                            ? AcnooAppColors.k05
                            : AcnooAppColors.k09,
                      ),
                    )
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
