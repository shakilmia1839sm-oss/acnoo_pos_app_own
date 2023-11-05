import 'package:electronics_pos/app/data/products/products/products_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../widgets/constants.dart';

class SearchDropdownItem extends StatelessWidget {
  const SearchDropdownItem({Key? key, required this.product}) : super(key: key);
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RSizedBox(
                width: 250,
                child: Text(
                  product.name!,
                  overflow: TextOverflow.ellipsis,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              RSizedBox.vertical(4),
              Text(
                "Purchase: \$${product.purchasePrice}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color: AcnooAppColors.k03,
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Sale: \$${product.salePrice}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color: AcnooAppColors.k03,
                ),
              ),
              RSizedBox.vertical(4),
              Text.rich(
                TextSpan(
                  text: ' Stock: ',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 13.sp,
                    color: AcnooAppColors.k03,
                  ),
                  children: [
                    TextSpan(
                      text: "${product.quantity}",
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AcnooAppColors.k09,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
