import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../widgets/constants.dart';
import '../../widgets/online_store_product_card.dart';
import '../controllers/all_online_store_item_controller.dart';

class AllOnlineStoreItemView extends GetView<AllOnlineStoreItemController> {
  const AllOnlineStoreItemView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All Items')),
      body: AcnooScaffoldContainer(
        topBar: Padding(
          padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
          child: TextFormField(
            decoration: AcnooInputDecoration.kSearchTextField.copyWith(
              prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
              hintText: 'Search here...',
              suffixIcon: InkResponse(
                onTap: () => Get.bottomSheet(
                  AllOnlineStoreItemBottomSheet(),
                  backgroundColor: AcnooAppColors.kWhite,
                  isScrollControlled: false,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                ),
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
                    MdiIcons.tuneVariant,
                    color: AcnooAppColors.kWhite,
                    size: 24.sp,
                  ),
                ),
              ),
            ),
          ),
        ),
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: 24),
          itemCount: 15,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(top: index == 0 ? 16 : 0, bottom: 16),
            child: StoreProductCard(),
          ),
        ),
      ),
    );
  }
}

class AllOnlineStoreItemBottomSheet extends StatelessWidget {
  const AllOnlineStoreItemBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AllOnlineStoreItemController>(
      init: AllOnlineStoreItemController(),
      builder: (controller) => Column(
        children: [
          Container(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                InkWell(
                  onTap: () => Get.close(1),
                  child: Icon(Icons.close, size: 24.sp),
                )
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: REdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField2(
                    dropdownStyleData: DropdownStyleData(width: 366.w),
                    hint: Text('Select One'),
                    decoration: InputDecoration(labelText: 'Select Category'),
                    items: [],
                    onChanged: (value) {},
                  ),
                  RSizedBox.vertical(24),
                  Text(
                    'Sort by',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  ...List.generate(
                    controller.sortBy.length,
                    (index) => InkWell(
                      onTap: () => controller.selectedSortBy.value =
                          controller.sortBy[index],
                      child: Container(
                        padding: REdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AcnooAppColors.kLine),
                          ),
                        ),
                        child: Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.sortBy[index],
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 16.spMax),
                              ),
                              controller.selectedSortBy.value ==
                                      controller.sortBy[index]
                                  ? Icon(
                                      MdiIcons.check,
                                      color: AcnooAppColors.kPrimary,
                                    )
                                  : SizedBox()
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: REdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Get.close(1),
                    style: AcnooButtonStyle.kSecondaryButton.copyWith(
                      foregroundColor:
                          MaterialStateProperty.all(AcnooAppColors.k06),
                      backgroundColor: MaterialStateProperty.all(
                        AcnooAppColors.k06.withOpacity(0.1),
                      ),
                      shape: MaterialStateProperty.all(
                        RoundedRectangleBorder(
                          side: BorderSide(
                            color: AcnooAppColors.k06,
                            width: 1.25,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    child: Text('Cancel'),
                  ),
                ),
                RSizedBox(width: 18),
                Expanded(
                  child: TextButton(
                    onPressed: () {},
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Apply'),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
