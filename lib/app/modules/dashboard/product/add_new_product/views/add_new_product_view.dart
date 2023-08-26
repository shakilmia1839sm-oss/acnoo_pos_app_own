import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../controllers/add_new_product_controller.dart';
import '../widget/show_remove_alert.dart';

class AddNewProductView extends GetView<AddNewProductController> {
  const AddNewProductView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Add New Product'),
          actions: [
            Row(
              children: [
                Visibility(
                  visible: controller.productImages.isEmpty,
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
                      height: 24.h,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(IconlyLight.setting),
                )
              ],
            ),
          ],
        ),
        body: AcnooScaffoldContainer(
          topBar: Visibility(
            visible: controller.productImages.isNotEmpty,
            child: SingleChildScrollView(
              padding: REdgeInsets.all(24),
              reverse: true,
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...List.generate(
                    controller.productImages.length,
                    (index) => Padding(
                      padding: REdgeInsets.only(right: 12),
                      child: Container(
                        height: 64.h,
                        width: 64.h,
                        alignment: Alignment.topRight,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image:
                                  FileImage(controller.productImages[index]!)),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                              color: AcnooAppColors.kPrimary.withOpacity(0.10)),
                        ),
                        child: InkWell(
                          onTap: () =>
                              Get.dialog(ShowRemoveAlert(), arguments: index),
                          child: Icon(
                            MdiIcons.closeCircleOutline,
                            color: AcnooAppColors.k06,
                            size: 20.spMax,
                          ),
                        ),
                      ),
                    ),
                  ).reversed,

                  //Add Image Button
                  InkWell(
                    onTap: () => Get.dialog(
                      AcnooImagePickerPopup(
                        galleryImage: () async =>
                            await controller.addProductImage(false),
                        cameraImage: () async =>
                            await controller.addProductImage(true),
                      ),
                    ),
                    child: Container(
                      height: 64.h,
                      width: 64.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: AcnooAppColors.kPrimary),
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
          child: Column(),
        ),
      ),
    );
  }
}
