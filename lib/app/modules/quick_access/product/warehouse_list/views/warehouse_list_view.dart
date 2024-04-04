import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/empty_view.dart';
import '../controllers/warehouse_list_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../../core/helpers/extensions.dart';

import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;

class WarehouseListView extends StatelessWidget {
  const WarehouseListView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseListController>(
      init: WarehouseListController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(title: const Text('Warehouse')),
              body: AcnooScaffoldContainer(
                topBar: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Warehouse SearchField
                    Expanded(
                      child: TextFormField(
                        controller: controller.searchController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(FeatherIcons.search),
                          hintText: 'Search here...',
                        ),
                        onChanged: (value) => controller.update(),
                      ).marginOnly(right: 16.fWidth(_size)),
                    ),

                    // Add Warehouse Button
                    InkWell(
                      onTap: () async => await Get.toNamed(
                        '/add-warehouse',
                        arguments: {'isEditMode': false},
                      )!
                          .then((value) => controller.update()),
                      child: Container(
                        height: 48.fWidth(_size),
                        width: 48.fWidth(_size),
                        alignment: Alignment.center,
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
                ).marginAll(20.fWidth(_size)),
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : controller.warehouseRepo.warehouseList.isEmpty
                        ? AcnooEmptyScreen(yourMsg: 'No Warehouse Added')
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.fWidth(_size),
                            ),
                            itemCount:
                                controller.warehouseRepo.warehouseList.length,
                            itemBuilder: (context, index) {
                              controller.foundWarehouse(
                                controller
                                    .warehouseRepo.warehouseList[index].name
                                    ?.toLowerCase()
                                    .contains(
                                      controller.searchController.text
                                          .toLowerCase(),
                                    ),
                              );
                              final _warehouse =
                                  controller.warehouseRepo.warehouseList[index];
                              return Visibility(
                                visible: controller.foundWarehouse.value,
                                child: __buildWarehouseTile(
                                  context,
                                  _warehouse,
                                  onTap: () => Get.arguments != null
                                      ? Get.back(
                                          result: _warehouse.id,
                                          closeOverlays: true,
                                        )
                                      : showModalBottomSheet(
                                          context: context,
                                          builder: (modalContext) =>
                                              __buildBottomModal(
                                            modalContext,
                                            _warehouse,
                                            onDelete: () => showDialog(
                                              context: context,
                                              builder: (popupContext) =>
                                                  ShowRemoveAlert(
                                                msg:
                                                    'Are you sure you want to remove this brand?',
                                                onCancel: () =>
                                                    Navigator.pop(popupContext),
                                                onYes: () async {
                                                  await controller
                                                      .deleteWarehouse(
                                                        _warehouse.id,
                                                      )
                                                      .then(
                                                        (value) =>
                                                            Navigator.pop(
                                                                popupContext),
                                                      );
                                                },
                                              ),
                                            ),
                                            onEdit: () async {
                                              Navigator.pop(modalContext);
                                              await Get.toNamed(
                                                '/add-warehouse',
                                                arguments: {
                                                  'isEditMode': true,
                                                  'editWarehouseValue':
                                                      _warehouse,
                                                },
                                              )?.then((value) =>
                                                  controller.update());
                                            },
                                          ),
                                          isScrollControlled: true,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(30),
                                            ),
                                          ),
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

  Widget __buildWarehouseTile(
    BuildContext context,
    wm.Warehouse warehouse, {
    void Function()? onTap,
  }) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.zero,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${warehouse.name ?? 'N/A'}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              'Stock Value',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AcnooAppColors.kParagraphColor,
                  ),
            )
          ],
        ),
        subtitle: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // TODO:Add This value from api later
              'Product: ${0}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AcnooAppColors.kParagraphColor,
                  ),
            ),
            Text(
              // TODO:Add This value from api later
              "${AcnooUtils.businessCurrency}${5000000.addCommaSeparator}",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
            )
          ],
        ),
      ),
    );
  }

  Widget __buildBottomModal(
    BuildContext context,
    wm.Warehouse warehouse, {
    required void Function() onDelete,
    required void Function() onEdit,
  }) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AcnooAppColors.kLine),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'View Details',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                  visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                )
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: {
              "Name": warehouse.name,
              "Phone Number": warehouse.phone,
              "Email": warehouse.email,
              "Address": warehouse.address,
              "State": warehouse.city,
              "Zip Code": warehouse.zipCode,
              "Product": null,
              "Stock value": 50000,
              "Status": warehouse.status == 1 ? 'Active' : 'Inactive',
              "Note": null,
            }
                .entries
                .map(
                  (e) => AcnooInfoRow(
                    key: ValueKey(e.key),
                    title: e.key,
                    value: e.value != null ? e.value.toString() : "N/A",
                    valueTextStyle:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: switch (e.key.trim().toLowerCase()) {
                                'name' => AcnooAppColors.kPrimary,
                                'status' => e.value == 'Active'
                                    ? AcnooAppColors.k09
                                    : AcnooAppColors.k05,
                                _ => null,
                              },
                            ),
                    onTap: switch (e.key.trim().toLowerCase()) {
                      'name' => () {
                          Navigator.pop(context);
                          Get.toNamed(
                            '/warehouse-details',
                            parameters: {
                              'id': warehouse.id.toString(),
                              'name': warehouse.name.toString(),
                            },
                          );
                        },
                      _ => null,
                    },
                  ),
                )
                .toList(),
          ).marginSymmetric(horizontal: 20, vertical: 12),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: onDelete,
                  child: Text('Delete'),
                  style: AcnooButtonStyle.kTertiaryButton,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextButton(
                  onPressed: onEdit,
                  child: Text('Edit'),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                ),
              )
            ],
          ).marginSymmetric(horizontal: 20, vertical: 16)
        ],
      ),
    );
  }
}
