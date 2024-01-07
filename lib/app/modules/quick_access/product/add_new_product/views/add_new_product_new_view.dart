import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/modules/quick_access/product/product_color_list/controllers/product_color_list_controller.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../data/products/capacity/capacities_model.dart';
import '../../../../../data/products/colors/colors_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart';
import '../../../../../data/products/types/types_model.dart';
import '../../../../../data/products/weight/weights_mode.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/helper_widgets/sticky_header_delegate.dart';
import '../../../../../widgets/helper_widgets/variation_field_styles.dart';
import '../controllers/add_new_product_controller.dart';
import '../widget/pricing_tab.dart';
import '../widget/product_settings_drawer.dart';
import '../widget/stock_tab.dart';

class AddNewProductNewView extends StatelessWidget {
  const AddNewProductNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            key: controller.scaffoldKey,
            appBar: AppBar(
              title: Text(
                controller.isEditMode ? 'Edit Product' : 'Add New Product',
              ),
              actions: [
                // Add Product Image Button
                Visibility(
                  visible: controller.isEditMode
                      ? controller.oldImages.isEmpty &&
                          controller.productImages.isEmpty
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
                      height: 24,
                    ),
                  ),
                ),

                // Settings Drawer Button
                IconButton(
                  onPressed: () =>
                      controller.scaffoldKey.currentState?.openEndDrawer(),
                  icon: Icon(
                    IconlyLight.setting,
                    size: 24,
                  ),
                )
              ],
            ),

            // Settings Drawer
            endDrawer: ProductSettingsDrawer(controller: controller),

            // Action Button
            bottomNavigationBar: Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: TextButton(
                onPressed: () {
                  if (controller.formKey.currentState!.validate()) {
                    controller.isEditMode
                        ? controller.handleEditing(
                            loadingWidget: AcnooLoadingWidget(),
                          )
                        : controller.handleAddProduct(
                            loadingWidget: AcnooLoadingWidget(),
                          );
                  }
                  controller.update();
                },
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Save & Publish'),
              ),
            ),

            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : Form(
                      key: controller.formKey,
                      child: CustomScrollView(
                        slivers: [
                          // Product Images
                          SliverToBoxAdapter(
                            child: Visibility(
                              visible: controller.isEditMode
                                  ? controller.oldImages.isNotEmpty ||
                                      controller.productImages.isNotEmpty
                                  : controller.productImages.isNotEmpty,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: SingleChildScrollView(
                                  padding:
                                      const EdgeInsets.fromLTRB(20, 20, 20, 0),
                                  reverse: true,
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ...List.generate(
                                          controller.isEditMode
                                              ? (controller.oldImages.length +
                                                  controller
                                                      .productImages.length)
                                              : controller.productImages.length,
                                          (index) {
                                        List images = [];
                                        if (controller.isEditMode) {
                                          images.addAll(controller.oldImages);
                                          images
                                              .addAll(controller.productImages);
                                        } else {
                                          images
                                              .addAll(controller.productImages);
                                        }
                                        final image = images[index];

                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(right: 12),
                                          child: Container(
                                            height: 64,
                                            width: 64,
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
                                                      image: FileImage(
                                                          images[index]!),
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
                                                size: 20,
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
                                          height: 64,
                                          width: 64,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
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
                            ),
                          ),

                          // Basic Product Info
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
                            sliver: SliverList.list(
                              children: [
                                // Product Name
                                TextFormField(
                                  controller: controller.productNameController,
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                    labelText: 'Product name*',
                                    hintText: 'Enter Product Name',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter product name";
                                    }
                                    return null;
                                  },
                                ),
                                const Gap(20),

                                // Product Category
                                ObxValue(
                                  (selectedCategory) =>
                                      DropdownButtonFormField2<num?>(
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    style: AcnooDropdownStyle.textStyle,
                                    decoration: InputDecoration(
                                      labelText: 'Product category*',
                                    ),
                                    hint: Text('Select Product Category'),
                                    value: selectedCategory.value,
                                    items: [
                                      // First Item
                                      AcnooDropdownStyle.firstItem(
                                        title: 'Select Category',
                                        actionTitle: '+ Add New',
                                        value: null,
                                        onTap: () async {
                                          selectedCategory.value = null;
                                          await Get.offNamed(
                                            '/category-list',
                                            //Sending blank object to trigger !=null condition on CategoryListView
                                            arguments: {},
                                          )?.then(
                                            (value) {
                                              selectedCategory(value);
                                              controller.update();
                                            },
                                          );
                                        },
                                      ),

                                      // Category List
                                      ...List.generate(
                                        controller
                                            .categoryRepo.categories.length,
                                        (index) {
                                          final category = controller
                                              .categoryRepo.categories[index];
                                          return DropdownMenuItem(
                                            child: Text(category.name),
                                            value: category.id,
                                          );
                                        },
                                      )
                                    ],
                                    onChanged: (value) =>
                                        selectedCategory(value),
                                    validator: (value) {
                                      if (value == null) {
                                        return 'Please select product category';
                                      }
                                      return null;
                                    },
                                  ),
                                  controller.selectedCategory,
                                ),
                                const Gap(20),

                                // Article Code / Product Code / SKU Code
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Items Section']![
                                          'Barcode scanning for items']!
                                      .value,
                                  child: Row(
                                    children: [
                                      // SKU Code Field
                                      Expanded(
                                        flex: 6,
                                        child: TextFormField(
                                          controller:
                                              controller.articleCodeController,
                                          decoration: InputDecoration(
                                            labelText: 'Article Code',
                                            hintText: 'Enter article code',
                                          ),
                                        ),
                                      ),
                                      Gap(14),

                                      // Scan Button
                                      Expanded(
                                        flex: 1,
                                        child: InkResponse(
                                          //TODO: Add Barcode scan
                                          onTap: () => print('Scan Barcode'),
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: AcnooAppColors
                                                      .kTextFiledBorder),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Icon(
                                              MdiIcons.barcodeScan,
                                              size: 24,
                                              color: AcnooAppColors.kPrimary,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ).marginOnly(bottom: 20),
                                ),

                                // Product Type
                                ObxValue(
                                  (selectedProductType) =>
                                      DropdownButtonFormField2<String?>(
                                    buttonStyleData:
                                        AcnooDropdownStyle.buttonStyle,
                                    iconStyleData: AcnooDropdownStyle.iconStyle,
                                    dropdownStyleData:
                                        AcnooDropdownStyle.dropdownStyle,
                                    menuItemStyleData:
                                        AcnooDropdownStyle.menuItemStyle,
                                    style: AcnooDropdownStyle.textStyle,
                                    decoration: InputDecoration(
                                      labelText: 'Product type',
                                    ),
                                    isExpanded: true,
                                    value: selectedProductType.value,
                                    items: [
                                      DropdownMenuItem<String?>(
                                        child: Text('Standard'),
                                        value: 'Standard',
                                      ),
                                      DropdownMenuItem<String?>(
                                        child: Text('Variation'),
                                        value: 'Variation',
                                      ),
                                    ],

                                    // Disabling dropdown if Variation is turned off
                                    onChanged: controller
                                            .drawerSettings['Items Variation']![
                                                'Variation']!
                                            .value
                                        ? (value) =>
                                            selectedProductType.value = value
                                        : null,
                                  ),
                                  controller.selectedProductType,
                                ),
                                const Gap(16),
                              ],
                            ),
                          ),

                          // Product Variations
                          SliverToBoxAdapter(
                            child: Visibility(
                              visible: controller
                                  .drawerSettings['Items Variation']![
                                      'Variation']!
                                  .value,
                              child: ExpansionWidget(
                                titleBuilder: (animationValue, easeInValue,
                                        isExpanded, toggleFunction) =>
                                    Material(
                                  child: InkWell(
                                    onTap: () => toggleFunction(animated: true),
                                    child: Container(
                                      padding: const EdgeInsets.only(left: 20),
                                      decoration: BoxDecoration(
                                        color: AcnooAppColors.kPrimary
                                            .withOpacity(0.15),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      AcnooAppColors.kPrimary,
                                                ),
                                              ),
                                            ],
                                          ),
                                          // TODO:Fix Variation later
                                          IconButton(
                                            onPressed: () {
                                              controller.variationList.value++;
                                              controller.update();
                                            },
                                            icon: Icon(
                                              Icons.add_circle_outline_outlined,
                                            ),
                                            visualDensity: VisualDensity(
                                                horizontal: -4, vertical: -4),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                // TODO:Fix Variation later
                                content: ListView.builder(
                                  shrinkWrap: true,
                                  primary: false,
                                  addAutomaticKeepAlives: false,
                                  itemCount: controller.variationList.value,
                                  itemBuilder: (context, index) => Visibility(
                                    visible: !controller.deletedIndex
                                        .contains(index),
                                    child: Slidable(
                                      endActionPane: ActionPane(motion: const ScrollMotion(), children: [
                                        SlidableAction(
                                          onPressed: (context) {
                                            controller.deletedIndex
                                                .add(index);
                                            controller.update();
                                          },
                                          backgroundColor: Colors.red.withOpacity(0.3),
                                          icon: Icons.delete,
                                          foregroundColor: Colors.red,
                                        )
                                      ],),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: LayoutBuilder(
                                              builder: (context, constraints) {
                                                final windowSize = Size.fromWidth(
                                                    constraints.maxWidth);

                                                return Wrap(
                                                  children: [
                                                    //-------Color Dropdown-------//
                                                    controller
                                                            .drawerSettings[
                                                                'Items Variation']![
                                                                'Color']!
                                                            .value
                                                        ? SizedBox(
                                                            width:
                                                                windowSize.width /
                                                                    3,
                                                            child:
                                                                DropdownButtonFormField2(
                                                              iconStyleData:
                                                                  commonIconStyle,
                                                              buttonStyleData:
                                                                  ButtonStyleData(
                                                                      width: 0),
                                                              style:
                                                                  commonTextStyle,
                                                              hint: Text('Color'),
                                                              decoration:
                                                                  InputDecoration(
                                                                hintText: 'Color',
                                                                hintStyle:
                                                                    commonTextStyle,
                                                                enabledBorder:
                                                                    commonEnabledBorder,
                                                                focusedBorder:
                                                                    commonFocusedBorder,
                                                                errorBorder:
                                                                    commonErrorBorder,
                                                                focusedErrorBorder:
                                                                    commonFocusedErrorBorder,
                                                              ),
                                                              // TODO: Replace this list with Size list from API @devprinxe
                                                              items: [
                                                                // First Item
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
                                                                          fontSize:
                                                                              10.sp,
                                                                          color: AcnooAppColors
                                                                              .k03,
                                                                        ),
                                                                      ),
                                                                      Text.rich(
                                                                        TextSpan(
                                                                          text:
                                                                              '+ Add New',
                                                                          style: AcnooTextStyle
                                                                              .kSubtitleText
                                                                              .copyWith(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AcnooAppColors.kPrimary,
                                                                          ),
                                                                          recognizer:
                                                                              TapGestureRecognizer()
                                                                                ..onTap = () async {
                                                                                  controller.update();
                                                                                  await Get.offNamed(
                                                                                    '/product-color-list',
                                                                                    //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                                    arguments: {},
                                                                                  )?.then(
                                                                                    (value) {
                                                                                      controller.productColorRepo.updateColorList();
                                                                                      controller.update();
                                                                                    },
                                                                                  );
                                                                                },
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Brand List
                                                                ...controller
                                                                    .productColorRepo
                                                                    .productColor
                                                                    .value
                                                                    .map(
                                                                      (brand) =>
                                                                          DropdownMenuItem<
                                                                              ProductColor>(
                                                                        child: Text(
                                                                            brand.name ??
                                                                                ''),
                                                                        value:
                                                                            brand,
                                                                        onTap:
                                                                            () {},
                                                                      ),
                                                                    )
                                                                    .toList()
                                                              ],
                                                              onChanged: (value) {
                                                                if (controller
                                                                        .colorList
                                                                        .length <
                                                                    index + 1) {
                                                                  controller
                                                                      .colorList
                                                                      .add(value);
                                                                } else {
                                                                  controller.colorList[
                                                                          index] =
                                                                      value;
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),

                                                    //-------Size Dropdown-------//
                                                    controller
                                                            .drawerSettings[
                                                                'Items Variation']![
                                                                'Size']!
                                                            .value
                                                        ? SizedBox(
                                                            width:
                                                                windowSize.width /
                                                                    3,
                                                            child:
                                                                DropdownButtonFormField2(
                                                              iconStyleData:
                                                                  commonIconStyle,
                                                              buttonStyleData:
                                                                  ButtonStyleData(
                                                                      width: 0),
                                                              style:
                                                                  commonTextStyle,
                                                              hint: Text('Size'),
                                                              decoration:
                                                                  InputDecoration(
                                                                hintText: 'Size',
                                                                hintStyle:
                                                                    commonTextStyle,
                                                                enabledBorder:
                                                                    commonEnabledBorder,
                                                                focusedBorder:
                                                                    commonFocusedBorder,
                                                                errorBorder:
                                                                    commonErrorBorder,
                                                                focusedErrorBorder:
                                                                    commonFocusedErrorBorder,
                                                              ),
                                                              // TODO: Replace this list with Size list from API @devprinxe
                                                              items: [
                                                                // First Item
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
                                                                          fontSize:
                                                                              10.sp,
                                                                          color: AcnooAppColors
                                                                              .k03,
                                                                        ),
                                                                      ),
                                                                      Text.rich(
                                                                        TextSpan(
                                                                          text:
                                                                              '+ Add New',
                                                                          style: AcnooTextStyle
                                                                              .kSubtitleText
                                                                              .copyWith(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AcnooAppColors.kPrimary,
                                                                          ),
                                                                          recognizer:
                                                                              TapGestureRecognizer()
                                                                                ..onTap = () async {
                                                                                  controller.update();
                                                                                  await Get.offNamed(
                                                                                    '/product-size-list',
                                                                                    //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                                    arguments: {},
                                                                                  )?.then(
                                                                                    (value) {
                                                                                      controller.productSizeRepo.updateSizeList();
                                                                                      controller.update();
                                                                                    },
                                                                                  );
                                                                                },
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Brand List
                                                                ...controller
                                                                    .productSizeRepo
                                                                    .productSizes
                                                                    .value
                                                                    .map(
                                                                      (brand) =>
                                                                          DropdownMenuItem<
                                                                              ProductSize>(
                                                                        child: Text(
                                                                            brand.name ??
                                                                                ''),
                                                                        value:
                                                                            brand,
                                                                        onTap:
                                                                            () {},
                                                                      ),
                                                                    )
                                                                    .toList()
                                                              ],
                                                              onChanged: (value) {
                                                                if (controller
                                                                        .sizeList
                                                                        .length <
                                                                    index + 1) {
                                                                  controller
                                                                      .sizeList
                                                                      .add(value);
                                                                } else {
                                                                  controller.sizeList[
                                                                          index] =
                                                                      value;
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : SizedBox.fromSize(),

                                                    //-------Weight Dropdown-------//
                                                    controller
                                                            .drawerSettings[
                                                                'Items Variation']![
                                                                'Weight']!
                                                            .value
                                                        ? SizedBox(
                                                            width:
                                                                windowSize.width /
                                                                    3,
                                                            child:
                                                                DropdownButtonFormField2(
                                                              iconStyleData:
                                                                  commonIconStyle,
                                                              buttonStyleData:
                                                                  ButtonStyleData(
                                                                      width: 0),
                                                              style:
                                                                  commonTextStyle,
                                                              hint:
                                                                  Text('Weight'),
                                                              decoration:
                                                                  InputDecoration(
                                                                hintText:
                                                                    'Weight',
                                                                hintStyle:
                                                                    commonTextStyle,
                                                                enabledBorder:
                                                                    commonEnabledBorder,
                                                                focusedBorder:
                                                                    commonFocusedBorder,
                                                                errorBorder:
                                                                    commonErrorBorder,
                                                                focusedErrorBorder:
                                                                    commonFocusedErrorBorder,
                                                              ),
                                                              // TODO: Replace this list with Weight list from API @devprinxe
                                                              items: [
                                                                // First Item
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
                                                                          fontSize:
                                                                              10.sp,
                                                                          color: AcnooAppColors
                                                                              .k03,
                                                                        ),
                                                                      ),
                                                                      Text.rich(
                                                                        TextSpan(
                                                                          text:
                                                                              '+ Add New',
                                                                          style: AcnooTextStyle
                                                                              .kSubtitleText
                                                                              .copyWith(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AcnooAppColors.kPrimary,
                                                                          ),
                                                                          recognizer:
                                                                              TapGestureRecognizer()
                                                                                ..onTap = () async {
                                                                                  controller.update();
                                                                                  await Get.offNamed(
                                                                                    '/product-weight-list',
                                                                                    //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                                    arguments: {},
                                                                                  )?.then(
                                                                                    (value) {
                                                                                      controller.productWeightRepo.updateWeightList();
                                                                                      controller.update();
                                                                                    },
                                                                                  );
                                                                                },
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Brand List
                                                                ...controller
                                                                    .productWeightRepo
                                                                    .productWeights
                                                                    .map(
                                                                      (brand) =>
                                                                          DropdownMenuItem<
                                                                              Weight>(
                                                                        child: Text(
                                                                            brand.name ??
                                                                                ''),
                                                                        value:
                                                                            brand,
                                                                      ),
                                                                    )
                                                                    .toList()
                                                              ],
                                                              onChanged: (value) {
                                                                if (controller
                                                                        .weightList
                                                                        .length <
                                                                    index + 1) {
                                                                  controller
                                                                      .weightList
                                                                      .add(value);
                                                                } else {
                                                                  controller.weightList[
                                                                          index] =
                                                                      value;
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),

                                                    //-------Capacity Dropdown-------//
                                                    controller
                                                            .drawerSettings[
                                                                'Items Variation']![
                                                                'Capacity']!
                                                            .value
                                                        ? SizedBox(
                                                            width:
                                                                windowSize.width /
                                                                    3,
                                                            child:
                                                                DropdownButtonFormField2(
                                                              iconStyleData:
                                                                  commonIconStyle,
                                                              buttonStyleData:
                                                                  ButtonStyleData(
                                                                      width: 0),
                                                              hint: Text(
                                                                  'Capacity'),
                                                              style:
                                                                  commonTextStyle,
                                                              decoration:
                                                                  InputDecoration(
                                                                hintText:
                                                                    'Capacity',
                                                                hintStyle:
                                                                    commonTextStyle,
                                                                enabledBorder:
                                                                    commonEnabledBorder,
                                                                focusedBorder:
                                                                    commonFocusedBorder,
                                                                errorBorder:
                                                                    commonErrorBorder,
                                                                focusedErrorBorder:
                                                                    commonFocusedErrorBorder,
                                                              ),
                                                              // TODO: Replace this list with Capacity list from API @devprinxe
                                                              items: [
                                                                // First Item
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
                                                                          fontSize:
                                                                              10.sp,
                                                                          color: AcnooAppColors
                                                                              .k03,
                                                                        ),
                                                                      ),
                                                                      Text.rich(
                                                                        TextSpan(
                                                                          text:
                                                                              '+ Add New',
                                                                          style: AcnooTextStyle
                                                                              .kSubtitleText
                                                                              .copyWith(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AcnooAppColors.kPrimary,
                                                                          ),
                                                                          recognizer:
                                                                              TapGestureRecognizer()
                                                                                ..onTap = () async {
                                                                                  controller.update();
                                                                                  await Get.offNamed(
                                                                                    '/product-capacity-list',
                                                                                    //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                                    arguments: {},
                                                                                  )?.then(
                                                                                    (value) {
                                                                                      controller.productCapacityRepo.updateCapacityList();
                                                                                      controller.update();
                                                                                    },
                                                                                  );
                                                                                },
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Brand List
                                                                ...controller
                                                                    .productCapacityRepo
                                                                    .productCapacitys
                                                                    .map(
                                                                      (brand) =>
                                                                          DropdownMenuItem<
                                                                              Capacity>(
                                                                        child: Text(
                                                                            brand.name ??
                                                                                ''),
                                                                        value:
                                                                            brand,
                                                                      ),
                                                                    )
                                                                    .toList()
                                                              ],
                                                              onChanged: (value) {
                                                                if (controller
                                                                        .capacityList
                                                                        .length <
                                                                    index + 1) {
                                                                  controller
                                                                      .capacityList
                                                                      .add(value);
                                                                } else {
                                                                  controller.capacityList[
                                                                          index] =
                                                                      value;
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),

                                                    //-------Type Dropdown-------//
                                                    controller
                                                            .drawerSettings[
                                                                'Items Variation']![
                                                                'Type']!
                                                            .value
                                                        ? SizedBox(
                                                            width:
                                                                windowSize.width /
                                                                    3,
                                                            child:
                                                                DropdownButtonFormField2(
                                                              iconStyleData:
                                                                  commonIconStyle,
                                                              buttonStyleData:
                                                                  ButtonStyleData(
                                                                      width: 0),
                                                              style:
                                                                  commonTextStyle,
                                                              hint: Text('Type'),
                                                              decoration:
                                                                  InputDecoration(
                                                                hintText: 'Type',
                                                                hintStyle:
                                                                    commonTextStyle,
                                                                enabledBorder:
                                                                    commonEnabledBorder,
                                                                focusedBorder:
                                                                    commonFocusedBorder,
                                                                errorBorder:
                                                                    commonErrorBorder,
                                                                focusedErrorBorder:
                                                                    commonFocusedErrorBorder,
                                                              ),

                                                              // TODO: Replace this list with Type list from API @devprinxe
                                                              items: [
                                                                // First Item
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
                                                                          fontSize:
                                                                              10.sp,
                                                                          color: AcnooAppColors
                                                                              .k03,
                                                                        ),
                                                                      ),
                                                                      Text.rich(
                                                                        TextSpan(
                                                                          text:
                                                                              '+ Add New',
                                                                          style: AcnooTextStyle
                                                                              .kSubtitleText
                                                                              .copyWith(
                                                                            fontSize:
                                                                                10.sp,
                                                                            color:
                                                                                AcnooAppColors.kPrimary,
                                                                          ),
                                                                          recognizer:
                                                                              TapGestureRecognizer()
                                                                                ..onTap = () async {
                                                                                  controller.update();
                                                                                  await Get.offNamed(
                                                                                    '/product-type-list',
                                                                                    //Sending blank object to trigger !=null condition on ProductBrandModelListView
                                                                                    arguments: {},
                                                                                  )?.then(
                                                                                    (value) {
                                                                                      controller.productTypeRepo.updateTypeList();
                                                                                      controller.update();
                                                                                    },
                                                                                  );
                                                                                },
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),

                                                                // Brand List
                                                                ...controller
                                                                    .productTypeRepo
                                                                    .productTypes
                                                                    .map(
                                                                      (brand) =>
                                                                          DropdownMenuItem<
                                                                              Types>(
                                                                        child: Text(
                                                                            brand.name ??
                                                                                ''),
                                                                        value:
                                                                            brand,
                                                                      ),
                                                                    )
                                                                    .toList()
                                                              ],
                                                              onChanged: (value) {
                                                                if (controller
                                                                        .typeList
                                                                        .length <
                                                                    index + 1) {
                                                                  controller
                                                                      .typeList
                                                                      .add(value);
                                                                } else {
                                                                  controller.typeList[
                                                                          index] =
                                                                      value;
                                                                }
                                                              },
                                                            ),
                                                          )
                                                        : SizedBox.shrink(),

                                                    //-------Quantity Field-------//
                                                    SizedBox(
                                                      width: windowSize.width / 3,
                                                      child: TextFormField(
                                                        onChanged: (val) {
                                                          if (val.length == 1) {
                                                            controller
                                                                .variationQuantity
                                                                .add(int.parse(
                                                                    val));
                                                          } else {
                                                            controller.variationQuantity[
                                                                    index] =
                                                                int.parse(val);
                                                          }
                                                          print(controller
                                                              .variationQuantity
                                                              .length);
                                                        },
                                                        decoration:
                                                            InputDecoration(
                                                          hintText: 'QTY',
                                                          hintStyle:
                                                              commonTextStyle,
                                                          enabledBorder:
                                                              commonEnabledBorder,
                                                          focusedBorder:
                                                              commonFocusedBorder,
                                                          errorBorder:
                                                              commonErrorBorder,
                                                          focusedErrorBorder:
                                                              commonFocusedErrorBorder,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                );
                                              },
                                            ),
                                          ),
                                          // Gap(8),
                                          // Visibility(
                                          //   visible: index != 0,
                                          //   child: InkWell(
                                          //     onTap: () {
                                          //       controller.deletedIndex
                                          //           .add(index);
                                          //       controller.update();
                                          //     },
                                          //     child: Icon(
                                          //       FeatherIcons.trash2,
                                          //       color: AcnooAppColors.k06,
                                          //     ),
                                          //   ),
                                          // )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ).marginOnly(bottom: 20),
                            ),
                          ),

                          // Other Product Info
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                            sliver: SliverList.list(
                              children: [
                                // Brand & Model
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
                                    children: [
                                      // Brand Dropdown
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Section']![
                                                'Brand']!
                                            .value,
                                        child: Expanded(
                                          child: ObxValue(
                                            (selectedBrand) =>
                                                DropdownButtonFormField2(
                                              buttonStyleData:
                                                  AcnooDropdownStyle
                                                      .buttonStyle,
                                              iconStyleData:
                                                  AcnooDropdownStyle.iconStyle,
                                              dropdownStyleData:
                                                  AcnooDropdownStyle
                                                      .dropdownStyle,
                                              style:
                                                  AcnooDropdownStyle.textStyle,
                                              decoration: InputDecoration(
                                                labelText: 'Brand',
                                              ),
                                              hint: Text('Select Brand'),
                                              isExpanded: true,
                                              value: selectedBrand.value,
                                              items: [
                                                // First Item
                                                AcnooDropdownStyle.firstItem(
                                                  title: controller
                                                          .drawerSettings[
                                                              'Items Variation']![
                                                              'Model']!
                                                          .value
                                                      ? '#'
                                                      : 'Select Brand',
                                                  actionTitle: '+Add New',
                                                  onTap: () async {
                                                    controller.selectedBrand
                                                        .value = null;
                                                    controller
                                                        .selectedBrandModel
                                                        .value = null;

                                                    await Get.offNamed(
                                                      '/brand-list',
                                                      //Sending blank object to trigger !=null condition on BrandListView
                                                      arguments: {},
                                                    )?.then((value) {
                                                      selectedBrand(value);
                                                      controller.update();
                                                    });
                                                  },
                                                ),
                                                // Brand List
                                                ...List.generate(
                                                    controller.brandRepo.brands
                                                        .length, (index) {
                                                  final brand = controller
                                                      .brandRepo.brands[index];
                                                  return DropdownMenuItem(
                                                    child:
                                                        Text(brand.name ?? ''),
                                                    value: brand.id,
                                                    onTap: () {
                                                      controller
                                                          .selectedBrandModel
                                                          .value = null;
                                                    },
                                                  );
                                                })
                                              ],
                                              onChanged: (value) =>
                                                  selectedBrand(value),
                                            ),
                                            controller.selectedBrand,
                                          ),
                                        ),
                                      ),

                                      // Middle Gap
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
                                        child: const Gap(16),
                                      ),

                                      // Model Dropdown
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Model']!
                                            .value,
                                        child: Expanded(
                                          child: ObxValue(
                                            (selectedModel) =>
                                                DropdownButtonFormField2(
                                              buttonStyleData:
                                                  AcnooDropdownStyle
                                                      .buttonStyle,
                                              iconStyleData:
                                                  AcnooDropdownStyle.iconStyle,
                                              dropdownStyleData:
                                                  AcnooDropdownStyle
                                                      .dropdownStyle,
                                              style:
                                                  AcnooDropdownStyle.textStyle,
                                              decoration: InputDecoration(
                                                labelText: 'Model',
                                              ),
                                              isExpanded: true,
                                              hint: Text('Select Model'),
                                              value: selectedModel.value,
                                              items: [
                                                // First Item
                                                AcnooDropdownStyle.firstItem(
                                                  title: controller
                                                          .drawerSettings[
                                                              'Items Section']![
                                                              'Brand']!
                                                          .value
                                                      ? '#'
                                                      : 'Select Model',
                                                  actionTitle: '+Add New',
                                                  onTap: () async {
                                                    controller
                                                        .selectedBrandModel
                                                        .value = null;
                                                    await Get.offNamed(
                                                      '/product-brand-model-list',
                                                      //Sending blank object to trigger !=null condition on BrandModelListView
                                                      arguments: {},
                                                    )?.then((value) {
                                                      controller
                                                          .getBrandModelList(
                                                        controller.selectedBrand
                                                            .value,
                                                      );
                                                      if (value != null) {
                                                        controller
                                                            .selectedBrand(
                                                          value?[
                                                              'selectedBrand'],
                                                        );
                                                        selectedModel(
                                                          value?[
                                                              'selectedModel'],
                                                        );
                                                      }
                                                      controller.update();
                                                    });
                                                  },
                                                ),

                                                // Brand Model List
                                                ...List.generate(
                                                    controller
                                                        .getBrandModelList(
                                                          controller
                                                              .selectedBrand
                                                              .value,
                                                        )
                                                        .length, (index) {
                                                  final brandModel = controller
                                                      .getBrandModelList(
                                                          controller
                                                              .selectedBrand
                                                              .value)[index];

                                                  return DropdownMenuItem(
                                                    child: Text(
                                                      brandModel.name ?? '',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    value: brandModel.id,
                                                  );
                                                })
                                              ],
                                              onChanged: (value) =>
                                                  selectedModel(value),
                                            ),
                                            controller.selectedBrandModel,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20),
                                ),

                                // Product Warrenty Dropdown
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Items Variation']![
                                          'Warranty']!
                                      .value,

                                  // ||controller
                                  // .drawerSettings['Items Variation']![
                                  //     'Type']!
                                  // .value,
                                  child: Row(
                                    children: [
                                      // Product Warrenty Dropdown
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Variation']![
                                                'Warranty']!
                                            .value,
                                        child: Expanded(
                                          child: ObxValue(
                                            (selectedWarranty) =>
                                                DropdownButtonFormField2(
                                              buttonStyleData:
                                                  AcnooDropdownStyle
                                                      .buttonStyle,
                                              iconStyleData:
                                                  AcnooDropdownStyle.iconStyle,
                                              dropdownStyleData:
                                                  AcnooDropdownStyle
                                                      .dropdownStyle,
                                              style:
                                                  AcnooDropdownStyle.textStyle,
                                              decoration: InputDecoration(
                                                labelText: 'Product Warranty',
                                              ),
                                              hint: Text('Select Warranty'),
                                              value: selectedWarranty.value,
                                              items: [
                                                // First Item
                                                AcnooDropdownStyle.firstItem(
                                                  title: 'Select Warranty',
                                                  actionTitle: '+Add New',
                                                  onTap: () async {
                                                    selectedWarranty.value =
                                                        null;
                                                    await Get.offNamed(
                                                      '/product-warranty-list',
                                                      //Sending blank object to trigger !=null condition on WarrentyListView
                                                      arguments: {},
                                                    )?.then((value) {
                                                      value != null
                                                          ? selectedWarranty(
                                                              value)
                                                          : null;
                                                      controller.update();
                                                    });
                                                  },
                                                ),

                                                // Warrenty List
                                                ...List.generate(
                                                    controller
                                                        .productWarrantyRepo
                                                        .productWarrantys
                                                        .length, (index) {
                                                  final warranty = controller
                                                      .productWarrantyRepo
                                                      .productWarrantys[index];
                                                  return DropdownMenuItem(
                                                    child: Text(
                                                        warranty.name ?? ''),
                                                    value: warranty.id,
                                                  );
                                                })
                                              ],
                                              onChanged: (value) =>
                                                  selectedWarranty(value),
                                            ),
                                            controller.selectedWarranty,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).marginOnly(bottom: 20),
                                ),
                              ],
                            ),
                          ),

                          // Stock & Pricing TabBar
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: CustomSliverPersistentHeaderDelegate(
                              expandedHeight: 48,
                              minHeight: 48,
                              child: DecoratedBox(
                                decoration: const BoxDecoration(
                                  color: AcnooAppColors.kbg3,
                                ),
                                child: TabBar(
                                  controller: controller.tabController,
                                  labelColor: AcnooAppColors.kPrimary,
                                  unselectedLabelColor:
                                      AcnooAppColors.kParagraphColor,
                                  tabs: const [
                                    Tab(text: 'Stock'),
                                    Tab(text: 'Pricing'),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Stock & Pricing TabBarView
                          SliverToBoxAdapter(
                            child: controller.tabController.index == 0
                                ? StockTab(controller: controller)
                                : PricingTab(controller: controller),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
