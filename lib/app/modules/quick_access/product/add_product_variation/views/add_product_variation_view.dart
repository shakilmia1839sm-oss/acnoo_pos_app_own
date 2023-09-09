import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_product_variation_controller.dart';

class AddProductVariationView extends GetView<AddProductVariationController> {
  const AddProductVariationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductVariationController>(
      init: AddProductVariationController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Add Product')),
        body: AcnooScaffoldContainer(
          topBar: Padding(
            padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
            child: TextFormField(
              controller: controller.productNameController,
              decoration: InputDecoration(
                labelText: 'Product name',
                hintText: 'Enter Product name',
              ),
            ),
          ),
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(24, 12, 24, 0),
            child: Column(
              children: [
                Wrap(
                  direction: Axis.horizontal,
                  runAlignment: WrapAlignment.end,
                  children: controller.variationValues.entries
                      .map(
                        (e) => RSizedBox(
                          width: ScreenUtil().screenWidth / 2,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Checkbox(
                                value: e.value!.value,
                                onChanged: (value) {
                                  e.value!.value = value!;
                                  controller.update();
                                },
                              ),
                              Text(
                                e.key,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.spMax,
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.k03,
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
                RSizedBox.vertical(30),
                TextButton(
                  onPressed: () {
                    // controller.handleAddingNewProduct();
                    // Get.back();
                    print(controller.productList.length);
                  },
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Save'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
