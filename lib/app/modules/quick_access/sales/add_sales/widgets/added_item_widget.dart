import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../widgets/constants.dart';

class AddedItemWidget extends StatelessWidget {
  const AddedItemWidget(
      {Key? key,
      required this.serialNo,
      required this.showItemName,
      required this.showItemPrice,
      required this.showItemQty,
      required this.showItemDiscount,
      required this.showItemTax})
      : super(key: key);

  final int serialNo;
  final bool showItemName;
  final bool showItemPrice;
  final bool showItemQty;
  final bool showItemDiscount;
  final bool showItemTax;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AcnooAppColors.kbg2,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: AcnooAppColors.kLine,
          strokeAlign: BorderSide.strokeAlignInside,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          //Item Title & Price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: REdgeInsets.symmetric(horizontal: 8),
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
                      'Watch',
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(fontSize: 18.sp),
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: showItemPrice,
                child: Text(
                  '\$2000.00',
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
                  '10 Pc’s x 200 = \$2000.00',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.sp,
                    color: AcnooAppColors.k03,
                  ),
                )
              ],
            ),
          ),
          RSizedBox(height: 8),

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
    );
  }
}
