import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';
import '../widget/pricing_tab.dart';
import '../widget/product_settings_drawer.dart';
import '../widget/stock_tab.dart';

class AddNewProductView extends GetView<AddNewProductController> {
  const AddNewProductView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => Scaffold(
        key: controller.scaffoldKey,
        appBar: AppBar(
          title: Text('Add New Product'),
          actions: [
            Row(
              children: [
                Visibility(
                  visible: controller.productImages.isEmpty,
                  child: IconButton(
                    onPressed: () => Get.dialog(
                      AcnooImagePickerPopup(
                        galleryImage: () async =>
                            await controller.addProductImage(false),
                        cameraImage: () async =>
                            await controller.addProductImage(true),
                      ),
                      transitionDuration: Duration.zero,
                      transitionCurve: Curves.linear,
                    ),
                    icon: Image.asset(
                      'assets/images/acnoo_assets/camera.png',
                      height: 24.h,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () =>
                      controller.scaffoldKey.currentState?.openEndDrawer(),
                  icon: Icon(
                    IconlyLight.setting,
                    size: 24.spMax,
                  ),
                )
              ],
            ),
          ],
        ),

        //Action Button
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () {},
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Save & Publish'),
          ),
        ),

        endDrawer: ProductSettingsDrawer(),

        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Product Images
                Visibility(
                  visible: controller.productImages.isNotEmpty,
                  child: SingleChildScrollView(
                    padding: REdgeInsets.all(24),
                    reverse: true,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(
                          controller.productImages.length,
                          (index) => Padding(
                            padding: REdgeInsets.only(right: 12),
                            child: Container(
                              height: 64.h,
                              width: 64.h,
                              alignment: Alignment.topRight,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: FileImage(
                                        controller.productImages[index]!)),
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: AcnooAppColors.kPrimary
                                        .withOpacity(0.10)),
                              ),
                              child: InkWell(
                                onTap: () => Get.dialog(
                                  ShowRemoveAlert(
                                    msg:
                                        'Are you sure you want to delete this photo?',
                                    onCancel: () => Get.close(1),
                                    onYes: () {
                                      controller.productImages.removeAt(index);
                                      controller.update();
                                      Get.close(1);
                                    },
                                  ),
                                ),
                                child: Icon(
                                  MdiIcons.closeCircleOutline,
                                  color: AcnooAppColors.k06,
                                  size: 20.spMax,
                                ),
                              ),
                            ),
                          ),
                        ).reversed,

                        //Add Image Button
                        InkWell(
                          onTap: () => Get.dialog(
                            AcnooImagePickerPopup(
                              galleryImage: () async =>
                                  await controller.addProductImage(false),
                              cameraImage: () async =>
                                  await controller.addProductImage(true),
                            ),
                          ),
                          child: Container(
                            height: 64.h,
                            width: 64.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border:
                                  Border.all(color: AcnooAppColors.kPrimary),
                            ),
                            child: Icon(
                              Icons.add,
                              color: AcnooAppColors.kPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                //Basic Info
                Padding(
                  padding: REdgeInsets.fromLTRB(
                      24, controller.productImages.isEmpty ? 24 : 0, 24, 0),
                  child: Column(
                    children: [
                      //Product Name
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Product name*',
                          hintText: 'Enter Product Name',
                        ),
                      ),
                      RSizedBox(height: 20),

                      //Product Category
                      Visibility(
                        visible: controller
                            .drawerSettings['Items Section']!['Item Category']!
                            .value,
                        child: Column(
                          children: [
                            DropdownButtonFormField2(
                              hint: Text(
                                'Select Category',
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(fontSize: 14.spMax),
                              ),
                              decoration: InputDecoration(
                                labelText: 'Product category*',
                              ),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  color: AcnooAppColors.k02),
                              iconStyleData: IconStyleData(
                                  icon: Icon(UniconsLine.angle_down)),
                              dropdownStyleData: DropdownStyleData(
                                width: 366.w,
                                maxHeight: 300.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6)),
                              ),
                              items: [
                                DropdownMenuItem(
                                  enabled: false,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Select Category',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 16.spMax,
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                      Text.rich(
                                        TextSpan(
                                          text: '+ Add New',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 14.spMax,
                                            color: AcnooAppColors.kPrimary,
                                          ),

                                          //TODO:Add Navigation later
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () =>
                                                Get.toNamed('/category-list'),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                              onChanged: (value) {},
                            ),
                            RSizedBox(height: 20),
                          ],
                        ),
                      ),

                      //Article Code
                      Visibility(
                        visible: controller
                            .drawerSettings['Items Section']![
                                'Barcode scanning for items']!
                            .value,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 5,
                                  child: TextFormField(
                                    cursorColor: AcnooAppColors.kPrimary,
                                    style: AcnooTextStyle.kSubtitleText
                                        .copyWith(fontSize: 16.sp),
                                    decoration: InputDecoration(
                                        labelText: 'Article Code*',
                                        hintText: 'Enter Code'),
                                  ),
                                ),
                                RSizedBox(width: 14),
                                Expanded(
                                  flex: 1,
                                  child: InkResponse(
                                    //TODO: Navigate to Add Party View
                                    onTap: () =>
                                        print('Navigate to Add Party View'),
                                    child: Container(
                                      height: 54.h,
                                      width: 54.h,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AcnooAppColors
                                                .kTextFiledBorder),
                                        borderRadius:
                                            BorderRadius.circular(4.r),
                                      ),
                                      child: Icon(MdiIcons.barcodeScan,
                                          size: 24.sp,
                                          color: AcnooAppColors.kPrimary),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox(height: 20),
                          ],
                        ),
                      ),

                      //Brand & Model Name
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField2(
                              hint: Text('Select brand'),
                              decoration: InputDecoration(labelText: 'Brand'),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.sp,
                                color: AcnooAppColors.k02,
                              ),
                              iconStyleData: IconStyleData(
                                  icon: Icon(UniconsLine.angle_down)),
                              dropdownStyleData: DropdownStyleData(
                                width: 175.w,
                                maxHeight: 300.h,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6)),
                              ),
                              items: [
                                DropdownMenuItem(
                                  enabled: false,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '#',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 16.spMax,
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                      Text.rich(
                                        TextSpan(
                                          text: '+ Add New',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 14.spMax,
                                            color: AcnooAppColors.kPrimary,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () =>
                                                Get.toNamed('/brand-list'),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                              onChanged: (value) {},
                            ),
                          ),
                          RSizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Model Name',
                                hintText: 'Enter model',
                              ),
                            ),
                          ),
                        ],
                      ),
                      RSizedBox(height: 20),

                      //Weight & Size
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Product Weight',
                                hintText: 'Enter weight',
                              ),
                            ),
                          ),
                          RSizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Product Size',
                                hintText: 'Enter size',
                              ),
                            ),
                          ),
                        ],
                      ),
                      RSizedBox(height: 20),

                      //Color & Capacity
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Product Color',
                                hintText: 'Enter Color',
                              ),
                            ),
                          ),
                          RSizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Product Capacity',
                                hintText: 'Enter Capacity',
                              ),
                            ),
                          ),
                        ],
                      ),
                      RSizedBox(height: 20),

                      // Type & Warranty
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                labelText: 'Product Type',
                                hintText: 'Enter Type',
                              ),
                            ),
                          ),
                          RSizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Product Warranty',
                                hintText: 'Select Date',
                                suffixIcon: Icon(IconlyLight.calendar),
                              ),
                              onTap: () => showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2023),
                                lastDate: DateTime(2024),
                              ),
                            ),
                          ),
                        ],
                      ),
                      RSizedBox(height: 20),
                    ],
                  ),
                ),

                //Additional Info
                DecoratedBox(
                  decoration: BoxDecoration(color: AcnooAppColors.kbg),
                  child: TabBar(
                    controller: controller.tabController,
                    indicator: BoxDecoration(
                      color: AcnooAppColors.kbg,
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kPrimary,
                          width: 1.5,
                        ),
                      ),
                    ),
                    labelColor: AcnooAppColors.kPrimary,
                    unselectedLabelColor: AcnooAppColors.k03,
                    tabs: [
                      Tab(text: 'Stock'),
                      Tab(text: 'Pricing'),
                    ],
                  ),
                ),
                Padding(
                  padding: REdgeInsets.all(24),
                  child: controller.tabController.index == 0
                      ? StockTab()
                      : PricingTab(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
