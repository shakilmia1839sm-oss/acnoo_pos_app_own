import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../widgets/constants.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    this.onTap,
    required this.productName,
    required this.freeQty,
    required this.articleCode,
    required this.purchasePrice,
    required this.salesPrice,
    this.discountPrice,
    required this.stockQty,
    this.lowStockQty,
  });
  final Function()? onTap;
  final String productName;
  final num freeQty;
  final dynamic articleCode;
  final num purchasePrice;
  final num salesPrice;
  final num? discountPrice;
  final num stockQty;
  final num? lowStockQty;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.fromLTRB(24, 0, 24, 10),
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
                Visibility(
                  visible: articleCode != null,
                  child: Text(
                    "Item Code: $articleCode",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 12.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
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
            const RSizedBox(height: 14),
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
                      '${AcnooUtils.businessCurrency}${AcnooUtils.numberFormatter(inputNumber: purchasePrice)}',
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
                        text: '${AcnooUtils.businessCurrency}${(
                          AcnooUtils.numberFormatter(
                            inputNumber: discountPrice ?? salesPrice,
                          ),
                        )} ',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.k02,
                        ),
                        children: [
                          TextSpan(
                            text: discountPrice == null
                                ? null
                                : "${AcnooUtils.businessCurrency}${salesPrice.toStringAsFixed(2)}",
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
                      AcnooUtils.numberFormatter(
                        inputNumber: stockQty,
                        decimalPlaces: 0,
                      ),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                        color: stockQty <= (lowStockQty ?? 0)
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
