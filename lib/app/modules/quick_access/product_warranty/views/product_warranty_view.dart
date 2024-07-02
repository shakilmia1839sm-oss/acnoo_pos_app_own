import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../services/language/lang_keys.dart';
import '../controllers/product_warranty_controller.dart';

class ProductWarrantyView extends GetView<ProductWarrantyController> {
  const ProductWarrantyView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LangKeys.checkProductWarranty.tr)),
      body: AcnooScaffoldContainer(
        topBar: Padding(
          padding: REdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: AcnooInputDecoration.kSearchTextField.copyWith(
                  hintText: 'Search Product Article  Number...',
                  prefixIcon: Icon(UniconsLine.search),
                ),
              ),
              RSizedBox.vertical(24),
              Text(
                'Recent Search',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
        ),
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: 20),
          itemCount: 15,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
            child: ProductWarrantyCard(
              productName: 'Running Sports',
              brand: 'Nike',
              articleCode: 'TR600${index + 1}',
              expiryDate: DateTime.now(),
              salesPrice: 550,
              stockQty: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class ProductWarrantyCard extends StatelessWidget {
  const ProductWarrantyCard({
    Key? key,
    this.onTap,
    required this.productName,
    required this.brand,
    required this.articleCode,
    required this.salesPrice,
    this.discountPrice,
    required this.stockQty,
    required this.expiryDate,
  }) : super(key: key);
  final Function()? onTap;
  final String productName;
  final String brand;
  final dynamic articleCode;
  final DateTime expiryDate;
  final double salesPrice;
  final double? discountPrice;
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
                Text(
                  'Brand',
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
                  "Code : $articleCode",
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                    color: AcnooAppColors.kParagraphColor,
                  ),
                ),
                Text(
                  '$brand',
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
                      'Sales Price',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text(
                      '${AcnooUtils.businessCurrency}${salesPrice.toStringAsFixed(0)}',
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
                      'Expire Date',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text(
                      DateFormat('dd MMM yyyy').format(expiryDate),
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
