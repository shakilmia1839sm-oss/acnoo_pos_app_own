import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/profile_setup_controller.dart';

class ProfileSetupView extends GetView<ProfileSetupController> {
  const ProfileSetupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        leadingWidth: 24.w,
        title: Text('Set Up your Profile'),
      ),

      // Continue Btn
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: TextButton(
          onPressed: () => controller.onComplete(),
          style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
            textStyle: MaterialStateProperty.all(
              TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
          ),
          child: Text('Continue'),
        ),
      ),

      body: Obx(
        () => AcnooScaffoldContainer(
          child: Form(
            child: ListView(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
              physics: const BouncingScrollPhysics(),
              children: [
                //Profile Image
                Text(
                  'Profile Picture (Optional)',
                  style: AcnooTextStyle.kHeadingText.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.k02,
                  ),
                ),
                RSizedBox(height: 16),

                Center(
                  child: Container(
                    height: 100.h,
                    padding: REdgeInsets.all(30),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AcnooAppColors.kPrimary, width: 1.5),
                      image: controller
                                  .imagePickerController.selectedImage.value !=
                              null
                          ? DecorationImage(
                              fit: BoxFit.cover,
                              image: FileImage(controller
                                  .imagePickerController.selectedImage.value!),
                            )
                          : null,
                    ),

                    //Icon Button
                    child: InkResponse(
                      onTap: () => controller.selectImage(),
                      child: Container(
                        height: 38.h,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AcnooAppColors.kWhite, width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                  color: AcnooAppColors.k03.withOpacity(0.5),
                                  blurRadius: 10,
                                  blurStyle: BlurStyle.outer,
                                  spreadRadius: 0.5)
                            ]),
                        //Acutal Icon
                        child: CircleAvatar(
                          backgroundColor: AcnooAppColors.kPrimary,
                          foregroundColor: AcnooAppColors.kWhite,
                          child: Icon(BootstrapIcons.camera, size: 16.sp),
                        ),
                      ),
                    ),
                  ),
                ),
                RSizedBox(height: 28),

                //Business category
                DropdownButtonFormField2(
                  decoration: InputDecoration(
                    labelText: 'Business Category',
                    hintText: 'Select Category',
                  ),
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
                  controller: controller.businessNameController,
                  decoration: InputDecoration(
                    labelText: 'Company & Business Name',
                    hintText: 'Enter company & business name',
                  ),
                ),
                RSizedBox(height: 16),

                //Business Phone number
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    hintText: 'Enter phone number',
                  ),
                ),
                RSizedBox(height: 16),

                //Company Address
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Company Address',
                    hintText: 'Enter company address',
                  ),
                ),
                RSizedBox(height: 16),

                //Select Language
                DropdownButtonFormField2(
                  decoration: InputDecoration(
                      labelText: 'Language', hintText: 'Select language'),
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                  iconStyleData:
                      IconStyleData(icon: Icon(UniconsLine.angle_down)),
                  dropdownStyleData: DropdownStyleData(
                    width: 366.w,
                    maxHeight: (300 - 56).h,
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

                //Opening Balance
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Opening Balance (Optional)',
                    hintText: 'Enter Balance',
                  ),
                ),
                RSizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
