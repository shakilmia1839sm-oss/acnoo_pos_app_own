import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    // final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.fromLTRB(_screenXPadding, 0, _screenXPadding, 10),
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
                    ? const SizedBox.shrink()
                    : Text(
                        LangKeys.free.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          color: AcnooAppColors.k02,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
              ],
            ),
            const RSizedBox(height: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility(
                  visible: articleCode != null,
                  child: Text(
                    "${LangKeys.itemCode.tr}: $articleCode",
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 12.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                ),
                freeQty <= 0
                    ? const SizedBox.shrink()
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
                      LangKeys.purchasePrice.tr,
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
                      LangKeys.salePrices.tr,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text:
                            '${AcnooUtils.businessCurrency}${(AcnooUtils.numberFormatter(
                          inputNumber: discountPrice ?? salesPrice,
                        ))} ',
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
                      LangKeys.stock.tr,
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
