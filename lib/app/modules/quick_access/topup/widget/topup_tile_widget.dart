import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../widgets/constants.dart';

enum TopUpOfferTypes { Internet, Minutes, SMS, Bundle }

class TopupTileWidget extends StatelessWidget {
  const TopupTileWidget({
    Key? key,
    required this.title,
    required this.price,
    required this.duration,
    required this.hasCashback,
    required this.cashbackAmount,
    required this.offerTypes,
    this.onTap,
  }) : super(key: key);
  final String title;
  final int price;
  final String duration;
  final bool hasCashback;
  final int cashbackAmount;
  final TopUpOfferTypes offerTypes;
  final Function()? onTap;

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
              color: Colors.black.withOpacity(0.10),
              blurRadius: 2.5,
              spreadRadius: 0.5,
            ),
          ],
        ),
        child: Row(
          children: [
            //Cashback Badge
            Visibility(
              visible: hasCashback,
              child: Container(
                height: 48.h,
                width: 48.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/acnoo_assets/topup_cashback.png',
                    ),
                  ),
                ),
              ).marginOnly(right: 14.w),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Name & Duration
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            switch (offerTypes) {
                              TopUpOfferTypes.Internet => FeatherIcons.globe,
                              TopUpOfferTypes.Minutes =>
                                FeatherIcons.smartphone,
                              TopUpOfferTypes.SMS => IconlyLight.chat,
                              TopUpOfferTypes.Bundle => Icons.discount_outlined,
                            },
                            size: 16.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                          RSizedBox.horizontal(4),
                          Text(
                            '$title',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          )
                        ],
                      ),
                      RSizedBox.vertical(4),
                      Row(
                        children: [
                          Icon(
                            MdiIcons.clockOutline,
                            size: 16.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                          RSizedBox.horizontal(4),
                          Text(
                            '$duration',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          )
                        ],
                      ),
                    ],
                  ),

                  //Price & Cashback Amount
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            '৳$price',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.kPrimary,
                            ),
                          )
                        ],
                      ),
                      Visibility(
                        visible: hasCashback,
                        child: Row(
                          children: [
                            Icon(
                              IconlyLight.star,
                              size: 16.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            RSizedBox.horizontal(4),
                            Text(
                              '${cashbackAmount}Tk Cashback',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            )
                          ],
                        ).marginOnly(top: 4.h),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
