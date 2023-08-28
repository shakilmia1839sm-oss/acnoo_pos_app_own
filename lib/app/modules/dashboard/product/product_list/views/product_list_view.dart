// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/product_list_controller.dart';

class ProductListView extends GetView<ProductListController> {
  const ProductListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List'),
        actions: [
          PopupMenuButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              itemBuilder: (context) => controller.popupMenuOptions.entries
                  .map((e) => PopupMenuItem(
                        child: Text(e.key),
                        onTap: () => Future.delayed(
                          Duration.zero,
                          () => Get.toNamed(e.value),
                        ),
                      ))
                  .toList())
        ],
      ),
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () => Get.toNamed('/add-new-product'),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('Add New Product'),
        ),
      ),
      body: AcnooScaffoldContainer(
        topBar: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: ScreenUtil().screenWidth,
              decoration: BoxDecoration(color: AcnooAppColors.kbg),
              child: TabBar(
                controller: controller.tabController,
                isScrollable: true,
                labelColor: AcnooAppColors.kPrimary,
                unselectedLabelColor: AcnooAppColors.k03,
                indicatorColor: Color(0xFF577EF1),
                tabs: [
                  Tab(text: 'All Product'),
                  ...controller.demoCategory
                      .map((e) => Tab(
                            text: e,
                          ))
                      .toList(),
                ],
              ),
            ),
            Padding(
              padding: REdgeInsets.fromLTRB(24, 16, 24, 0),
              child: TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
                  hintText: 'Search here...',
                  suffixIcon: InkResponse(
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
                        MdiIcons.qrcodeScan,
                        color: AcnooAppColors.kWhite,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        //TODO: Add TabbarView and filter products by category later with api
        child: ListView.builder(
          itemCount: 20,
          padding: REdgeInsets.fromLTRB(24, 0, 24, 12),
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
            child: ProductCard(
              onTap: () => Get.toNamed('/product-details'),
              productName: 'Running Sports',
              articleCode: 1512 * (index + 1),
              freeQty: (index + 1) * 4,
              purchasePrice: 150,
              salesPrice: 200,
              stockQty: 20 - (index * 5),
            ),
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    Key? key,
    this.onTap,
    required this.productName,
    required this.freeQty,
    required this.articleCode,
    required this.purchasePrice,
    required this.salesPrice,
    required this.stockQty,
  }) : super(key: key);
  final Function()? onTap;
  final String productName;
  final int freeQty;
  final dynamic articleCode;
  final double purchasePrice;
  final double salesPrice;
  final int stockQty;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AcnooAppColors.kWhite,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: AcnooAppColors.k03.withOpacity(0.5),
              blurRadius: 1.5,
              blurStyle: BlurStyle.outer,
              spreadRadius: 0.5,
            )
          ],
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
                freeQty <= 0
                    ? SizedBox()
                    : Text(
                        'Free',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.k02,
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
                  "$articleCode",
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                freeQty <= 0
                    ? SizedBox()
                    : Text(
                        '$freeQty',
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
                    Text(
                      '\$${salesPrice.toStringAsFixed(0)}',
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
