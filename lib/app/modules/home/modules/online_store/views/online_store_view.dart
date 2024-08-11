import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/home/modules/online_store/widgets/online_store_drawer_settings.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../online_store/widgets/online_store_product_card.dart';
import '../controllers/online_store_controller.dart';

class OnlineStoreView extends GetView<OnlineStoreController> {
  const OnlineStoreView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Map<String, Color> summaryContainer = {
      LangKeys.totalItem.tr: Color(0xffFFD6D6),
      LangKeys.totalOrder.tr: Color(0xffD5EFFD),
      LangKeys.orderPending.tr: Color(0xffE3E1FC),
      LangKeys.orderConfirmed.tr: Color(0xffFFE8CC),
      LangKeys.orderDelivered.tr: Color(0xffCCEFD2),
      LangKeys.orderCancelled: Color(0xffFFD6D6),
    };

    return Obx(
      () => Scaffold(
        key: controller.scaffoldKey,
        appBar: AppBar(
          leading: SizedBox(),
          leadingWidth: 24.w,
          title: Text(LangKeys.onlineStore.tr),
          actions: [
            controller.hasStore.value
                ? InkResponse(
                    onTap: () =>
                        controller.scaffoldKey.currentState?.openEndDrawer(),
                    child: Container(
                      height: 40.h,
                      width: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kWhite.withOpacity(0.15),
                        border: Border.all(
                          color: AcnooAppColors.kWhite.withOpacity(0.20),
                        ),
                      ),
                      child: Icon(IconlyBold.setting),
                    ),
                  ).marginOnly(right: 16.w)
                : SizedBox(),
          ],
        ),
        endDrawer: OnlineStoreDrawerSettings(),
        body: AcnooScaffoldContainer(
          child: !controller.hasStore.value
              ? EmptyOnlineStore()
              : SingleChildScrollView(
                  padding: REdgeInsets.all(24),
                  child: Column(
                    children: [
                      //Store Overview Card
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          border: Border.all(color: AcnooAppColors.kLine),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            //Store Info
                            Padding(
                              padding: REdgeInsets.fromLTRB(10, 10, 10, 22),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //Store logo
                                  RSizedBox(
                                    height: 70,
                                    width: 70,
                                    child: Stack(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: AcnooAppColors.kPrimary,
                                            ),
                                            image: controller
                                                        .businessLogo.value ==
                                                    null
                                                ? DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: AssetImage(
                                                        'assets/images/acnoo_assets/profile_image.jpg'),
                                                  )
                                                : DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: FileImage(controller
                                                        .businessLogo.value!),
                                                  ),
                                          ),
                                        ),
                                        Positioned(
                                          right: 0,
                                          bottom: 0,
                                          child: InkWell(
                                            onTap: () => Get.dialog(
                                              AcnooImagePickerPopup(
                                                galleryImage: () => controller
                                                    .handleBusinessLogoUpdate(
                                                  isCamera: false,
                                                  fileImage:
                                                      controller.businessLogo,
                                                ),
                                                cameraImage: () => controller
                                                    .handleBusinessLogoUpdate(
                                                  isCamera: true,
                                                  fileImage:
                                                      controller.businessLogo,
                                                ),
                                              ),
                                            ),
                                            child: Container(
                                              height: 24.h,
                                              width: 24.h,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: AcnooAppColors.kWhite,
                                                border: Border.all(
                                                  color:
                                                      AcnooAppColors.kPrimary,
                                                  width: 2.5,
                                                  strokeAlign: BorderSide
                                                      .strokeAlignOutside,
                                                ),
                                              ),
                                              child: Icon(
                                                IconlyBold.edit,
                                                size: 16.spMax,
                                                color: AcnooAppColors.kPrimary,
                                              ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  RSizedBox.horizontal(10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          LangKeys.doeStore.tr,
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          LangKeys.shareYourOnlineStoreInSocialMedia.tr,
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                                  fontSize: 16.sp,
                                                  color: AcnooAppColors
                                                      .kParagraphColor),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),

                            //Actions
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding:
                                        REdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          color: AcnooAppColors.kLine,
                                        ),
                                        right: BorderSide(
                                          color: AcnooAppColors.kLine,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          MdiIcons.eye,
                                          size: 20.spMax,
                                          color: AcnooAppColors.kPrimary,
                                        ),
                                        RSizedBox.horizontal(8),
                                        Text(
                                          LangKeys.preview.tr,
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 20.sp,
                                            color: AcnooAppColors.kPrimary,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    padding:
                                        REdgeInsets.symmetric(vertical: 10),
                                    color: AcnooAppColors.kPrimary,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          MdiIcons.shareOutline,
                                          size: 20.spMax,
                                          color: AcnooAppColors.kWhite,
                                        ),
                                        RSizedBox.horizontal(8),
                                        Text(
                                          LangKeys.shareStore.tr,
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 20.sp,
                                            color: AcnooAppColors.kWhite,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Filters
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LangKeys.reports.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          DropdownButton2(
                            underline: SizedBox(),
                            customButton: Container(
                              margin: REdgeInsets.symmetric(vertical: 14),
                              padding: REdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AcnooAppColors.kLine,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                      controller.selectedFilterFrequency.value),
                                  RSizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    size: 16.sp,
                                    color: AcnooAppColors.k03,
                                  ),
                                ],
                              ),
                            ),
                            dropdownStyleData: DropdownStyleData(
                              width: 135,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax,
                                color: AcnooAppColors.kParagraphColor),
                            value: controller.selectedFilterFrequency.value,
                            items: controller.filterFrequency
                                .map(
                                  (e) => DropdownMenuItem(
                                      child: Text(e), value: e),
                                )
                                .toList(),
                            onChanged: (value) {
                              controller.selectedFilterFrequency.value = value!;
                              controller.update();
                            },
                          ),
                        ],
                      ),

                      //Store Item Overview
                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          childAspectRatio: 180 / 80,
                          crossAxisCount: 2,
                          mainAxisSpacing: 10.h,
                          crossAxisSpacing: 10.w,
                        ),
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: summaryContainer.length,
                        itemBuilder: (context, index) => Container(
                          padding: REdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: summaryContainer.values.toList()[index],
                            borderRadius: BorderRadiusDirectional.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${(index + 1) * (10 * 2)}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 20.spMax,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              RSizedBox.vertical(4),
                              Text(
                                summaryContainer.keys.toList()[index],
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Manage Order Button
                      InkWell(
                        onTap: () => Get.toNamed('/manage-store-order'),
                        child: Container(
                          padding: REdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AcnooAppColors.kPrimary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                LangKeys.manageOrders.tr,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                    fontWeight: FontWeight.w600,
                                    color: AcnooAppColors.kWhite),
                              ),
                              Icon(
                                UniconsLine.angle_right,
                                size: 24.spMax,
                                color: AcnooAppColors.kWhite,
                              )
                            ],
                          ),
                        ),
                      ),
                      RSizedBox.vertical(24),

                      //Store Items
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LangKeys.items.tr,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18.spMax,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text.rich(
                            TextSpan(
                              text: LangKeys.seeAll.tr,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap =
                                    () => Get.toNamed('/all-online-store-item'),
                            ),
                          )
                        ],
                      ),
                      RSizedBox.vertical(8),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            15,
                            (index) => Padding(
                              padding: REdgeInsets.only(right: 16),
                              child: StoreProductCard(),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class EmptyOnlineStore extends StatelessWidget {
  const EmptyOnlineStore({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 200.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/acnoo_assets/empty_online_store.png',
                ),
              ),
            ),
          ),
          RSizedBox.vertical(24),
          InkWell(
            onTap: () => Get.toNamed('/add-new-store'),
            child: Container(
              height: 48.h,
              width: 182.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AcnooAppColors.kPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '+ ${LangKeys.createStore.tr}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  color: AcnooAppColors.kWhite,
                  fontSize: 18.spMax,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
