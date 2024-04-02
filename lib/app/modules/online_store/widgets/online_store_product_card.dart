import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../widgets/common_widgets.dart';
import '../../../widgets/constants.dart';
import '../../home/modules/online_store/controllers/online_store_controller.dart';

class StoreProductCard extends StatelessWidget {
  const StoreProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnlineStoreController>(
      builder: (controller) => Container(
        height: 95.h,
        width: 320.w,
        padding: REdgeInsets.fromLTRB(8, 8, 10, 8),
        decoration: BoxDecoration(
          color: AcnooAppColors.kWhite,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AcnooAppColors.kLine),
        ),
        child: Row(
          children: [
            //Product Image
            Container(
              height: 74.h,
              width: 74.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    'assets/images/acnoo_assets/demo_product.png',
                  ),
                ),
              ),
            ),
            RSizedBox.horizontal(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Product Name
                  Text(
                    'Lapel Neck Blazer Dress',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 14.spMax,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  RSizedBox.vertical(4),

                  //Price & Discount
                  Row(
                    children: [
                      Text(
                        '${AcnooUtils.businessCurrency}500',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14.spMax,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RSizedBox.horizontal(4),
                      Visibility(
                        visible: controller
                            .drawerSettings['Store Settings']!['Item Discount']!
                            .value,
                        child: Row(
                          children: [
                            Text(
                              '${AcnooUtils.businessCurrency}550',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 12.spMax,
                                color: AcnooAppColors.kParagraphColor,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            RSizedBox.horizontal(4),
                            Text(
                              '-20',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 12.spMax,
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.k06,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Visibility(
                        visible: controller
                            .drawerSettings['Store Settings']!['In Stock']!
                            .value,
                        child: Text.rich(
                          TextSpan(
                            text: 'In Stock: ',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            children: [
                              TextSpan(
                                text: '500',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.k09,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          AcnooSwitch.small(
                            value: true,
                            onChanged: (value) {},
                            customPadding: EdgeInsets.zero,
                          ),
                          RSizedBox.horizontal(4),
                          PopupMenuButton(
                            child: Icon(
                              MdiIcons.dotsVertical,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(
                                      IconlyLight.edit,
                                      size: 16.spMax,
                                    ),
                                    RSizedBox.horizontal(8),
                                    Text(
                                      'Edit',
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(fontSize: 13.spMax),
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(
                                      MdiIcons.shareOutline,
                                      size: 16.spMax,
                                    ),
                                    RSizedBox.horizontal(8),
                                    Text(
                                      'Share',
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(fontSize: 13.spMax),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          )
                        ],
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
