import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/generate_excel_report.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../../../../home/modules/home_screen/widgets/overview_container.dart';
import '../controllers/stock_list_controller.dart';

class StockListView extends StatelessWidget {
  const StockListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<StockListController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('Stock List'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () async {
                        var data = await GenerateExcelReport()
                            .generateStockReport(controller.showableList);
                        await Share.shareXFiles([XFile(data)],
                            text: 'Stock Report');
                      },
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
                      onTap: controller.getPdfStockReport,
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
                        child: Image.asset(
                            'assets/images/acnoo_assets/pdf_icon.png'),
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
            topBar: Visibility(
              visible: !controller.isLoading.value,
              child: Column(
                children: [
                  //Filters
                  Padding(
                    padding: REdgeInsets.fromLTRB(20, 24, 20, 16),
                    child: Row(
                      children: [
                        // Category Selector
                        Expanded(
                          child: DropdownButton2(
                            underline: SizedBox(),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.k03,
                            ),
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 300,
                            ),
                            customButton: InputDecorator(
                              decoration: InputDecoration(
                                label: Text(
                                  'Category',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 20.sp,
                                    color: AcnooAppColors.k02,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      controller.selectedFilterByCategory.value,
                                      overflow: TextOverflow.ellipsis,
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(),
                                    ),
                                  ),
                                  Icon(
                                    UniconsLine.angle_down,
                                    color: AcnooAppColors.k03,
                                  )
                                ],
                              ),
                            ),
                            items: controller.filterByCategory
                                .map((category) => DropdownMenuItem(
                                      child: Text(category),
                                      value: category,
                                    ))
                                .toList(),
                            onChanged: (value) {
                              controller.handleCurrentList(value);
                              controller.selectedFilterByCategory(value);
                              controller.update();
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  //Overview
                  //New Design
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: OverviewContainer(
                            showDollaSign: false,
                            amount: controller.showableList.length,
                            title: 'Items Qty',
                            bgColor: Color(0xffFFECD7),
                          ),
                        ),
                        RSizedBox.horizontal(8),
                        Expanded(
                          child: OverviewContainer(
                            amount: controller.stockValue.value,
                            title: "Stock Value",
                            bgColor: Color(0xffD7FFEE),
                          ),
                        ),
                        RSizedBox.horizontal(8),
                        Expanded(
                          child: OverviewContainer(
                            showDollaSign: false,
                            amount: controller.lowStockValue.value,
                            title: "Low Stock",
                            bgColor: Color(0xffFFD9D9),
                          ),
                        )
                      ],
                    ),
                  ),

                  //Old Design
                  /*   Container(
                      padding:
                          REdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: AcnooAppColors.kbg3,
                        border: Border(
                          top: BorderSide(
                            color: AcnooAppColors.kLine,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '50',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w600,
                                  color: AcnooAppColors.k09,
                                ),
                              ),
                              RSizedBox.vertical(4),
                              Text(
                                'Total Items',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              )
                            ],
                          ),
      
                          Container(
                            height: 54.h,
                            width: 2.5,
                            color: AcnooAppColors.kLine,
                          ),
      
                          //Low Stock
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '15',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w600,
                                  color: AcnooAppColors.k06,
                                ),
                              ),
                              RSizedBox.vertical(4),
                              Text(
                                'Low Stock',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              )
                            ],
                          ),
                          Container(
                            height: 54.h,
                            width: 2.5,
                            color: AcnooAppColors.kLine,
                          ),
      
                          //Stock value
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$500,0000.00',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w600,
                                  color: AcnooAppColors.k09,
                                ),
                              ),
                              RSizedBox.vertical(4),
                              Text(
                                'Stock Value',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),*/

                  //Search Field
                  Padding(
                    padding:
                        REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: TextFormField(
                      controller: controller.searchController,
                      decoration:
                          AcnooInputDecoration.kSearchTextField.copyWith(
                        suffixIcon: Icon(FeatherIcons.search, size: 24.sp),
                        hintText: 'Search here...',
                        /* suffixIcon: InkResponse(
                            child: Container(
                              margin: REdgeInsets.all(4),
                              height: 44.h,
                              width: 44.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AcnooAppColors.kPrimary,
                              ),
                              child: Icon(
                                MdiIcons.tuneVariant,
                                color: AcnooAppColors.kWhite,
                                size: 24.sp,
                              ),
                            ),
                          ), */
                      ),
                      onChanged: (value) => controller.update(),
                    ),
                  ),
                ],
              ),
            ),
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : controller.showableList.isEmpty
                    ? AcnooEmptyScreen(yourMsg: "No Product Found")
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: controller.showableList.length,
                        itemBuilder: (context, index) {
                          controller.foundStock(
                            controller.searchController.text.isEmpty
                                ? true
                                : controller.showableList[index].name!
                                    .toLowerCase()
                                    .trim()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase()
                                          .trim(),
                                    ),
                          );
                          final productInfo = controller.showableList[index];

                          return Visibility(
                            visible: controller
                                        .selectedFilterByCategory.value ==
                                    "All Categories"
                                ? true
                                : controller.selectedFilterByCategory.value ==
                                    productInfo.productCategory?.name,
                            child: Visibility(
                              visible: controller.foundStock.value,
                              child: Padding(
                                padding: REdgeInsets.only(bottom: 16),
                                child: StockCard(
                                  productName: productInfo.name ?? "",
                                  stockValue:
                                      ((productInfo.purchasePrice ?? 0) *
                                          (productInfo.quantity ?? 0)),
                                  category: productInfo.productCategory?.name,
                                  purchasePrice: productInfo.purchasePrice ?? 0,
                                  salesPrice: productInfo.salePrice ?? 0,
                                  stockQty: productInfo.quantity ?? 0,
                                  lowStockQTY: productInfo.lowQuantity,
                                  onTap: () async => await Get.toNamed(
                                      '/product-details',
                                      arguments: {
                                        "productID": productInfo.id,
                                      })?.then((value) {
                                    controller.handleCurrentList(
                                      controller.selectedFilterByCategory.value,
                                    );

                                    controller.update();
                                  }),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ),
    );
  }
}

class StockCard extends StatelessWidget {
  const StockCard({
    Key? key,
    this.onTap,
    required this.productName,
    required this.stockValue,
    this.category,
    required this.purchasePrice,
    required this.salesPrice,
    required this.stockQty,
    this.lowStockQTY,
  }) : super(key: key);
  final Function()? onTap;
  final String productName;
  final num stockValue;
  final String? category;
  final num purchasePrice;
  final num salesPrice;
  final num stockQty;
  final num? lowStockQTY;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: AcnooAppColors.kWhite,
          // borderRadius: BorderRadius.circular(8),
          border: Border(
            bottom: BorderSide(color: AcnooAppColors.kLine),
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
                  '\$${AcnooUtils.numberFormatter(inputNumber: stockValue)}',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.k09,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            RSizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  category ?? '',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                Text(
                  'Stock Value',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.kParagraphColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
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
                      '\$${AcnooUtils.numberFormatter(inputNumber: purchasePrice)}',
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
                    Text(
                      '\$${AcnooUtils.numberFormatter(inputNumber: salesPrice)}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k02,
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
                      '${AcnooUtils.numberFormatter(inputNumber: stockQty, decimalPlaces: 0)}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                        color: stockQty <= (lowStockQTY ?? 0)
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
