import 'package:electronics_pos/app/modules/quick_access/product/add_new_product/controllers/add_new_product_controller.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class CustomVariationFields extends StatelessWidget {
  const CustomVariationFields({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => Row(
        children: [
          //Color Dropdown
          Expanded(
            flex: 5,
            child: DropdownButtonFormField2(
              buttonStyleData: ButtonStyleData(width: 100.w),
              decoration: InputDecoration(
                labelText: "Color",
              ),
              dropdownStyleData: DropdownStyleData(maxHeight: 300.h),
              selectedItemBuilder: (context) => List.generate(
                controller.productColorRepo.productColor.length,
                (index) => DropdownMenuItem(
                  child: RSizedBox(
                    width: 60,
                    child: Text(
                      controller.productColorRepo.productColor[index].name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  value: controller.productColorRepo.productColor[index].id,
                ),
              )..insert(
                  0,
                  DropdownMenuItem(child: Text('None'), value: null),
                ),
              items: [
                DropdownMenuItem(
                  value: null,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '#',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                      ),
                      InkWell(
                        onTap: () async =>
                            await Get.offNamed('/product-color-list')!.then(
                          (value) => controller.update(),
                        ),
                        child: Text(
                          '+ Add',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kPrimary,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                ...List.generate(
                  controller.productColorRepo.productColor.length,
                  (index) => DropdownMenuItem(
                    child: Text(
                        controller.productColorRepo.productColor[index].name),
                    value: controller.productColorRepo.productColor[index].name,
                  ),
                )
              ],
              onChanged: (value) {
                print(value);
              },
            ),
          ),
          RSizedBox(width: 6),

          //Size Dropdown
          Expanded(
            flex: 5,
            child: DropdownButtonFormField2(
              buttonStyleData: ButtonStyleData(width: 100.w),
              decoration: InputDecoration(
                labelText: "Size",
              ),
              dropdownStyleData: DropdownStyleData(maxHeight: 300.h),
              selectedItemBuilder: (context) => List.generate(
                controller.productSizeRepo.productSizes.length,
                (index) => DropdownMenuItem(
                  child:
                      Text(controller.productSizeRepo.productSizes[index].name),
                  value: controller.productSizeRepo.productSizes[index].id,
                ),
              )..insert(
                  0,
                  DropdownMenuItem(
                    child: Text("None"),
                    value: null,
                  ),
                ),
              items: [
                DropdownMenuItem(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '#',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 14.spMax),
                      ),
                      InkWell(
                        onTap: () async =>
                            await Get.offNamed('/product-size-list')!.then(
                          (value) => controller.update(),
                        ),
                        child: Text(
                          '+ Add',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.spMax,
                            color: AcnooAppColors.kPrimary,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                ...List.generate(
                  controller.productSizeRepo.productSizes.length,
                  (index) => DropdownMenuItem(
                    child: Text(
                        controller.productSizeRepo.productSizes[index].name),
                    value: controller.productSizeRepo.productSizes[index].id,
                  ),
                )
              ],
              onChanged: (value) {},
            ),
          ),
          RSizedBox(width: 6),

          //Quantity TextField
          Expanded(
            flex: 3,
            child: TextFormField(
              onChanged: (value) {
                controller.dataList[index].quantity = int.parse(value);
              },
              decoration: InputDecoration(
                labelText: "Qty",
              ),
            ),
          ),
          RSizedBox(width: 6),

          //Add / Delete Button
          InkWell(
            onTap: () {
              controller.dataList.removeAt(index);
              controller.update();
            },
            child: Icon(
              MdiIcons.trashCanOutline,
              color: AcnooAppColors.k06,
            ),
          ),
        ],
      ),
    );
  }
}
