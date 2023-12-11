import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';
import '../widget/variation_tile.dart';
import '../widget/pricing_tab.dart';
import '../widget/product_settings_drawer.dart';
import '../widget/stock_tab.dart';

class AddNewProductView extends StatelessWidget {
  const AddNewProductView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title: Text(
                controller.isEditMode ? 'Edit Product' : 'Add New Product'),
            actions: [
              Row(
                children: [
                  Visibility(
                    visible: controller.isEditMode
                        ? controller.oldImages.isEmpty
                        : controller.productImages.isEmpty,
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
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AcnooAppColors.kWhite,
            child: TextButton(
              onPressed: () {
                if (controller.formKey.currentState!.validate()) {
                  controller.isEditMode
                      ? controller.handleEditing(
                          loadingWidget: Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: AcnooAppColors.kPrimary,
                              size: 50,
                            ),
                          ),
                        )
                      : controller.handleAddProduct(
                          loadingWidget: Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: AcnooAppColors.kPrimary,
                              size: 50,
                            ),
                          ),
                        );
                }
                controller.update();
                // print(controller.dataList.length);
              },
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Save & Publish'),
            ),
          ),

          endDrawer: ProductSettingsDrawer(controller: controller),

          body: AcnooScaffoldContainer(
            child: controller.isLoading.value
                ? Center(
                    child: LoadingAnimationWidget.inkDrop(
                      color: AcnooAppColors.kPrimary,
                      size: 50,
                    ),
                  )
                : SingleChildScrollView(
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Product Images
                          Visibility(
                            visible: controller.isEditMode
                                ? controller.oldImages.isNotEmpty ||
                                    controller.productImages.isNotEmpty
                                : controller.productImages.isNotEmpty,
                            child: SingleChildScrollView(
                              padding: REdgeInsets.all(20),
                              reverse: true,
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ...List.generate(
                                      controller.isEditMode
                                          ? (controller.oldImages.length +
                                              controller.productImages.length)
                                          : controller.productImages.length,
                                      (index) {
                                    List images = [];
                                    if (controller.isEditMode) {
                                      images.addAll(controller.oldImages);
                                      images.addAll(controller.productImages);
                                    } else {
                                      images.addAll(controller.productImages);
                                    }
                                    final image = images[index];

                                    return Padding(
                                      padding: REdgeInsets.only(right: 12),
                                      child: Container(
                                        height: 64.h,
                                        width: 64.h,
                                        alignment: Alignment.topRight,
                                        decoration: BoxDecoration(
                                          image: image.runtimeType == String
                                              ? DecorationImage(
                                                  image: NetworkImage(
                                                    controller.apiConf
                                                            .imageBaseUrl +
                                                        image,
                                                  ),
                                                  fit: BoxFit.cover,
                                                )
                                              : DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image:
                                                      FileImage(images[index]!),
                                                ),
                                          borderRadius:
                                              BorderRadius.circular(5),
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
                                                if (image.runtimeType ==
                                                    String) {
                                                  controller.oldImages
                                                      .remove(image);
                                                } else {
                                                  controller.productImages
                                                      .remove(image);
                                                }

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
                                    );
                                  }),

                                  //Add Image Button
                                  InkWell(
                                    onTap: () => Get.dialog(
                                      AcnooImagePickerPopup(
                                        galleryImage: () async =>
                                            await controller
                                                .addProductImage(false),
                                        cameraImage: () async =>
                                            await controller
                                                .addProductImage(true),
                                      ),
                                    ),
                                    child: Container(
                                      height: 64.h,
                                      width: 64.h,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                            color: AcnooAppColors.kPrimary),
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
                                20,
                                controller.productImages.isEmpty ? 24 : 0,
                                20,
                                0),
                            child: Column(
                              children: [
                                // Product Name
                                TextFormField(
                                  controller: controller.productNameController,
                                  decoration: InputDecoration(
                                    labelText: 'Product name*',
                                    hintText: 'Enter Product Name',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please Enter ProductName";
                                    }
                                    return null;
                                  },
                                ),

                                // SearchField<ProductVariationModel>(
                                //   searchInputDecoration: InputDecoration(
                                //     labelText: 'Product Name',
                                //     hintText: 'Enter product name',
                                //   ),
                                //   maxSuggestionsInViewPort: 4,
                                //   scrollbarAlwaysVisible: false,
                                //   offset: Offset(0, kToolbarHeight),
                                //   itemHeight: (57 + 10).h,
                                //   emptyWidget: Padding(
                                //     padding: REdgeInsets.symmetric(
                                //         horizontal: 16, vertical: 10),
                                //     child: Row(
                                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //       children: [
                                //         Text(
                                //           'Product not found',
                                //           style: AcnooTextStyle.kSubtitleText.copyWith(
                                //             fontSize: 15.sp,
                                //             fontWeight: FontWeight.w500,
                                //             color: AcnooAppColors.k02,
                                //           ),
                                //         ),
                                //         Row(
                                //           children: [
                                //             Icon(
                                //               Icons.add_circle,
                                //               color: AcnooAppColors.kPrimary,
                                //               size: 20.sp,
                                //             ),
                                //             RSizedBox(width: 4),
                                //             Text(
                                //               'Add New',
                                //               style:
                                //                   AcnooTextStyle.kSubtitleText.copyWith(
                                //                 fontSize: 15.sp,
                                //                 fontWeight: FontWeight.w500,
                                //                 color: AcnooAppColors.kPrimary,
                                //               ),
                                //             ),
                                //           ],
                                //         )
                                //       ],
                                //     ),
                                //   ),
                                //   suggestions: [
                                //     //First Item
                                //     SearchFieldListItem(
                                //       '',
                                //       item: null,
                                //       child: Padding(
                                //         padding: REdgeInsets.symmetric(
                                //             horizontal: 16, vertical: 10),
                                //         child: Row(
                                //           mainAxisAlignment:
                                //               MainAxisAlignment.spaceBetween,
                                //           children: [
                                //             Text(
                                //               'Showing saved Parties',
                                //               style:
                                //                   AcnooTextStyle.kSubtitleText.copyWith(
                                //                 fontSize: 15.sp,
                                //                 fontWeight: FontWeight.w500,
                                //                 color: AcnooAppColors.k02,
                                //               ),
                                //             ),
                                //             InkWell(
                                //               onTap: () =>
                                //                   Get.toNamed('/add-product-variation'),
                                //               child: Row(
                                //                 children: [
                                //                   Icon(
                                //                     Icons.add_circle,
                                //                     color: AcnooAppColors.kPrimary,
                                //                     size: 20.sp,
                                //                   ),
                                //                   RSizedBox(width: 4),
                                //                   Text(
                                //                     'Add New',
                                //                     style: AcnooTextStyle.kSubtitleText
                                //                         .copyWith(
                                //                       fontSize: 15.sp,
                                //                       fontWeight: FontWeight.w500,
                                //                       color: AcnooAppColors.kPrimary,
                                //                     ),
                                //                   ),
                                //                 ],
                                //               ),
                                //             )
                                //           ],
                                //         ),
                                //       ),
                                //     ),

                                //     //Product List
                                //     ...List.generate(
                                //       controller.productVariationList.length,
                                //       (index) =>
                                //           SearchFieldListItem<ProductVariationModel>(
                                //         controller
                                //             .productVariationList[index].productName,
                                //         item: controller.productVariationList[index],
                                //         child: Padding(
                                //           padding: REdgeInsets.fromLTRB(16, 6, 16, 0),
                                //           child: Container(
                                //             child: Row(
                                //               children: [
                                //                 Column(
                                //                   crossAxisAlignment:
                                //                       CrossAxisAlignment.start,
                                //                   children: [
                                //                     Text(
                                //                       controller
                                //                           .productVariationList[index]
                                //                           .productName,
                                //                       style: AcnooTextStyle.kSubtitleText
                                //                           .copyWith(
                                //                         fontSize: 16.spMax,
                                //                         fontWeight: FontWeight.w500,
                                //                       ),
                                //                     ),

                                //                     //Product Variation
                                //                     RSizedBox(
                                //                       width: 250,
                                //                       child: Text.rich(
                                //                         TextSpan(
                                //                           text: controller
                                //                                   .productVariationList[
                                //                                       index]
                                //                                   .hasSize
                                //                               ? 'Size'
                                //                               : null,
                                //                           children: [
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasColor) ...[
                                //                               if (controller
                                //                                   .productVariationList[
                                //                                       index]
                                //                                   .hasSize)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Color'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasWeight) ...[
                                //                               if (controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Weight'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasCapacity) ...[
                                //                               if (controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Capacity'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasType) ...[
                                //                               if (controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasCapacity)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Type'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasWarranty) ...[
                                //                               if (controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasCapacity ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasType)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Warranty'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasModel) ...[
                                //                               if (controller.productVariationList[index].hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasCapacity ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasType ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWarranty)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Model'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasLowStock) ...[
                                //                               if (controller.productVariationList[index].hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasCapacity ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasType ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWarranty ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasModel)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(text: 'Low Stock'),
                                //                             ],
                                //                             if (controller
                                //                                 .productVariationList[
                                //                                     index]
                                //                                 .hasExpireDate) ...[
                                //                               if (controller.productVariationList[index].hasSize ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasColor ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWeight ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasCapacity ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasType ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasWarranty ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasModel ||
                                //                                   controller
                                //                                       .productVariationList[
                                //                                           index]
                                //                                       .hasLowStock)
                                //                                 TextSpan(text: ', '),
                                //                               TextSpan(
                                //                                   text: 'Expire Date'),
                                //                             ],
                                //                           ],
                                //                         ),
                                //                       ),
                                //                     )
                                //                   ],
                                //                 )
                                //               ],
                                //             ),
                                //           ),
                                //         ),
                                //       ),
                                //     )
                                //   ],
                                //   onSuggestionTap: (selected) {
                                //     if (selected.item != null) {
                                //       // controller.selectedCustomer.value = selected.item!;
                                //     }
                                //   },
                                // ),

                                RSizedBox(height: 20),

                                //Product Category
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Items Section']![
                                          'Item Category']!
                                      .value,
                                  child: Column(
                                    children: [
                                      DropdownButtonFormField2(
                                        hint: Text('Select Category'),
                                        decoration: InputDecoration(
                                          labelText: 'Product Category*',
                                        ),
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 16.sp,
                                          color: AcnooAppColors.k02,
                                        ),
                                        iconStyleData: IconStyleData(
                                            icon: Icon(UniconsLine.angle_down)),
                                        dropdownStyleData: DropdownStyleData(
                                          width: 366.w,
                                          maxHeight: 300.h,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(6)),
                                        ),
                                        items: [
                                          //First Item
                                          DropdownMenuItem(
                                            enabled: false,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Select Category',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 14.spMax,
                                                    color: AcnooAppColors.k03,
                                                  ),
                                                ),
                                                Text.rich(
                                                  TextSpan(
                                                    text: '+ Add New',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14.spMax,
                                                      color: AcnooAppColors
                                                          .kPrimary,
                                                    ),
                                                    recognizer:
                                                        TapGestureRecognizer()
                                                          ..onTap = () async {
                                                            controller
                                                                    .selectedCategory =
                                                                null;
                                                            controller.update();
                                                            await Get.offNamed(
                                                              '/category-list',
                                                              //Sending blank object to trigger !=null condition on CategoryListView
                                                              arguments: {},
                                                            )!
                                                                .then(
                                                              (value) {
                                                                controller
                                                                        .selectedCategory =
                                                                    value;
                                                                controller
                                                                    .update();
                                                              },
                                                            );
                                                          },
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),

                                          //Brand List
                                          ...List.generate(
                                            controller
                                                .categoryRepo.categories.length,
                                            (index) => DropdownMenuItem(
                                              child: Text(controller
                                                  .categoryRepo
                                                  .categories[index]
                                                  .name),
                                              value: controller.categoryRepo
                                                  .categories[index].id,
                                            ),
                                          )
                                        ],
                                        value:
                                            controller.selectedCategory ?? null,
                                        onChanged: (value) {
                                          controller.selectedCategory = value;
                                          controller.update();
                                        },
                                        validator: (value) {
                                          if (value == null) {
                                            return "Please Select Product Category";
                                          }
                                          return null;
                                        },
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 5,
                                            child: TextFormField(
                                              controller: controller
                                                  .articleCodeController,
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(fontSize: 16.sp),
                                              decoration: InputDecoration(
                                                labelText: 'Article Code*',
                                                hintText: 'Enter Code',
                                              ),
                                            ),
                                          ),
                                          RSizedBox(width: 14),
                                          Expanded(
                                            flex: 1,
                                            child: InkResponse(
                                              //TODO: Navigate to Add Party View
                                              onTap: () => print(
                                                'Navigate to Add Party View',
                                              ),
                                              child: Container(
                                                height: 54.h,
                                                width: 54.h,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: AcnooAppColors
                                                          .kTextFiledBorder),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.r),
                                                ),
                                                child: Icon(
                                                    MdiIcons.barcodeScan,
                                                    size: 24.sp,
                                                    color: AcnooAppColors
                                                        .kPrimary),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      RSizedBox(height: 16),
                                    ],
                                  ),
                                ),

                                Visibility(
                                  visible: controller
                                      .drawerSettings['Items Variation']![
                                          'Variation']!
                                      .value,
                                  child: Column(
                                    children: [

                                      Row(
                                        children: [
                                          Image.asset(
                                            'assets/images/acnoo_assets/premium_crown.png',
                                            height: 16,
                                          ),
                                          const Gap(6),
                                          Text(
                                            'Product Variation Wise Stock',
                                            style: AcnooTextStyle
                                                .kSubtitleText
                                                .copyWith(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color:
                                              AcnooAppColors.kPrimary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      RSizedBox(height: 10,),
                                      Container(
                                        padding: REdgeInsets.fromLTRB(20, 16, 20, 16),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom:
                                            BorderSide(color: AcnooAppColors.kLine),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  'Red',
                                                  style:
                                                  AcnooTextStyle.kSubtitleText.copyWith(
                                                    fontSize: 16.spMax,
                                                    color: AcnooAppColors.k02,
                                                  ),
                                                ),
                                                Gap(20.0),
                                                Text(
                                                  'XL',
                                                  style:
                                                  AcnooTextStyle.kSubtitleText.copyWith(
                                                    fontSize: 16.spMax,
                                                    color: AcnooAppColors.k02,
                                                  ),
                                                ),
                                                Gap(20.0),
                                                Text(
                                                  '2KG',
                                                  style:
                                                  AcnooTextStyle.kSubtitleText.copyWith(
                                                    fontSize: 16.spMax,
                                                    color: AcnooAppColors.k02,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                InkWell(
                                                  child: Icon(
                                                    IconlyLight.edit,
                                                    size: 20.spMax,
                                                    color: AcnooAppColors.k09,
                                                  ),
                                                ),
                                                RSizedBox.horizontal(16),
                                                InkWell(
                                                  child: Icon(
                                                    IconlyLight.delete,
                                                    size: 20.spMax,
                                                    color: AcnooAppColors.k06,
                                                  ),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      RSizedBox(height: 20,),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          //Brand Dropdown
                                          Visibility(
                                            visible: controller
                                                .drawerSettings['Items Variation']![
                                            'Color']!
                                                .value,
                                            child: Expanded(
                                              child: DropdownButtonFormField2(
                                                hint: Text('Select Color'),
                                                decoration: InputDecoration(
                                                    labelText: 'Color'),
                                                style: AcnooTextStyle.kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                iconStyleData: IconStyleData(
                                                  icon:
                                                  Icon(UniconsLine.angle_down),
                                                ),
                                                dropdownStyleData:
                                                DropdownStyleData(
                                                  maxHeight: 300.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                ),
                                                buttonStyleData:
                                                ButtonStyleData(width: 0),
                                                items: [
                                                  //First Item
                                                  DropdownMenuItem(
                                                    enabled: false,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '#',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 14.spMax,
                                                            color:
                                                            AcnooAppColors.k03,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          TextSpan(
                                                            text: '+ Add New',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.spMax,
                                                              color: AcnooAppColors
                                                                  .kPrimary,
                                                            ),
                                                            recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                    .selectedBrand =
                                                                null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/brand-list',
                                                                  //Sending blank object to trigger !=null condition on CategoryListView
                                                                  arguments: {},
                                                                )!
                                                                    .then(
                                                                      (value) {
                                                                    controller
                                                                        .selectedBrand =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),

                                                  //Brand List
                                                  ...List.generate(
                                                    controller
                                                        .brandRepo.brands.length,
                                                        (index) => DropdownMenuItem(
                                                      child: Text(controller
                                                          .brandRepo
                                                          .brands[index]
                                                          .name ??
                                                          ''),
                                                      value: controller.brandRepo
                                                          .brands[index].id,
                                                      onTap: () {
                                                        controller.getModels(
                                                            controller
                                                                .brandRepo
                                                                .brands[index]
                                                                .id ??
                                                                0);
                                                      },
                                                    ),
                                                  )
                                                ],
                                                value: controller.selectedBrand ??
                                                    null,
                                                onChanged: (value) {
                                                  controller.selectedBrand = value;
                                                  var selectedBrand = controller
                                                      .brandRepo.brands
                                                      .firstWhereOrNull((element) =>
                                                  element.id == value);
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible: controller
                                                .drawerSettings['Items Variation']![
                                            'Size']!
                                                .value,
                                            child: Expanded(
                                              child: DropdownButtonFormField2(
                                                hint: Text('Select Size'),
                                                decoration: InputDecoration(
                                                    labelText: 'Size'),
                                                style: AcnooTextStyle.kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                iconStyleData: IconStyleData(
                                                  icon:
                                                  Icon(UniconsLine.angle_down),
                                                ),
                                                dropdownStyleData:
                                                DropdownStyleData(
                                                  maxHeight: 300.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                ),
                                                buttonStyleData:
                                                ButtonStyleData(width: 0),
                                                items: [
                                                  //First Item
                                                  DropdownMenuItem(
                                                    enabled: false,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '#',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 14.spMax,
                                                            color:
                                                            AcnooAppColors.k03,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          TextSpan(
                                                            text: '+ Add New',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.spMax,
                                                              color: AcnooAppColors
                                                                  .kPrimary,
                                                            ),
                                                            recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                    .selectedBrand =
                                                                null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/product-brand-model-list',
                                                                  //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                  arguments: {},
                                                                )?.then(
                                                                      (value) {
                                                                    controller
                                                                        .selectedBrandModel =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),

                                                  //Model List
                                                  ...controller.brandModel
                                                      .map(
                                                        (brandModel) =>
                                                        DropdownMenuItem(
                                                          child: Text(
                                                              brandModel.name ??
                                                                  ''),
                                                          value: brandModel.id,
                                                        ),
                                                  )
                                                      .toList()
                                                  // ...List.generate(
                                                  //   controller.productBrandModelRepo
                                                  //       .productBrandModels.length,
                                                  //   (index) => DropdownMenuItem(
                                                  //     child: Text(controller
                                                  //         .brandRepo
                                                  //         .brands[index]
                                                  //         .name),
                                                  //     value: controller.brandRepo
                                                  //         .brands[index].id,
                                                  //   ),
                                                  // )
                                                ],
                                                value:
                                                controller.selectedBrandModel ??
                                                    null,
                                                onChanged: (value) {
                                                  controller.selectedBrandModel =
                                                      value;
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      RSizedBox(height: 20,),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          //Brand Dropdown
                                          Visibility(
                                            visible: controller
                                                .drawerSettings['Items Variation']![
                                            'Weight']!
                                                .value,
                                            child: Expanded(
                                              child: DropdownButtonFormField2(
                                                hint: Text('Select Weight'),
                                                decoration: InputDecoration(
                                                    labelText: 'Weight'),
                                                style: AcnooTextStyle.kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                iconStyleData: IconStyleData(
                                                  icon:
                                                  Icon(UniconsLine.angle_down),
                                                ),
                                                dropdownStyleData:
                                                DropdownStyleData(
                                                  maxHeight: 300.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                ),
                                                buttonStyleData:
                                                ButtonStyleData(width: 0),
                                                items: [
                                                  //First Item
                                                  DropdownMenuItem(
                                                    enabled: false,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '#',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 14.spMax,
                                                            color:
                                                            AcnooAppColors.k03,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          TextSpan(
                                                            text: '+ Add New',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.spMax,
                                                              color: AcnooAppColors
                                                                  .kPrimary,
                                                            ),
                                                            recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                    .selectedBrand =
                                                                null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/brand-list',
                                                                  //Sending blank object to trigger !=null condition on CategoryListView
                                                                  arguments: {},
                                                                )!
                                                                    .then(
                                                                      (value) {
                                                                    controller
                                                                        .selectedBrand =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),

                                                  //Brand List
                                                  ...List.generate(
                                                    controller
                                                        .brandRepo.brands.length,
                                                        (index) => DropdownMenuItem(
                                                      child: Text(controller
                                                          .brandRepo
                                                          .brands[index]
                                                          .name ??
                                                          ''),
                                                      value: controller.brandRepo
                                                          .brands[index].id,
                                                      onTap: () {
                                                        controller.getModels(
                                                            controller
                                                                .brandRepo
                                                                .brands[index]
                                                                .id ??
                                                                0);
                                                      },
                                                    ),
                                                  )
                                                ],
                                                value: controller.selectedBrand ??
                                                    null,
                                                onChanged: (value) {
                                                  controller.selectedBrand = value;
                                                  var selectedBrand = controller
                                                      .brandRepo.brands
                                                      .firstWhereOrNull((element) =>
                                                  element.id == value);
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible: controller
                                                .drawerSettings['Items Variation']![
                                            'Capacity']!
                                                .value,
                                            child: Expanded(
                                              child: DropdownButtonFormField2(
                                                hint: Text('Select Capacity'),
                                                decoration: InputDecoration(
                                                    labelText: 'Capacity'),
                                                style: AcnooTextStyle.kSubtitleText
                                                    .copyWith(
                                                  fontSize: 12.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                iconStyleData: IconStyleData(
                                                  icon:
                                                  Icon(UniconsLine.angle_down),
                                                ),
                                                dropdownStyleData:
                                                DropdownStyleData(
                                                  maxHeight: 300.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                ),
                                                buttonStyleData:
                                                ButtonStyleData(width: 0),
                                                items: [
                                                  //First Item
                                                  DropdownMenuItem(
                                                    enabled: false,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '#',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 14.spMax,
                                                            color:
                                                            AcnooAppColors.k03,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          TextSpan(
                                                            text: '+ Add New',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.spMax,
                                                              color: AcnooAppColors
                                                                  .kPrimary,
                                                            ),
                                                            recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                    .selectedBrand =
                                                                null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/product-brand-model-list',
                                                                  //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                  arguments: {},
                                                                )?.then(
                                                                      (value) {
                                                                    controller
                                                                        .selectedBrandModel =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),

                                                  //Model List
                                                  ...controller.brandModel
                                                      .map(
                                                        (brandModel) =>
                                                        DropdownMenuItem(
                                                          child: Text(
                                                              brandModel.name ??
                                                                  ''),
                                                          value: brandModel.id,
                                                        ),
                                                  )
                                                      .toList()
                                                  // ...List.generate(
                                                  //   controller.productBrandModelRepo
                                                  //       .productBrandModels.length,
                                                  //   (index) => DropdownMenuItem(
                                                  //     child: Text(controller
                                                  //         .brandRepo
                                                  //         .brands[index]
                                                  //         .name),
                                                  //     value: controller.brandRepo
                                                  //         .brands[index].id,
                                                  //   ),
                                                  // )
                                                ],
                                                value:
                                                controller.selectedBrandModel ??
                                                    null,
                                                onChanged: (value) {
                                                  controller.selectedBrandModel =
                                                      value;
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      RSizedBox(height: 20,),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          //Brand Dropdown
                                          Visibility(
                                            visible: controller
                                                .drawerSettings['Items Variation']![
                                            'Type']!
                                                .value,
                                            child: Expanded(
                                              child: DropdownButtonFormField2(
                                                hint: Text('Select Type'),
                                                decoration: InputDecoration(
                                                    labelText: 'Type'),
                                                style: AcnooTextStyle.kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                iconStyleData: IconStyleData(
                                                  icon:
                                                  Icon(UniconsLine.angle_down),
                                                ),
                                                dropdownStyleData:
                                                DropdownStyleData(
                                                  maxHeight: 300.h,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                    BorderRadius.circular(6),
                                                  ),
                                                ),
                                                buttonStyleData:
                                                ButtonStyleData(width: 0),
                                                items: [
                                                  //First Item
                                                  DropdownMenuItem(
                                                    enabled: false,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text(
                                                          '#',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 14.spMax,
                                                            color:
                                                            AcnooAppColors.k03,
                                                          ),
                                                        ),
                                                        Text.rich(
                                                          TextSpan(
                                                            text: '+ Add New',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.spMax,
                                                              color: AcnooAppColors
                                                                  .kPrimary,
                                                            ),
                                                            recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                    .selectedBrand =
                                                                null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/brand-list',
                                                                  //Sending blank object to trigger !=null condition on CategoryListView
                                                                  arguments: {},
                                                                )!
                                                                    .then(
                                                                      (value) {
                                                                    controller
                                                                        .selectedBrand =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),

                                                  //Brand List
                                                  ...List.generate(
                                                    controller
                                                        .brandRepo.brands.length,
                                                        (index) => DropdownMenuItem(
                                                      child: Text(controller
                                                          .brandRepo
                                                          .brands[index]
                                                          .name ??
                                                          ''),
                                                      value: controller.brandRepo
                                                          .brands[index].id,
                                                      onTap: () {
                                                        controller.getModels(
                                                            controller
                                                                .brandRepo
                                                                .brands[index]
                                                                .id ??
                                                                0);
                                                      },
                                                    ),
                                                  )
                                                ],
                                                value: controller.selectedBrand ??
                                                    null,
                                                onChanged: (value) {
                                                  controller.selectedBrand = value;
                                                  var selectedBrand = controller
                                                      .brandRepo.brands
                                                      .firstWhereOrNull((element) =>
                                                  element.id == value);
                                                  controller.update();
                                                },
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: TextFormField(
                                              decoration: InputDecoration(
                                                hintText: 'QTY',
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      RSizedBox(height: 10,),
                                      TextButton(onPressed: (){}, child: Text("Add Variation"),style: AcnooButtonStyle.kPrimaryTextButton,)
                                    ],
                                  ),
                                ),

                                Gap(20),
                                //Brand & Model Name
                                Visibility(
                                  visible: controller
                                          .drawerSettings['Items Variation']![
                                              'Model']!
                                          .value ||
                                      controller
                                          .drawerSettings['Items Section']![
                                              'Brand']!
                                          .value,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      //Brand Dropdown
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Section']![
                                                'Brand']!
                                            .value,
                                        child: Expanded(
                                          child: DropdownButtonFormField2(
                                            hint: Text('Select brand'),
                                            decoration: InputDecoration(
                                                labelText: 'Brand'),
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.sp,
                                              color: AcnooAppColors.k02,
                                            ),
                                            iconStyleData: IconStyleData(
                                              icon:
                                                  Icon(UniconsLine.angle_down),
                                            ),
                                            dropdownStyleData:
                                                DropdownStyleData(
                                              maxHeight: 300.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                            ),
                                            buttonStyleData:
                                                ButtonStyleData(width: 0),
                                            items: [
                                              //First Item
                                              DropdownMenuItem(
                                                enabled: false,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      '#',
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontSize: 14.spMax,
                                                        color:
                                                            AcnooAppColors.k03,
                                                      ),
                                                    ),
                                                    Text.rich(
                                                      TextSpan(
                                                        text: '+ Add New',
                                                        style: AcnooTextStyle
                                                            .kSubtitleText
                                                            .copyWith(
                                                          fontSize: 14.spMax,
                                                          color: AcnooAppColors
                                                              .kPrimary,
                                                        ),
                                                        recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                        .selectedBrand =
                                                                    null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                        .offNamed(
                                                                  '/brand-list',
                                                                  //Sending blank object to trigger !=null condition on CategoryListView
                                                                  arguments: {},
                                                                )!
                                                                    .then(
                                                                  (value) {
                                                                    controller
                                                                            .selectedBrand =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),

                                              //Brand List
                                              ...List.generate(
                                                controller
                                                    .brandRepo.brands.length,
                                                (index) => DropdownMenuItem(
                                                  child: Text(controller
                                                          .brandRepo
                                                          .brands[index]
                                                          .name ??
                                                      ''),
                                                  value: controller.brandRepo
                                                      .brands[index].id,
                                                  onTap: () {
                                                    controller.getModels(
                                                        controller
                                                                .brandRepo
                                                                .brands[index]
                                                                .id ??
                                                            0);
                                                  },
                                                ),
                                              )
                                            ],
                                            value: controller.selectedBrand ??
                                                null,
                                            onChanged: (value) {
                                              controller.selectedBrand = value;
                                              var selectedBrand = controller
                                                  .brandRepo.brands
                                                  .firstWhereOrNull((element) =>
                                                      element.id == value);
                                              controller.update();
                                            },
                                          ),
                                        ),
                                      ),

                                      //Model Dropdown
                                      Visibility(
                                        visible: controller
                                                .drawerSettings[
                                                    'Items Variation']![
                                                    'Model']!
                                                .value &&
                                            controller
                                                .drawerSettings[
                                                    'Items Section']!['Brand']!
                                                .value,
                                        child: RSizedBox(width: 16),
                                      ),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Model']!
                                            .value,
                                        child: Expanded(
                                          child: DropdownButtonFormField2(
                                            hint: Text('Select model'),
                                            decoration: InputDecoration(
                                                labelText: 'Model'),
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.sp,
                                              color: AcnooAppColors.k02,
                                            ),
                                            iconStyleData: IconStyleData(
                                              icon:
                                                  Icon(UniconsLine.angle_down),
                                            ),
                                            dropdownStyleData:
                                                DropdownStyleData(
                                              maxHeight: 300.h,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                            ),
                                            buttonStyleData:
                                                ButtonStyleData(width: 0),
                                            items: [
                                              //First Item
                                              DropdownMenuItem(
                                                enabled: false,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      '#',
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontSize: 14.spMax,
                                                        color:
                                                            AcnooAppColors.k03,
                                                      ),
                                                    ),
                                                    Text.rich(
                                                      TextSpan(
                                                        text: '+ Add New',
                                                        style: AcnooTextStyle
                                                            .kSubtitleText
                                                            .copyWith(
                                                          fontSize: 14.spMax,
                                                          color: AcnooAppColors
                                                              .kPrimary,
                                                        ),
                                                        recognizer:
                                                            TapGestureRecognizer()
                                                              ..onTap =
                                                                  () async {
                                                                controller
                                                                        .selectedBrand =
                                                                    null;
                                                                controller
                                                                    .update();
                                                                await Get
                                                                    .offNamed(
                                                                  '/product-brand-model-list',
                                                                  //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                  arguments: {},
                                                                )?.then(
                                                                  (value) {
                                                                    controller
                                                                            .selectedBrandModel =
                                                                        value;
                                                                    controller
                                                                        .update();
                                                                  },
                                                                );
                                                              },
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),

                                              //Model List
                                              ...controller.brandModel
                                                  .map(
                                                    (brandModel) =>
                                                        DropdownMenuItem(
                                                      child: Text(
                                                          brandModel.name ??
                                                              ''),
                                                      value: brandModel.id,
                                                    ),
                                                  )
                                                  .toList()
                                              // ...List.generate(
                                              //   controller.productBrandModelRepo
                                              //       .productBrandModels.length,
                                              //   (index) => DropdownMenuItem(
                                              //     child: Text(controller
                                              //         .brandRepo
                                              //         .brands[index]
                                              //         .name),
                                              //     value: controller.brandRepo
                                              //         .brands[index].id,
                                              //   ),
                                              // )
                                            ],
                                            value:
                                                controller.selectedBrandModel ??
                                                    null,
                                            onChanged: (value) {
                                              controller.selectedBrandModel =
                                                  value;
                                              controller.update();
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20.h),
                                ),

                                //Weight & Size
                                Visibility(
                                  visible: controller
                                          .drawerSettings['Items Variation']![
                                              'Size']!
                                          .value ||
                                      controller
                                          .drawerSettings['Items Variation']![
                                              'Weight']!
                                          .value,
                                  child: Row(
                                    children: [
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Weight']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .productWeightController,
                                            decoration: InputDecoration(
                                              labelText: 'Product Weight',
                                              hintText: 'Enter weight',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: controller
                                                .drawerSettings[
                                                    'Items Variation']!['Size']!
                                                .value &&
                                            controller
                                                .drawerSettings[
                                                    'Items Variation']![
                                                    'Weight']!
                                                .value,
                                        child: RSizedBox(width: 16),
                                      ),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Size']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .productSizeController,
                                            decoration: InputDecoration(
                                              labelText: 'Product Size',
                                              hintText: 'Enter size',
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20.h),
                                ),

                                //Color & Capacity
                                Visibility(
                                  visible: controller
                                          .drawerSettings['Items Variation']![
                                              'Color']!
                                          .value ||
                                      controller
                                          .drawerSettings['Items Variation']![
                                              'Capacity']!
                                          .value,
                                  child: Row(
                                    children: [
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Color']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .productColorController,
                                            decoration: InputDecoration(
                                              labelText: 'Product Color',
                                              hintText: 'Enter Color',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                          visible: controller
                                                  .drawerSettings[
                                                      'Items Variation']![
                                                      'Color']!
                                                  .value &&
                                              controller
                                                  .drawerSettings[
                                                      'Items Variation']![
                                                      'Capacity']!
                                                  .value,
                                          child: RSizedBox(width: 16)),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Capacity']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .productCapacityController,
                                            decoration: InputDecoration(
                                              labelText: 'Product Capacity',
                                              hintText: 'Enter Capacity',
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20),
                                ),

                                // Type & Warranty
                                Visibility(
                                  visible: controller
                                          .drawerSettings['Items Variation']![
                                              'Type']!
                                          .value ||
                                      controller
                                          .drawerSettings['Items Variation']![
                                              'Warranty']!
                                          .value,
                                  child: Row(
                                    children: [
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Type']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .productTypeController,
                                            decoration: InputDecoration(
                                              labelText: 'Product Type',
                                              hintText: 'Enter Type',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: controller
                                                .drawerSettings[
                                                    'Items Variation']!['Type']!
                                                .value &&
                                            controller
                                                .drawerSettings[
                                                    'Items Variation']![
                                                    'Warranty']!
                                                .value,
                                        child: RSizedBox(width: 16),
                                      ),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Warranty']!
                                            .value,
                                        child: Expanded(
                                          child: DropdownButtonFormField2(
                                            hint: Text('Select one'),
                                            decoration: InputDecoration(
                                              labelText: 'Product Warranty',
                                            ),
                                            iconStyleData: IconStyleData(
                                                icon: Icon(
                                                    UniconsLine.angle_down)),
                                            dropdownStyleData:
                                                DropdownStyleData(
                                              width: controller
                                                      .drawerSettings[
                                                          'Items Variation']![
                                                          'Type']!
                                                      .value
                                                  ? 175.w
                                                  : 366.w,
                                              maxHeight: 300.h,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(6)),
                                            ),
                                            items: controller.warrantyDuration
                                                .map(
                                                  (e) => DropdownMenuItem(
                                                    child: Text(e),
                                                    value: e,
                                                  ),
                                                )
                                                .toList(),
                                            onChanged: (value) {
                                              controller.selectedWarranty =
                                                  value;
                                              controller.update();
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20.h),
                                ),
                              ],
                            ),
                          ),

                          //Additional Info
                          DecoratedBox(
                            decoration:
                                BoxDecoration(color: AcnooAppColors.kbg),
                            child: TabBar(
                              controller: controller.tabController,
                              indicator: BoxDecoration(
                                color: AcnooAppColors.kbg,
                                border: Border(
                                  bottom: BorderSide(
                                    color: AcnooAppColors.kPrimary,
                                    width: 2.5,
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
                            padding: REdgeInsets.all(20),
                            child: controller.tabController.index == 0
                                ? StockTab(controller: controller)
                                : PricingTab(controller: controller),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
