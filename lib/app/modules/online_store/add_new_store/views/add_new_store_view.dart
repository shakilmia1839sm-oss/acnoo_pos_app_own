import 'package:dotted_border/dotted_border.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../controllers/add_new_store_controller.dart';

class AddNewStoreView extends GetView<AddNewStoreController> {
  const AddNewStoreView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Store')),

      //Action Button
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () => controller.handleSave(),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('Save'),
        ),
      ),
      body: GetBuilder<AddNewStoreController>(
        init: AddNewStoreController(),
        builder: (controller) => AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Business/Company Name',
                    hintText: 'Enter business/company name',
                  ),
                ).marginOnly(bottom: 16),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    hintText: 'Enter phone number',
                  ),
                ).marginOnly(bottom: 16),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter email',
                  ),
                ).marginOnly(bottom: 16),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Address',
                    hintText: 'Enter address',
                  ),
                ).marginOnly(bottom: 20),

                //Business logos
                Text(
                  'Business Logo',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 16.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(bottom: 8),
                InkWell(
                  onTap: () => Get.dialog(
                    AcnooImagePickerPopup(
                      galleryImage: () => controller.handleImagePicker(
                        isCamera: false,
                        fileImage: controller.businessLogo,
                      ),
                      cameraImage: () => controller.handleImagePicker(
                        isCamera: true,
                        fileImage: controller.businessLogo,
                      ),
                    ),
                  ),
                  child: DottedBorder(
                    color: AcnooAppColors.k03.withOpacity(0.5),
                    radius: Radius.circular(4),
                    dashPattern: [5, 5, 5],
                    borderType: BorderType.RRect,
                    strokeWidth: 2,
                    child: Container(
                      height: 116.h,
                      width: 132.w,
                      child: controller.businessLogo.value == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(IconlyLight.upload).marginOnly(bottom: 4),
                                Text(
                                  'Upload images',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                ),
                              ],
                            )
                          : Image.file(
                              controller.businessLogo.value!,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ).marginOnly(bottom: 20),
                ),

                //Banner
                Text(
                  'Banner',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 16.spMax,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(bottom: 8),
                InkWell(
                  onTap: () => Get.dialog(
                    AcnooImagePickerPopup(
                      galleryImage: () => controller.handleImagePicker(
                        isCamera: false,
                        fileImage: controller.banner,
                      ),
                      cameraImage: () => controller.handleImagePicker(
                        isCamera: true,
                        fileImage: controller.banner,
                      ),
                    ),
                  ),
                  child: DottedBorder(
                    color: AcnooAppColors.k03.withOpacity(0.5),
                    radius: Radius.circular(4),
                    dashPattern: [5, 5, 5],
                    borderType: BorderType.RRect,
                    strokeWidth: 2,
                    child: Container(
                      height: 120.h,
                      width: ScreenUtil().screenWidth,
                      child: controller.banner.value == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(IconlyLight.upload).marginOnly(bottom: 4),
                                Text(
                                  'Upload images',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                ),
                              ],
                            )
                          : Image.file(
                              controller.banner.value!,
                              fit: BoxFit.fitHeight,
                            ),
                    ),
                  ).marginOnly(bottom: 24),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
