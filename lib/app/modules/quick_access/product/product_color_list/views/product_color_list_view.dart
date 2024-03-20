import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/product_color_list_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/helper_widgets/acnoo_search_field.dart';

class ProductColorListView extends StatelessWidget {
  const ProductColorListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductColorListController>(
      init: ProductColorListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: const Text('Product Color')),
              body: AcnooScaffoldContainer(
                topBar: Row(
                  children: [
                    // Color Search Field
                    Expanded(
                      child: AcnooSearchInputField(
                        decoration: const InputDecoration(),
                        showFilterSuffix: false,
                        onChanged: (value) {
                          controller.searchController.text = value;
                          controller.handleSearch(query: value);
                        },
                      ).marginOnly(right: 8.fWidth(_size)),
                    ),

                    // Add New Color Button
                    InkWell(
                      onTap: () async => await Get.toNamed(
                        '/add-new-product-color',
                        arguments: {'isEditMode': false},
                      )
                          ?.then((_) => controller.handleSearch(
                              query: controller.searchController.text))
                          .then((_) => controller.update()),
                      child: Container(
                        height: 48.fWidth(_size),
                        width: 48.fWidth(_size),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: AcnooAppColors.kPrimary,
                          ),
                        ),
                        child: Icon(
                          Icons.add,
                          color: AcnooAppColors.kPrimary,
                        ),
                      ),
                    )
                  ],
                ).marginOnly(
                  left: 20,
                  top: 20,
                  right: 20,
                ),
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : controller.productColorList.isEmpty
                        ? AcnooEmptyScreen(yourMsg: 'No Color Found')
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            addAutomaticKeepAlives: false,
                            shrinkWrap: true,
                            itemCount: controller.productColorList.length,
                            itemBuilder: (context, index) {
                              final _pColor =
                                  controller.productColorList[index];

                              return InkWell(
                                onTap: () => Get.arguments == null
                                    ? null
                                    : Get.back(result: _pColor.id),
                                child: Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(24, 16, 22, 16),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _pColor.name ?? 'N/A',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 16,
                                          color: AcnooAppColors.k02,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () async =>
                                                await Get.toNamed(
                                              '/add-new-product-color',
                                              arguments: {
                                                'isEditMode': true,
                                                'editValue': _pColor,
                                              },
                                            )?.then((value) {
                                              controller.handleSearch();
                                            }),
                                            child: Icon(
                                              IconlyLight.edit,
                                              size: 20,
                                              color: AcnooAppColors.k09,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          InkWell(
                                            onTap: () => Get.dialog(
                                              ShowRemoveAlert(
                                                msg:
                                                    'Are you sure you want to remove this brand?',
                                                onCancel: () => Get.close(1),
                                                onYes: () {
                                                  controller
                                                      .deleteColor(_pColor.id!);
                                                  Get.close(1);
                                                },
                                              ),
                                            ),
                                            child: Icon(
                                              IconlyLight.delete,
                                              size: 20,
                                              color: AcnooAppColors.k06,
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ),
          );
        },
      ),
    );
  }
}
