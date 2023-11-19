import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';

class AddedItemWidget extends StatelessWidget {
  const AddedItemWidget(
      {Key? key,
      this.onTap,
      required this.serialNo,
      required this.productName,
      required this.salePrice,
      required this.selectedQty,
      required this.productUnit,
      required this.freeQty,
      required this.discount,

      //Visible Settings
      required this.showItemName,
      required this.showItemPrice,
      required this.showItemQty,
      required this.showFreeQty,
      required this.showItemDiscount,
      required this.showItemTax})
      : super(key: key);

  //Product Property
  final void Function()? onTap;
  final int serialNo;
  final String productName;
  final int salePrice;
  final int selectedQty;
  final String? productUnit;
  final int freeQty;
  final int discount;

  //Visible Settings
  final bool showItemName;
  final bool showItemPrice;
  final bool showItemQty;
  final bool showFreeQty;
  final bool showItemDiscount;
  final bool showItemTax;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: REdgeInsets.all(8),
        color: AcnooAppColors.kbg,
        child: Column(
          children: [
            //Item Title & Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      // padding: REdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        // color: AcnooAppColors.kWhite,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '#$serialNo',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, fontWeight: FontWeight.w500),
                      ),
                    ),
                    RSizedBox(width: 4),
                    Visibility(
                      visible: showItemName,
                      child: Text(
                        '$productName',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 18.sp),
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: showItemPrice,
                  child: Text(
                    '\$${salePrice}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
              ],
            ),
            RSizedBox(height: 8),

            //Item Subtotal
            Visibility(
              visible: showItemQty,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Item Subtotal',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ),
                  Text(
                    '${selectedQty}${productUnit != null ? " ${productUnit}" : ''} x ${salePrice} = \$${(selectedQty * salePrice).toStringAsFixed(2)}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  )
                ],
              ).marginOnly(bottom: 8.h),
            ),

            //Item Free Qty
            Visibility(
              visible: showFreeQty,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Free Qty',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ),
                  Text(
                    '${freeQty} ${productUnit}',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  )
                ],
              ).marginOnly(bottom: 8.h),
            ),

            //Discount
            Visibility(
              visible: showItemDiscount,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Discount (%) 0',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k05,
                        ),
                      ),
                      Text(
                        '\$0',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.sp,
                          color: AcnooAppColors.k05,
                        ),
                      )
                    ],
                  ),
                  RSizedBox(height: 8),
                ],
              ),
            ),

            //Tax
            Visibility(
              visible: showItemTax,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tax: 0%',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  ),
                  Text(
                    '\$0',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.sp,
                      color: AcnooAppColors.k03,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
