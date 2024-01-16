import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailsController>(
      init: ProductDetailsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Product Details'),
          actions: [
            IconButton(
              onPressed: () async =>
                  await Get.toNamed('/add-new-product', arguments: {
                "isEditMode": true,
                "editProductValue": controller.product,
              })?.then(
                (value) {
                  if (value != null && value is productsModel.Product) {
                    controller.product = value;
                    controller.assignProductInfo(value);
                    controller.update();
                  }
                },
              ),
              icon: Icon(IconlyBold.edit),
            ),
            IconButton(
              onPressed: () => Get.dialog(
                ShowRemoveAlert(
                  msg: 'Are you sure you want to delete this product?',
                  onCancel: () => Get.close(1),
                  onYes: () async {
                    await controller.deleteProduct(controller.product.id!).then(
                          (value) => Get.close(2),
                        );
                  },
                ),
              ),
              icon: Icon(IconlyBold.delete),
            )
          ],
        ),

        //Action Button
        // bottomNavigationBar: Container(
        //   padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        //   color: AcnooAppColors.kWhite,
        //   child: TextButton(
        //     onPressed: () => showDialog(
        //       context: context,
        //       //TODO:Fix Null check later
        //       builder: (context) => AddProductStockDialog(),
        //     ),
        //     style: AcnooButtonStyle.kPrimaryTextButton,
        //     child: Text('+ Add Stock'),
        //   ),
        // ),

        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Product Title
                Text(
                  controller.product.name ?? '',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                RSizedBox.vertical(2),
                Visibility(
                  visible: controller.product.skuCode != null,
                  child: Text.rich(
                    TextSpan(
                      text: 'Item Code: ',
                      children: [
                        TextSpan(
                          text: '${controller.product.skuCode}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.k03,
                      ),
                    ),
                  ),
                ),
                RSizedBox.vertical(16),

                //Product Details
                Container(
                  padding: REdgeInsets.fromLTRB(16, 16, 0, 12),
                  decoration: BoxDecoration(
                    color: Color(0xfff5f5f5),
                    border: Border(
                      top: BorderSide(
                        color: AcnooAppColors.kLine,
                      ),
                    ),
                  ),
                  child: Column(
                    children: controller.demoProductDetails.entries.map((e) {
                      return Visibility(
                        visible: e.value != null,
                        child: AcnooInfoRow(
                          title: e.key,
                          value: e.value,
                          titleTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                          valueTextStyle: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            color: e.key == 'Stock Qty'
                                ? AcnooAppColors.k09
                                : AcnooAppColors.k02,
                          ),
                          width: 160,
                        ),
                      );
                    }).toList(),
                  ),
                ),
                RSizedBox.vertical(24),

                //Stock Transactions
                /* Text(
                  'Stock Transactions',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 16.spMax,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                RSizedBox.vertical(16),
                ...List.generate(
                  8,
                  (index) => Padding(
                    padding: REdgeInsets.only(bottom: 16),
                    child: ProductCard(
                      productName: 'Opening Stock',
                      freeQty: 0,
                      articleCode: '20 Jun 2023',
                      purchasePrice: 150,
                      salesPrice: 200,
                      stockQty: 20,
                    ),
                  ),
                ) */
              ],
            ),
          ),
        ),
      ),
    );
  }
}
