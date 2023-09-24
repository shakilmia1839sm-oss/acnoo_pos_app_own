import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileController>(
      init: EditProfileController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Edit Profile')),
        //Next / Use Acnoo POS Button
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: TextButton(
            onPressed: () => controller.handleSubmit(
              loadingWidget: Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: AcnooAppColors.kPrimary,
                  size: 50,
                ),
              ),
            ),
            style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                textStyle: MaterialStateProperty.all(
                    TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
            child: Text('Update'),
          ),
        ),

        body: KeyboardDismissOnTap(
          child: AcnooScaffoldContainer(
            child: Form(
              key: controller.formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: ListView(
                padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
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
                      width: 100.w,
                      alignment: Alignment.bottomRight,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AcnooAppColors.kPrimary, width: 2),
                        image: controller.profileImage.value != null
                            ? DecorationImage(
                                fit: BoxFit.cover,
                                image:
                                    FileImage(controller.profileImage.value!),
                              )
                            : controller.userInfoRepo.userInfo!.image!
                                    .split('storage/')
                                    .join('')
                                    .isNotEmpty
                                ? DecorationImage(
                                    fit: BoxFit.cover,
                                    image: NetworkImage(
                                      controller.apiConf.imageBaseUrl +
                                          controller
                                              .userInfoRepo.userInfo!.image!,
                                    ),
                                  )
                                : DecorationImage(
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                      'assets/images/acnoo_assets/blank_avatar.png',
                                    ),
                                  ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: -7,
                            right: -7,
                            child: IconButton(
                                onPressed: () => showDialog(
                                      context: context,
                                      builder: (context) =>
                                          AcnooImagePickerPopup(
                                        cameraImage: () =>
                                            controller.pickProfileImage(true),
                                        galleryImage: () =>
                                            controller.pickProfileImage(false),
                                      ),
                                    ),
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

                  //Full Name
                  TextFormField(
                    controller: controller.fullNameController,
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter Your Full Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your full name';
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 16),

                  //Business category
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Business Category',
                      hintText: 'Select Category',
                    ),
                    // style: AcnooTextStyle.kSubtitleText
                    //     .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                    iconStyleData:
                        IconStyleData(icon: Icon(UniconsLine.angle_down)),
                    dropdownStyleData: DropdownStyleData(
                      width: 366.w,
                      maxHeight: 300.h,
                    ),
                    items: List.generate(
                      controller.userInfoRepo.businessCategory.length,
                      (index) => DropdownMenuItem(
                        child: Text(
                          controller.userInfoRepo.businessCategory[index].name,
                        ),
                        value:
                            controller.userInfoRepo.businessCategory[index].id,
                      ),
                    ),
                    value: controller.selectedBusinessCategory ?? null,
                    onChanged: (value) {
                      controller.selectedBusinessCategory = value;
                      controller.update();
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select business category';
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 16),

                  //Business Name
                  TextFormField(
                    controller: controller.businessNameController,
                    decoration: InputDecoration(
                      labelText: 'Company & Business Name',
                      hintText: 'Enter company & business name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter you business name";
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 16),

                  //Business Phone number
                  TextFormField(
                    controller: controller.businessPhoneNumberController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'Enter phone number',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter phone number";
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 16),

                  //Company Address
                  TextFormField(
                    controller: controller.businessAddressController,
                    keyboardType: TextInputType.streetAddress,
                    decoration: InputDecoration(
                      labelText: 'Company Address',
                      hintText: 'Enter company address',
                    ),
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return "Please enter company address";
                    //   }
                    //   return null;
                    // },
                  ),
                  RSizedBox(height: 16),

                  //Select Language
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Language',
                      hintText: 'Select language',
                    ),
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
                    iconStyleData:
                        IconStyleData(icon: Icon(UniconsLine.angle_down)),
                    dropdownStyleData: DropdownStyleData(
                      width: 366.w,
                      maxHeight: (300 - 56).h,
                    ),
                    items: List.generate(
                      controller.languages.length,
                      (index) => DropdownMenuItem(
                        child: Text(controller.languages[index]),
                        value: controller.languages[index].toLowerCase(),
                      ),
                    ),
                    value: controller.selectedLanguage.toLowerCase(),
                    onChanged: (value) {
                      controller.selectedLanguage = value!;
                      controller.update();
                    },
                    validator: (value) {
                      if (value == null) {
                        return "Please select a language";
                      }
                      return null;
                    },
                  ),
                  RSizedBox(height: 16),

                  //Opening Balance
                  TextFormField(
                    controller: controller.businessOpeningBalanceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Opening Balance',
                      hintText: 'Enter Balance',
                    ),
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
