import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/product_details_controller.dart';

class AddProductStockDialog extends StatelessWidget {
  const AddProductStockDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailsController>(
      init: ProductDetailsController(),
      builder: (controller) => Dialog(
        insetPadding: REdgeInsets.all(24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //Header
              Container(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.5),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Add Stock',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 20.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    InkWell(
                      onTap: () => Get.close(1),
                      child: Container(
                        height: 32.h,
                        width: 32.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AcnooAppColors.kbg,
                        ),
                        child: Icon(Icons.close),
                      ),
                    )
                  ],
                ),
              ),

              //Body
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  children: [
                    //Date
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Enter Date',
                        hintText: 'Enter Date',
                        suffixIcon: Icon(IconlyLight.calendar),
                      ),
                      onTap: () => showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2023),
                        lastDate: DateTime(2024),
                      ),
                    ),
                    RSizedBox.vertical(20),

                    //Quantity
                    TextFormField(
                      controller: controller.quantityController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Quantity',
                        hintText: 'Enter quantity',
                      ),
                    ),
                    RSizedBox.vertical(20),

                    //Product Unit
                    DropdownButtonFormField2(
                      hint: Text('Select Unit'),
                      decoration: InputDecoration(
                        labelText: 'Product Units',
                      ),
                      style: AcnooTextStyle.kSubtitleText
                          .copyWith(color: AcnooAppColors.k02),
                      iconStyleData:
                          IconStyleData(icon: Icon(UniconsLine.angle_down)),
                      dropdownStyleData: DropdownStyleData(
                        width: 366.w,
                        maxHeight: 300.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6)),
                      ),
                      items: [],
                      onChanged: (value) {},
                    ),
                    RSizedBox.vertical(20),

                    //Purchase & Sales Price
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Purchase Price',
                              hintText: 'Enter Price',
                            ),
                          ),
                        ),
                        RSizedBox.horizontal(12),
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Sales Price',
                              hintText: 'Enter Price',
                            ),
                          ),
                        ),
                      ],
                    ),
                    RSizedBox.vertical(24),

                    TextButton(
                      onPressed: () {},
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Add Stock'),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
