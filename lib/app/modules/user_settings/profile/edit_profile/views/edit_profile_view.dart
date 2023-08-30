import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      // resizeToAvoidBottomInset: false,
      appBar: AppBar(title: const Text('Edit Profile'), centerTitle: true),
      //Next / Use Acnoo POS Button
      bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: TextButton(
              onPressed: () {},
              style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                  textStyle: MaterialStateProperty.all(
                      TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
              child: Text('Update'))),

      body: KeyboardDismissOnTap(
        child: Obx(
          () => AcnooScaffoldContainer(
            child: Form(
              child: ListView(
                padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
                physics: const BouncingScrollPhysics(),
                children: [
                  Text('Profile Picture (Optional)',
                      style: AcnooTextStyle.kHeadingText.copyWith(
                          fontSize: 16.sp, color: AcnooAppColors.k02)),
                  RSizedBox(height: 16),

                  //Profile Image
                  Center(
                    child: Container(
                      height: 100.h,
                      width: 100.w,
                      alignment: Alignment.bottomRight,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AcnooAppColors.kPrimary, width: 2),
                        image: controller.imagePickerController.selectedImage
                                    .value !=
                                null
                            ? DecorationImage(
                                fit: BoxFit.cover,
                                image: FileImage(controller
                                    .imagePickerController
                                    .selectedImage
                                    .value!))
                            : DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(
                                  'assets/images/acnoo_assets/profile_image.jpg',
                                ),
                              ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: -7,
                            right: -7,
                            child: IconButton(
                                onPressed: () => controller.selectImage(),
                                color: AcnooAppColors.kWhite,
                                icon: Container(
                                    alignment: Alignment.center,
                                    decoration: ShapeDecoration(
                                        shadows: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            offset: const Offset(0.3, 0.5),
                                          )
                                        ],
                                        shape: CircleBorder(
                                            side: BorderSide(
                                                color: AcnooAppColors.kWhite,
                                                width: 2)),
                                        color: AcnooAppColors.kPrimary),
                                    child: Icon(UniconsLine.camera))),
                          )
                        ],
                      ),
                    ),
                  ),
                  RSizedBox(height: 28),

                  //Business category
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                        labelText: 'Business Category',
                        hintText: 'Select Category'),
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                    iconStyleData:
                        IconStyleData(icon: Icon(UniconsLine.angle_down)),
                    dropdownStyleData: DropdownStyleData(
                      width: 366.w,
                      maxHeight: 300.h,
                    ),
                    items: List.generate(
                        controller
                            .userProfileController.businessCategories.length,
                        (index) => DropdownMenuItem(
                              child: Text(
                                  controller.userProfileController
                                      .businessCategories[index],
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(color: AcnooAppColors.k02)),
                              value: controller.userProfileController
                                  .businessCategories[index],
                            )),
                    onChanged: (value) {},
                  ),
                  RSizedBox(height: 16),

                  //Business Name
                  TextFormField(
                    // controller: controller.businessNameController,
                    decoration: InputDecoration(
                        labelText: 'Company & Business Name',
                        hintText: 'Enter company & business name'),
                  ),
                  RSizedBox(height: 16),

                  //Business Phone number
                  TextFormField(
                    decoration: InputDecoration(
                        labelText: 'Phone Number',
                        hintText: 'Enter phone number'),
                  ),
                  RSizedBox(height: 16),
                  //Company Address
                  TextFormField(
                    decoration: InputDecoration(
                        labelText: 'Company Address',
                        hintText: 'Enter company address'),
                  ),
                  RSizedBox(height: 16),
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                        labelText: 'Language', hintText: 'Select language'),
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                    iconStyleData:
                        IconStyleData(icon: Icon(UniconsLine.angle_down)),
                    dropdownStyleData: DropdownStyleData(
                      width: 366.w,
                      maxHeight: 300.h,
                    ),
                    items: List.generate(
                        controller.userProfileController.languages.length,
                        (index) => DropdownMenuItem(
                              child: Text(
                                  controller
                                      .userProfileController.languages[index],
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(color: AcnooAppColors.k02)),
                              value: controller
                                  .userProfileController.languages[index],
                            )),
                    onChanged: (value) {},
                  ),
                  RSizedBox(height: 16),
                  TextFormField(
                    decoration: InputDecoration(
                        labelText: 'Opening Balance (Optional)',
                        hintText: 'Enter Balance'),
                  ),
                  RSizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
