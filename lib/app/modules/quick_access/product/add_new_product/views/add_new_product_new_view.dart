import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_suffix.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/helper_widgets/sticky_header_delegate.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../sales/add_items/widgets/serial_no_popup.dart';
import '../controllers/add_new_product_controller.dart';
import '../widget/product_settings_drawer.dart';
import '../../../../../data/products/products/products_model.dart'
    as productModel;

import '../../../../../data/products/colors/colors_model.dart' as colorModel;
import '../../../../../data/products/sizes/sizes_model.dart' as sizeModel;
import '../../../../../data/products/weight/weights_mode.dart' as weightModel;
import '../../../../../data/products/capacity/capacities_model.dart'
    as capacityModel;
import '../../../../../data/products/types/types_model.dart' as typeModel;

part '../widget/stock_tab.dart';
part '../widget/pricing_tab.dart';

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
                  visible: controller.drawerSettings["item_info"]!["image"]!,
                  child: Visibility(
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
            onEndDrawerChanged: (isOpened) {
              controller.handleSavingSettings(
                isOpened: isOpened,
                onError: (error) => showScaffoldToast(
                  context: context,
                  message: error,
                ),
              );
            },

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
                              visible: controller
                                  .drawerSettings["item_info"]!["image"]!,
                              child: Visibility(
                                visible: controller.isEditMode
                                    ? controller.oldImages.isNotEmpty ||
                                        controller.productImages.isNotEmpty
                                    : controller.productImages.isNotEmpty,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.fromLTRB(
                                        20, 20, 20, 0),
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
                                                : controller.productImages
                                                    .length, (index) {
                                          List images = [];
                                          if (controller.isEditMode) {
                                            images.addAll(controller.oldImages);
                                            images.addAll(
                                                controller.productImages);
                                          } else {
                                            images.addAll(
                                                controller.productImages);
                                          }
                                          final image = images[index];

                                          return Padding(
                                            padding: const EdgeInsets.only(
                                                right: 12),
                                            child: Container(
                                              height: 64,
                                              width: 64,
                                              alignment: Alignment.topRight,
                                              decoration: BoxDecoration(
                                                image:
                                                    image.runtimeType == String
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
                                                    color: AcnooAppColors
                                                        .kPrimary
                                                        .withOpacity(0.10)),
                                              ),
                                              child: InkWell(
                                                onTap: () => Get.dialog(
                                                  ShowRemoveAlert(
                                                    msg:
                                                        'Are you sure you want to delete this photo?',
                                                    onCancel: () =>
                                                        Get.close(1),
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
                                                  color:
                                                      AcnooAppColors.kPrimary),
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
                                ).marginOnly(bottom: 20),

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
                                  ).marginOnly(bottom: 16),
                                  controller.selectedCategory,
                                ),

                                // Article Code / Product Code / SKU Code
                                Visibility(
                                  visible: controller.drawerSettings[
                                      "item_info"]!["sku_code"]!,
                                  //     ||
                                  // controller.drawerSettings["item_info"]![
                                  //     "barcode_scanning"]!,
                                  child: Row(
                                    children: [
                                      // SKU Code Field
                                      Visibility(
                                        visible: controller.drawerSettings[
                                            "item_info"]!["sku_code"]!,
                                        child: Expanded(
                                          flex: 6,
                                          child: TextFormField(
                                            controller: controller
                                                .articleCodeController,
                                            decoration: InputDecoration(
                                              labelText: 'Article Code',
                                              hintText: 'Enter article code',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        // visible: controller.drawerSettings[
                                        //         "item_info"]!["sku_code"]! &&
                                        //     controller.drawerSettings[
                                        //             "scanner_settings"]![
                                        //         "barcode_scanner"]!,
                                        child: const Gap(14),
                                      ),

                                      // Scan Button
                                      Visibility(
                                        // visible: controller.drawerSettings[
                                        //         "scanner_settings"]![
                                        //     "barcode_scanner"]!,
                                        child: Expanded(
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
                                        ),
                                      )
                                    ],
                                  ).marginOnly(bottom: 20),
                                ),

                                // Product Type
                                Visibility(
                                  visible: controller.drawerSettings[
                                      "variation"]!["variation_menu"]!,
                                  child: ObxValue(
                                    (selectedProductType) =>
                                        DropdownButtonFormField2<String?>(
                                      buttonStyleData:
                                          AcnooDropdownStyle.buttonStyle,
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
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
                                      onChanged: (value) {
                                        controller.variationList.clear();
                                        selectedProductType.value = value;
                                      },
                                    ),
                                    controller.selectedProductType,
                                  ).marginOnly(bottom: 16),
                                ),
                              ],
                            ),
                          ),

                          // Product Variations
                          SliverToBoxAdapter(
                            child: ObxValue(
                              (productType) => Visibility(
                                visible: productType.value == 'Variation' &&
                                    controller.drawerSettings["variation"]![
                                        "variation_menu"]!,
                                child: ExpansionWidget(
                                  initiallyExpanded: true,
                                  titleBuilder: (animVal, easeInVal, expanded,
                                          toggleFunc) =>
                                      Material(
                                    child: InkWell(
                                      onTap: () => toggleFunc(animated: true),
                                      child: Container(
                                        padding:
                                            const EdgeInsets.only(left: 20),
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
                                            IconButton(
                                              onPressed: () async =>
                                                  await _handleVariationModal(
                                                context,
                                                controller,
                                              ),
                                              icon: Icon(Icons
                                                  .add_circle_outline_outlined),
                                              color: AcnooAppColors
                                                  .kParagraphColor,
                                              visualDensity: VisualDensity(
                                                  horizontal: -4, vertical: -4),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  content: controller.variationList.isEmpty
                                      ? Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset(
                                              'assets/images/acnoo_assets/empty_variation.png',
                                            ),
                                            const Gap(8),
                                            Text(
                                              'Add variation tab plus icon',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: AcnooAppColors
                                                        .kParagraphColor,
                                                  ),
                                            )
                                          ],
                                        ).marginSymmetric(vertical: 16)
                                      : ListView.builder(
                                          shrinkWrap: true,
                                          primary: false,
                                          addAutomaticKeepAlives: false,
                                          itemCount:
                                              controller.variationList.length,
                                          itemBuilder: (context, index) {
                                            var _variation =
                                                controller.variationList[index];
                                            return Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                20,
                                                index == 0 ? 12 : 0,
                                                20,
                                                12,
                                              ),
                                              child: Slidable(
                                                child: __buildVariationTile(
                                                  context,
                                                  variation: _variation,
                                                  hasColor:
                                                      controller.drawerSettings[
                                                                  'variation']
                                                              ?['color'] ??
                                                          false,
                                                  hasSize:
                                                      controller.drawerSettings[
                                                                  'variation']
                                                              ?['size'] ??
                                                          false,
                                                  hasWeight:
                                                      controller.drawerSettings[
                                                                  'variation']
                                                              ?['weight'] ??
                                                          false,
                                                  hasCapacity:
                                                      controller.drawerSettings[
                                                                  'variation']
                                                              ?['capacity'] ??
                                                          false,
                                                  hasType:
                                                      controller.drawerSettings[
                                                                  'variation']
                                                              ?['type'] ??
                                                          false,
                                                ),
                                                direction: Axis.horizontal,
                                                endActionPane: ActionPane(
                                                  motion: DrawerMotion(),
                                                  children: [
                                                    SlidableAction(
                                                      onPressed:
                                                          (context) async {
                                                        await _handleVariationModal(
                                                          context,
                                                          controller,
                                                          variation: _variation,
                                                        );
                                                      },
                                                      borderRadius: BorderRadius
                                                          .horizontal(
                                                        left:
                                                            Radius.circular(8),
                                                      ),
                                                      icon: IconlyLight.edit,
                                                      foregroundColor:
                                                          AcnooAppColors.k09,
                                                      backgroundColor:
                                                          AcnooAppColors.k09
                                                              .withOpacity(.05),
                                                    ),
                                                    SlidableAction(
                                                      onPressed: (context) {
                                                        controller.variationList
                                                            .removeWhere(
                                                          (element) =>
                                                              element?.id ==
                                                              _variation?.id,
                                                        );
                                                        controller.update();
                                                      },
                                                      borderRadius: BorderRadius
                                                          .horizontal(
                                                        right:
                                                            Radius.circular(8),
                                                      ),
                                                      icon: IconlyLight.delete,
                                                      foregroundColor:
                                                          AcnooAppColors.k06,
                                                      backgroundColor:
                                                          AcnooAppColors.k06
                                                              .withOpacity(.05),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ),
                              controller.selectedProductType,
                            ),
                          ),

                          // Other Product Info
                          SliverPadding(
                            padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                            sliver: SliverList.list(
                              children: [
                                // Brand & Model
                                Visibility(
                                  visible: controller.drawerSettings[
                                          "item_info"]!["model"]! ||
                                      controller.drawerSettings["item_info"]![
                                          "brand"]!,
                                  child: Row(
                                    children: [
                                      // Brand Dropdown
                                      Visibility(
                                        visible: controller.drawerSettings[
                                            "item_info"]!["brand"]!,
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
                                                  title:
                                                      controller.drawerSettings[
                                                                  "item_info"]![
                                                              "model"]!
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
                                        visible: controller.drawerSettings[
                                                "item_info"]!["model"]! &&
                                            controller.drawerSettings[
                                                "item_info"]!["brand"]!,
                                        child: const Gap(16),
                                      ),

                                      // Model Dropdown
                                      Visibility(
                                        visible: controller.drawerSettings[
                                            "item_info"]!["model"]!,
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
                                                  title:
                                                      controller.drawerSettings[
                                                                  'item_info']![
                                                              'brand']!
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
                                  visible: controller.drawerSettings[
                                      "item_info"]!["warranty"]!,

                                  // ||controller
                                  // .drawerSettings['Items Variation']![
                                  //     'Type']!
                                  // ,
                                  child: Row(
                                    children: [
                                      // Product Warrenty Dropdown
                                      Visibility(
                                        visible: controller.drawerSettings[
                                            "item_info"]!['warranty']!,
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

  Future<void> _handleVariationModal(
    BuildContext context,
    AddNewProductController controller, {
    productModel.CustomVariation? variation,
  }) async {
    await showModalBottomSheet(
      context: context,
      builder: (_) => __BuildVariationSheet(
        previousList: controller.variationList,
        hasColor: controller.drawerSettings['variation']?['color'] ?? false,
        hasSize: controller.drawerSettings['variation']?['size'] ?? false,
        hasWeight: controller.drawerSettings['variation']?['weight'] ?? false,
        hasCapacity:
            controller.drawerSettings['variation']?['capacity'] ?? false,
        hasType: controller.drawerSettings['variation']?['type'] ?? false,
        hasSerialNo:
            controller.drawerSettings['variation']?['serial_no'] ?? false,
        controller: controller,
        // colorList: controller.productColorRepo.productColor,
        // sizeList: controller.productSizeRepo.productSizes,
        // weightList: controller.productWeightRepo.productWeights,
        // capacityList: controller.productCapacityRepo.productCapacitys,
        // typesList: controller.productTypeRepo.productTypes,
        variation: variation,
        onSave: (newVariation) {
          if (variation == null) {
            controller.variationList.add(newVariation);
          } else {
            int _index = controller.variationList.indexWhere(
              (element) => element?.id == variation.id,
            );
            if (_index != -1) {
              controller.variationList[_index] = newVariation;
            }
          }

          num _totalQty = controller.variationList.fold<num>(
            0,
            (p, eV) => p + (eV?.quantity ?? 0),
          );

          controller.productQtyController.text = _totalQty.addCommaSeparator;

          controller.update();
        },
      ),
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
    );
  }

  Widget __buildVariationTile(
    BuildContext context, {
    productModel.CustomVariation? variation,

    //------------------Visibility Props------------------//
    bool hasColor = true,
    bool hasSize = true,
    bool hasWeight = true,
    bool hasCapacity = true,
    bool hasType = true,
    //------------------Visibility Props------------------//
  }) {
    if (variation == null) return SizedBox.shrink();
    Map<String, String?> _data = {
      if (hasColor) "Color": variation.color?.name,
      if (hasSize) "Size": variation.size?.name,
      if (hasWeight) "Weight": variation.weight?.name,
      if (hasCapacity) "Capacity": variation.capacity?.name,
      if (hasType) "Type": variation.type?.name,
      "QTY": variation.quantity.toString(),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: _size.width * 0.024,
            vertical: 8,
          ),
          width: _size.width,
          decoration: BoxDecoration(
            border: Border.all(color: AcnooAppColors.kLine),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Wrap(
            direction: Axis.horizontal,
            runSpacing: 5,
            children: _data.entries
                .map(
                  (v) => SizedBox(
                    width: (_size.width / 3) - (_size.width * 0.024),
                    child: Text.rich(
                      TextSpan(
                        text: '${v.key} : ',
                        children: [
                          TextSpan(
                            text: v.value ?? 'N/A',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AcnooAppColors.k02,
                                    ),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.start,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AcnooAppColors.kParagraphColor,
                          ),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class __BuildVariationSheet extends StatefulWidget {
  const __BuildVariationSheet({
    super.key,
    required this.previousList,
    //------------------Visibility Props------------------//
    this.hasColor = true,
    this.hasSize = true,
    this.hasWeight = true,
    this.hasCapacity = true,
    this.hasType = true,
    this.hasSerialNo = true,
    //------------------Visibility Props------------------//
    //------------------Fields Repos------------------//
    required this.controller,
    //------------------Fields Repos------------------//

    this.variation,
    required this.onSave,
  });
  //------------------Visibility Props------------------//
  final bool hasColor;
  final bool hasSize;
  final bool hasWeight;
  final bool hasCapacity;
  final bool hasType;
  final bool hasSerialNo;
  //------------------Visibility Props------------------//
  //------------------Fields Repos------------------//
  final AddNewProductController controller;
  //------------------Fields Repos------------------//

  final productModel.CustomVariation? variation;

  final List<productModel.CustomVariation?> previousList;

  // For Validation Only
  final void Function(productModel.CustomVariation? newVariation) onSave;

  @override
  State<__BuildVariationSheet> createState() => __BuildVariationSheetState();
}

class __BuildVariationSheetState extends State<__BuildVariationSheet> {
  colorModel.ProductColor? selectedColor;
  sizeModel.ProductSize? selectedSize;
  weightModel.Weight? selectedWeight;
  capacityModel.Capacity? selectedCapacity;
  typeModel.Types? selectedType;
  List<String> selectedSerial = [];

  late final _qtyController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _handleVariationValidation(
    productModel.CustomVariation currentVariation,
  ) {
    bool _alreadyAdded = widget.previousList.any((element) {
      return (element?.color?.id == currentVariation.color?.id &&
              element?.size?.id == currentVariation.size?.id &&
              element?.weight?.id == currentVariation.weight?.id &&
              element?.capacity?.id == currentVariation.capacity?.id &&
              element?.type?.id == currentVariation.type?.id) &&
          (element!.id != widget.variation!.id);
    });

    if (_alreadyAdded) {
      return 'Duplicate Found!. This variaton is already added to the list';
    }

    return null;
  }

  bool _isEditMode = false;

  void _checkIfEditMode(bool mode) {
    if (!mode) return;

    selectedColor = widget.variation?.color;
    selectedSize = widget.variation?.size;
    selectedWeight = widget.variation?.weight;
    selectedCapacity = widget.variation?.capacity;
    selectedType = widget.variation?.type;
    selectedSerial = widget.variation?.serialNo ?? [];
    _qtyController.text = widget.variation?.quantity.toString() ?? '';
  }

  late final _controller = widget.controller;

  Future<void> _initRepos() async {
    try {
      await _controller.productColorRepo.getColorList();
      await _controller.productSizeRepo.getSizeList();
      await _controller.productWeightRepo.getWeightList();
      await _controller.productCapacityRepo.getCapacityList();
      await _controller.productTypeRepo.getTypeList();
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    _initRepos().then((value) => setState(() {}));
    _isEditMode = widget.variation != null;
    _checkIfEditMode(_isEditMode);
    super.initState();
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;
        return SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: AcnooAppColors.kLine),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isEditMode ? 'Edit Variation' : 'Add Variation',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.close),
                        visualDensity: const VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                      )
                    ],
                  ),
                ),

                // Fields
                Wrap(
                  runAlignment: WrapAlignment.start,
                  alignment: WrapAlignment.start,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  children: [
                    // Color Dropdown
                    widget.hasColor
                        ? SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.036),
                            child: DropdownButtonFormField2<
                                colorModel.ProductColor?>(
                              decoration: InputDecoration(labelText: 'Color'),
                              hint: Text('Select Color'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedColor,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    // selecteo.value = null;
                                    await Get.offNamed(
                                      '/product-color-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _color = _controller
                                            .productColorRepo.productColor
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedColor = _color;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Colors List
                                ..._controller.productColorRepo.productColor
                                    .map(
                                  (color) => DropdownMenuItem(
                                    key: Key(color.id.toString()),
                                    child: Text(color.name ?? 'N/A'),
                                    value: color,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedColor = value,
                              ),
                            ),
                          ).marginOnly(
                            right: _size.width * 0.016,
                            bottom: _size.height * 0.020,
                          )
                        : SizedBox.shrink(),

                    // Size Dropodown
                    widget.hasSize
                        ? SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.036),
                            child: DropdownButtonFormField2<
                                sizeModel.ProductSize?>(
                              decoration: InputDecoration(labelText: 'Size'),
                              hint: Text('Select Size'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedSize,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    // selecteo.value = null;
                                    await Get.offNamed(
                                      '/product-size-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _pSize = _controller
                                            .productSizeRepo.productSizes
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedSize = _pSize;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Size List
                                ..._controller.productSizeRepo.productSizes.map(
                                  (pSize) => DropdownMenuItem(
                                    key: Key(pSize.id.toString()),
                                    child: Text(pSize.name ?? 'N/A'),
                                    value: pSize,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedSize = value,
                              ),
                            ),
                          ).marginOnly(
                            right: _size.width * 0.016,
                            bottom: _size.height * 0.020,
                          )
                        : SizedBox.shrink(),

                    // Weight Dropdown
                    widget.hasWeight
                        ? SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.036),
                            child:
                                DropdownButtonFormField2<weightModel.Weight?>(
                              decoration: InputDecoration(labelText: 'Weight'),
                              hint: Text('Select Weight'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedWeight,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    // selecteo.value = null;
                                    await Get.offNamed(
                                      '/product-weight-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _weight = _controller
                                            .productWeightRepo.productWeights
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedWeight = _weight;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Weight List
                                ..._controller.productWeightRepo.productWeights
                                    .map(
                                  (pWeight) => DropdownMenuItem(
                                    key: Key(pWeight.id.toString()),
                                    child: Text(pWeight.name ?? 'N/A'),
                                    value: pWeight,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedWeight = value,
                              ),
                            ),
                          ).marginOnly(
                            right: _size.width * 0.016,
                            bottom: _size.height * 0.020,
                          )
                        : SizedBox.shrink(),

                    // Capacity Dropdown
                    widget.hasCapacity
                        ? SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.036),
                            child: DropdownButtonFormField2<
                                capacityModel.Capacity?>(
                              decoration:
                                  InputDecoration(labelText: 'Capacity'),
                              hint: Text('Select Capacity'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedCapacity,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    // selecteo.value = null;
                                    await Get.offNamed(
                                      '/product-capacity-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _pCapacity = _controller
                                            .productCapacityRepo
                                            .productCapacitys
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedCapacity = _pCapacity;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Capacity List
                                ..._controller
                                    .productCapacityRepo.productCapacitys
                                    .map(
                                  (pCapacity) => DropdownMenuItem(
                                    key: Key(pCapacity.id.toString()),
                                    child: Text(pCapacity.name ?? 'N/A'),
                                    value: pCapacity,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedCapacity = value,
                              ),
                            ),
                          ).marginOnly(
                            right: _size.width * 0.016,
                            bottom: _size.height * 0.020,
                          )
                        : SizedBox.shrink(),

                    // Types Dropdown
                    widget.hasType
                        ? SizedBox(
                            width: (_size.width / 2) - (_size.width * 0.036),
                            child: DropdownButtonFormField2<typeModel.Types?>(
                              decoration: InputDecoration(labelText: 'Type'),
                              hint: Text('Select Type'),
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              value: selectedType,
                              items: [
                                // First Item
                                AcnooDropdownStyle.firstItem(
                                  title: '#',
                                  actionTitle: '+ Add New',
                                  value: null,
                                  onTap: () async {
                                    // selecteo.value = null;
                                    await Get.offNamed(
                                      '/product-type-list',
                                      //Sending blank object to trigger !=null condition on CategoryListView
                                      arguments: {},
                                    )?.then((value) {
                                      if (value != null && value is int?) {
                                        var _pType = _controller
                                            .productTypeRepo.productTypes
                                            .firstWhere(
                                          (element) => element.id == value,
                                        );
                                        selectedType = _pType;
                                      }
                                      setState(() {});
                                    });
                                  },
                                ),

                                // Capacity List
                                ..._controller.productTypeRepo.productTypes.map(
                                  (pType) => DropdownMenuItem(
                                    key: Key(pType.id.toString()),
                                    child: Text(pType.name ?? 'N/A'),
                                    value: pType,
                                  ),
                                )
                              ],
                              onChanged: (value) => setState(
                                () => selectedType = value,
                              ),
                            ),
                          ).marginOnly(
                            right: _size.width * 0.016,
                            bottom: _size.height * 0.020,
                          )
                        : SizedBox.shrink(),

                    // Qty & Serial No.
                    SizedBox(
                      width: (_size.width / 2) - (_size.width * 0.036),
                      child: TextFormField(
                        controller: _qtyController,
                        readOnly: selectedSerial.isNotEmpty,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Qty',
                          hintText: 'Enter Qty',
                          suffixIcon: !widget.hasSerialNo
                              ? null
                              : IconButton(
                                  onPressed: () => _getSerialNoPopup(context),
                                  icon: Icon(FeatherIcons.list),
                                ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Quantity cannot be empty';
                          }
                          return null;
                        },
                        inputFormatters: [
                          AcnooInputNumberFormatter.commaSeparator,
                        ],
                      ),
                    ),
                  ],
                ).marginSymmetric(
                  horizontal: _size.width * 0.020,
                  vertical: _size.height * 0.024,
                ),

                TextButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;

                    int _qty =
                        (int.tryParse(_qtyController.text.removeComma) ?? 0);

                    var _newVariation = productModel.CustomVariation(
                      id: _isEditMode
                          ? widget.variation?.id
                          : (widget.previousList.length + 1),
                      color: selectedColor,
                      size: selectedSize,
                      weight: selectedWeight,
                      capacity: selectedCapacity,
                      type: selectedType,
                      serialNo: selectedSerial,
                      quantity: _qty,
                    );

                    var _status = _handleVariationValidation(_newVariation);

                    if (_status != null) {
                      Get.rawSnackbar(
                        messageText: Text(
                          _status,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AcnooAppColors.kWhite,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                        animationDuration: const Duration(milliseconds: 350),
                        duration: const Duration(milliseconds: 2500),
                        backgroundColor: AcnooAppColors.kPrimary,
                      );
                      return;
                    }

                    widget.onSave.call(_newVariation);
                    Navigator.pop(context);
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Save'),
                ).marginOnly(left: 20, right: 20, bottom: 16),
                SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _getSerialNoPopup(BuildContext context) async {
    var _slResult = await showDialog(
      context: context,
      builder: (popupContext) => PurchaseProductSerialNoPopup(
        productName: '',
        previousSerialNumbers: selectedSerial,
        newlyAddedSerials: selectedSerial,
        onSave: (updatedSL) => setState(() {
          selectedSerial = updatedSL;
        }),
      ),
    );

    if (_slResult != null && _slResult is int) {
      _qtyController.text = _slResult.addCommaSeparator;
    }
  }
}
