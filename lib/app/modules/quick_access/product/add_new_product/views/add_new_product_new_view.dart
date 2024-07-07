import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/capacity/capacities_model.dart'
    as capacityModel;
import '../../../../../data/products/colors/colors_model.dart' as colorModel;
import '../../../../../data/products/products/products_model.dart'
    as productModel;
import '../../../../../data/products/sizes/sizes_model.dart' as sizeModel;
import '../../../../../data/products/types/types_model.dart' as typeModel;
import '../../../../../data/products/warehouse/warehouse_model.dart'
    as warehouseModel;
import '../../../../../data/products/weight/weights_mode.dart' as weightModel;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_suffix.dart';
import '../../../../../widgets/helper_widgets/sticky_header_delegate.dart';
import '../../../sales/add_items/widgets/serial_no_popup.dart';
import '../controllers/add_new_product_controller.dart';
import '../widget/product_settings_drawer.dart';

part '../widget/add_variation_page.dart';
part '../widget/pricing_tab.dart';
part '../widget/stock_tab.dart';

class AddNewProductNewView extends StatelessWidget {
  const AddNewProductNewView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenHP = AcnooGlobalSpacing.screeXPadding;
    final _screenVP = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            key: controller.scaffoldKey,
            appBar: AppBar(
              title: Text(
                controller.isEditMode
                    ? LangKeys.editProduct.tr
                    : LangKeys.addNewProduct.tr,
              ),
              actions: [
                // Add Product Image Button
                Visibility(
                  visible:
                      controller.drawerSettings["item_info"]?["image"] ?? false,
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
              padding: EdgeInsets.fromLTRB(_screenHP, 12, _screenHP, 16),
              child: TextButton(
                onPressed: () {
                  if (controller.formKey.currentState!.validate()) {
                    final isVariation =
                        controller.selectedProductType.value?.name ==
                            'Variation';
                    final qty =
                        int.tryParse(controller.productQtyController.text) ?? 0;

                    if (isVariation && controller.variationList.isEmpty) {
                      return showScaffoldToast(
                        context: context,
                        message: LangKeys.verificationListCannotBeEmpty.tr,
                      );
                    } else if (!isVariation && qty > 0) {
                      final hasPurchasePrice =
                          controller.purchasePriceController.text.isNotEmpty;
                      final hasSalePrice =
                          controller.salesPriceController.text.isNotEmpty;
                      if (!hasSalePrice || !hasPurchasePrice) {
                        return showScaffoldToast(
                          context: context,
                          message: LangKeys
                              .purchaseAndSalePriceCannotBeEmptyIfProductHasQuantity
                              .tr,
                        );
                      }
                    }

                    controller.isEditMode
                        ? controller.handleEditing()
                        : controller.handleAddProduct();
                  }
                },
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text(LangKeys.saveAndPublished.tr),
              ),
            ),

            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : Form(
                      key: controller.formKey,
                      child: DefaultTabController(
                        initialIndex: controller.currentTab,
                        length: controller.selectedProductType.value ==
                                productModel.ProductType.Variation
                            ? 1
                            : 2,
                        child: CustomScrollView(
                          slivers: [
                            // Product Images
                            SliverToBoxAdapter(
                              child: Visibility(
                                visible: controller.drawerSettings["item_info"]
                                        ?["image"] ??
                                    false,
                                child: Visibility(
                                  visible: controller.isEditMode
                                      ? controller.oldImages.isNotEmpty ||
                                          controller.productImages.isNotEmpty
                                      : controller.productImages.isNotEmpty,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: SingleChildScrollView(
                                      padding: EdgeInsets.fromLTRB(
                                        _screenHP,
                                        _screenVP,
                                        _screenHP,
                                        0,
                                      ),
                                      reverse: true,
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        // crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          ...List.generate(
                                              controller.isEditMode
                                                  ? (controller
                                                          .oldImages.length +
                                                      controller
                                                          .productImages.length)
                                                  : controller.productImages
                                                      .length, (index) {
                                            List images = [];
                                            if (controller.isEditMode) {
                                              images
                                                  .addAll(controller.oldImages);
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
                                                  image: image.runtimeType ==
                                                          String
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
                                                      msg: LangKeys
                                                          .areYouSureYouWantSToDeleteThisPhoto
                                                          .tr,
                                                      onCancel: () =>
                                                          Get.close(1),
                                                      onYes: () {
                                                        if (image.runtimeType ==
                                                            String) {
                                                          controller.oldImages
                                                              .remove(image);
                                                        } else {
                                                          controller
                                                              .productImages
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
                                                    color: AcnooAppColors
                                                        .kPrimary),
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
                              padding: EdgeInsets.fromLTRB(
                                _screenHP,
                                20,
                                _screenHP,
                                0,
                              ),
                              sliver: SliverList.list(
                                children: [
                                  // Product Name
                                  TextFormField(
                                    controller:
                                        controller.productNameController,
                                    keyboardType: TextInputType.name,
                                    decoration: InputDecoration(
                                      labelText: LangKeys.productNames.tr,
                                      hintText: LangKeys.enterProductName.tr,
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return LangKeys
                                            .pleaseEnterProductName.tr;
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
                                      iconStyleData:
                                          AcnooDropdownStyle.iconStyle,
                                      dropdownStyleData:
                                          AcnooDropdownStyle.dropdownStyle,
                                      style:
                                          AcnooDropdownStyle.textStyle.copyWith(
                                        // TODO: Fix Dropdown Overflow later
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      menuItemStyleData:
                                          AcnooDropdownStyle.menuItemStyle,
                                      isExpanded: true,
                                      decoration: InputDecoration(
                                        labelText: LangKeys.productCategory.tr,
                                      ),
                                      hint: Text(
                                        LangKeys.selectProductCategory.tr,
                                        style: Theme.of(context)
                                            .inputDecorationTheme
                                            .hintStyle,
                                      ),
                                      value: selectedCategory.value,
                                      items: [
                                        // First Item
                                        AcnooDropdownStyle.firstItem(
                                          title: LangKeys.selectCategory.tr,
                                          actionTitle:
                                              '+ ${LangKeys.addNew.tr}',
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
                                          return LangKeys
                                              .pleaseSelectProductCategory.tr;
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
                                                labelText:
                                                    LangKeys.articleCode.tr,
                                                hintText: LangKeys
                                                    .enterArticleCode.tr,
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
                                              onTap: () =>
                                                  controller.scanBarcode(),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10),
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
                                                  color:
                                                      AcnooAppColors.kPrimary,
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
                                          DropdownButtonFormField2<
                                              productModel.ProductType?>(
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
                                          labelText: LangKeys.productType.tr,
                                        ),
                                        isExpanded: true,
                                        value: selectedProductType.value,
                                        items: productModel.ProductType.values
                                            .map(
                                              (e) => DropdownMenuItem<
                                                  productModel.ProductType>(
                                                child: Text(e.name),
                                                value: e,
                                              ),
                                            )
                                            .toList(),
                                        // Disabling dropdown if Variation is turned off
                                        onChanged: (value) {
                                          controller.variationList.clear();
                                          controller.serialNumbers.clear();
                                          controller.freeSerialNumbers.clear();
                                          controller.productQtyController
                                              .clear();
                                          controller.freeQtyController.clear();
                                          controller.currentTab = (value ==
                                                  productModel
                                                      .ProductType.Variation)
                                              ? 0
                                              : controller.currentTab;
                                          selectedProductType.value = value;
                                          controller.update();
                                        },
                                      ),
                                      controller.selectedProductType,
                                    ).marginOnly(bottom: 20),
                                  ),
                                ],
                              ),
                            ),

                            // Product Variations
                            SliverToBoxAdapter(
                              child: ObxValue(
                                (productType) => Visibility(
                                  visible: productType.value ==
                                          productModel.ProductType.Variation &&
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
                                                    LangKeys
                                                        .productVariationWiseCode
                                                        .tr,
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: AcnooAppColors
                                                          .kPrimary,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              IconButton(
                                                onPressed: () async =>
                                                    await _handleVariationPage(
                                                  context,
                                                  controller,
                                                ),
                                                icon: Icon(Icons
                                                    .add_circle_outline_outlined),
                                                color: AcnooAppColors
                                                    .kParagraphColor,
                                                visualDensity: VisualDensity(
                                                    horizontal: -4,
                                                    vertical: -4),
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
                                                LangKeys
                                                    .productVariationTabPlusIcon
                                                    .tr,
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
                                              var _variation = controller
                                                  .variationList[index];
                                              return Slidable(
                                                child: InkWell(
                                                  onTap: () async =>
                                                      await _handleVariationPage(
                                                    context,
                                                    controller,
                                                    variation: _variation,
                                                    isEditMode:
                                                        controller.isEditMode,
                                                  ),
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
                                                    hasFreeQty: controller
                                                                    .drawerSettings[
                                                                'item_stock']?[
                                                            'free_quantity'] ??
                                                        false,
                                                    hasLowQty: controller
                                                                    .drawerSettings[
                                                                'item_stock']
                                                            ?['low_quantity'] ??
                                                        false,
                                                  ),
                                                ),
                                                direction: Axis.horizontal,
                                                endActionPane: ActionPane(
                                                  motion: DrawerMotion(),
                                                  children: [
                                                    SlidableAction(
                                                      onPressed:
                                                          (context) async {
                                                        await _handleVariationPage(
                                                          context,
                                                          controller,
                                                          variation: _variation,
                                                          isEditMode: controller
                                                              .isEditMode,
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
                                              );
                                            },
                                          ),
                                  ).marginOnly(bottom: 16),
                                ),
                                controller.selectedProductType,
                              ),
                            ),

                            // Other Product Info
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(
                                _screenHP,
                                0,
                                _screenHP,
                                0,
                              ),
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
                                                    AcnooDropdownStyle
                                                        .iconStyle,
                                                dropdownStyleData:
                                                    AcnooDropdownStyle
                                                        .dropdownStyle,
                                                style: AcnooDropdownStyle
                                                    .textStyle,
                                                menuItemStyleData:
                                                    AcnooDropdownStyle
                                                        .menuItemStyle,
                                                decoration: InputDecoration(
                                                  labelText: LangKeys.brand.tr,
                                                ),
                                                hint: Text(
                                                  LangKeys.selectBrand.tr,
                                                  style: Theme.of(context)
                                                      .inputDecorationTheme
                                                      .hintStyle,
                                                ),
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
                                                            : LangKeys
                                                                .selectBrand.tr,
                                                    actionTitle:
                                                        '+${LangKeys.addNew.tr}',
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
                                                      controller
                                                          .brandRepo
                                                          .brands
                                                          .length, (index) {
                                                    final brand = controller
                                                        .brandRepo
                                                        .brands[index];
                                                    return DropdownMenuItem(
                                                      child: Text(
                                                          brand.name ?? ''),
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
                                                    AcnooDropdownStyle
                                                        .iconStyle,
                                                dropdownStyleData:
                                                    AcnooDropdownStyle
                                                        .dropdownStyle,
                                                style: AcnooDropdownStyle
                                                    .textStyle,
                                                menuItemStyleData:
                                                    AcnooDropdownStyle
                                                        .menuItemStyle,
                                                decoration: InputDecoration(
                                                  labelText: LangKeys.model.tr,
                                                ),
                                                isExpanded: true,
                                                hint: Text(
                                                  LangKeys.selectModel.tr,
                                                  style: Theme.of(context)
                                                      .inputDecorationTheme
                                                      .hintStyle,
                                                ),
                                                value: selectedModel.value,
                                                items: [
                                                  // First Item
                                                  AcnooDropdownStyle.firstItem(
                                                    title:
                                                        controller.drawerSettings[
                                                                    'item_info']![
                                                                'brand']!
                                                            ? '#'
                                                            : LangKeys
                                                                .selectModel.tr,
                                                    actionTitle:
                                                        '+${LangKeys.addNew.tr}',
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
                                                          controller
                                                              .selectedBrand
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
                                                        overflow: TextOverflow
                                                            .ellipsis,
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
                                                    AcnooDropdownStyle
                                                        .iconStyle,
                                                dropdownStyleData:
                                                    AcnooDropdownStyle
                                                        .dropdownStyle,
                                                style: AcnooDropdownStyle
                                                    .textStyle,
                                                menuItemStyleData:
                                                    AcnooDropdownStyle
                                                        .menuItemStyle,
                                                decoration: InputDecoration(
                                                  labelText: LangKeys
                                                      .productWarranty.tr,
                                                ),
                                                hint: Text(
                                                  LangKeys.selectWarranty.tr,
                                                  style: Theme.of(context)
                                                      .inputDecorationTheme
                                                      .hintStyle,
                                                ),
                                                value: selectedWarranty.value,
                                                items: [
                                                  // First Item
                                                  AcnooDropdownStyle.firstItem(
                                                    title: LangKeys
                                                        .selectWarranty.tr,
                                                    actionTitle:
                                                        '+${LangKeys.addNew.tr}',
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
                                                            .productWarrantys[
                                                        index];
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
                                    labelColor: AcnooAppColors.kPrimary,
                                    unselectedLabelColor:
                                        AcnooAppColors.kParagraphColor,
                                    onTap: (value) {
                                      bool _isStandard = controller
                                              .selectedProductType.value ==
                                          productModel.ProductType.Standard;
                                      if (_isStandard) {
                                        controller.currentTab = value;
                                      } else {
                                        controller.currentTab = 0;
                                      }
                                      controller.update();
                                    },
                                    tabs: [
                                      LangKeys.stock.tr,
                                      if (controller
                                              .selectedProductType.value ==
                                          productModel.ProductType.Standard)
                                        LangKeys.pricing.tr
                                    ].map((e) => Tab(text: e)).toList(),
                                  ),
                                ),
                              ),
                            ),

                            // Stock & Pricing TabBarView
                            SliverToBoxAdapter(
                              child: controller.currentTab == 0
                                  ? StockTab(controller: controller)
                                  : PricingTab(controller: controller),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleVariationPage(
    BuildContext context,
    AddNewProductController controller, {
    productModel.CustomVariation? variation,
    bool isEditMode = false,
  }) async {
    /*
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => __AddVariationPage(
          previousList: controller.variationList,
          controller: controller,
          variation: variation,
          isEditProduct: isEditMode,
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
            num _totalFreeQty = controller.variationList.fold<num>(
              0,
              (p, eV) => p + (eV?.freeQuantity ?? 0),
            );

            controller.productQtyController.text = _totalQty.addCommaSeparator;
            controller.freeQtyController.text = _totalFreeQty.addCommaSeparator;

            controller.update();
          },
        ),
      ),
    );
    */

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (modalContext) => __AddVariationModal(
        previousList: controller.variationList,
        controller: controller,
        variation: variation,
        isEditProduct: isEditMode,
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
          num _totalFreeQty = controller.variationList.fold<num>(
            0,
            (p, eV) => p + (eV?.freeQuantity ?? 0),
          );

          controller.productQtyController.text = _totalQty.addCommaSeparator;
          controller.freeQtyController.text = _totalFreeQty.addCommaSeparator;
          controller.update();
        },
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
    bool hasFreeQty = true,
    bool hasLowQty = true,
    //------------------Visibility Props------------------//
  }) {
    if (variation == null) return SizedBox.shrink();
    Map<String, String?> _variationData = {
      if (hasColor) LangKeys.color.tr: variation.color?.name,
      if (hasSize) LangKeys.size.tr: variation.size?.name,
      if (hasWeight) LangKeys.weight.tr: variation.weight?.name,
      if (hasCapacity) LangKeys.capacity.tr: variation.capacity?.name,
      if (hasType) LangKeys.type.tr: variation.type?.name,
      LangKeys.quantity.tr: variation.quantity?.addCommaSeparator,
      if (hasFreeQty)
        LangKeys.freeQty.tr: variation.freeQuantity?.addCommaSeparator,
      if (hasLowQty)
        LangKeys.lowQuantity.tr: variation.lowQuantity?.addCommaSeparator,
    };
    Map<String, String?> _priceData = {
      LangKeys.purchase.tr:
          "${AcnooUtils.businessCurrency}${(variation.purchasePrice ?? 0).addCommaSeparator}",
      LangKeys.sales.tr:
          "${AcnooUtils.businessCurrency}${(variation.salePrice ?? 0).addCommaSeparator}",
      LangKeys.wholeSale.tr:
          "${AcnooUtils.businessCurrency}${(variation.wholesalePrice ?? 0).addCommaSeparator}",
      LangKeys.dealer.tr:
          "${AcnooUtils.businessCurrency}${(variation.dealerPrice ?? 0).addCommaSeparator}",
      LangKeys.discount.tr: variation.discountType == LangKeys.fixed.tr
          ? "${AcnooUtils.businessCurrency}${(variation.discount ?? 0).addCommaSeparator}"
          : "${(variation.discount ?? 0).addCommaSeparator}%",
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        final _keyStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AcnooAppColors.kParagraphColor,
            );
        final _valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AcnooAppColors.k02,
            );

        return Container(
          width: _size.width,
          padding: EdgeInsets.symmetric(
            horizontal: _size.width * 0.024,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AcnooAppColors.kLine)),
            // borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Variation Info
              Expanded(
                flex: 12,
                child: Column(
                  children: [
                    ..._variationData.entries.map(
                      (e) => e.value == null
                          ? SizedBox.shrink()
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: _keyStyle),
                                      Text(" : ", style: _keyStyle),
                                    ],
                                  ),
                                ),
                                const RSizedBox(width: 2),
                                Flexible(
                                  flex: 3,
                                  child: Text(e.value!, style: _valueStyle),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 2),

              // Pricing Info
              Expanded(
                flex: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ..._priceData.entries.map(
                      (e) => e.value == null
                          ? SizedBox.shrink()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Flexible(
                                  flex: 4,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: _keyStyle),
                                      Text(' : ', style: _keyStyle),
                                    ],
                                  ),
                                ),
                                Flexible(
                                  flex: 3,
                                  child: Text(
                                    e.value!,
                                    textAlign: TextAlign.start,
                                    style: _valueStyle?.copyWith(
                                      color: switch (e.key.toLowerCase()) {
                                        'discount' => AcnooAppColors.k05,
                                        _ => null,
                                      },
                                    ),
                                  ),
                                )
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
