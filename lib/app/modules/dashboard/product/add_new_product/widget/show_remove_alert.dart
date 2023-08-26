import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';

class ShowRemoveAlert extends GetView<AddNewProductController> {
  const ShowRemoveAlert({super.key});

  @override
  Widget build(BuildContext context) {
    final index = Get.arguments;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Are you sure you want to delete this photo?',
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kHeadingText.copyWith(fontSize: 20.sp)),
            RSizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                      onPressed: () => Get.close(1),
                      style: AcnooButtonStyle.kTertiaryButton,
                      child: Text('Cancel')),
                ),
                RSizedBox(width: 10),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      controller.productImages.removeAt(index);
                      controller.update();
                      Get.close(1);
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Yes'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
