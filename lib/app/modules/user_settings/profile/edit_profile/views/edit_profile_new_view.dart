import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileNewView extends StatelessWidget {
  const EditProfileNewView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<EditProfileController>(
      init: EditProfileController(),
      builder: (controller) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            appBar: AppBar(title: Text(LangKeys.editProfile.tr)),
            bottomNavigationBar: Visibility(
              visible: !controller.isLoading.value,
              child: Container(
                color: AcnooAppColors.kWhite,
                padding: REdgeInsets.fromLTRB(
                  _screenXPadding,
                  _screenYPadding,
                  _screenXPadding,
                  _screenYPadding,
                ),
                child: TextButton(
                  onPressed: () => controller.handleSubmit(
                    loadingWidget: AcnooLoadingWidget(),
                  ),
                  style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                    textStyle: MaterialStateProperty.all(
                      TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                    ),
                  ),
                  child: Text(LangKeys.update.tr),
                ),
              ),
            ),
            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: REdgeInsets.fromLTRB(
                        _screenXPadding,
                        _screenYPadding,
                        _screenXPadding,
                        _screenYPadding,
                      ),
                      child: Form(
                        key: controller.formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              LangKeys.profilePictureOptional.tr,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Profile Image
                            Align(
                              child: Container(
                                height: 100.w,
                                width: 100.w,
                                alignment: Alignment.bottomRight,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AcnooAppColors.kPrimary, width: 2),
                                  image: controller.profileImage.value != null
                                      ? DecorationImage(
                                          fit: BoxFit.cover,
                                          image: FileImage(
                                              controller.profileImage.value!),
                                        )
                                      : controller.userInfo?.business?.image !=
                                              null
                                          ? DecorationImage(
                                              fit: BoxFit.fitWidth,
                                              image: NetworkImage(
                                                controller
                                                        .apiConf.imageBaseUrl +
                                                    (controller.userInfo
                                                            ?.business?.image ??
                                                        ''),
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
                                            cameraImage: () => controller
                                                .pickProfileImage(true),
                                            galleryImage: () => controller
                                                .pickProfileImage(false),
                                          ),
                                        ),
                                        color: AcnooAppColors.kWhite,
                                        icon: Container(
                                          alignment: Alignment.center,
                                          decoration: ShapeDecoration(
                                              shadows: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.5),
                                                  offset:
                                                      const Offset(0.3, 0.5),
                                                )
                                              ],
                                              shape: CircleBorder(
                                                side: BorderSide(
                                                  color: AcnooAppColors.kWhite,
                                                  width: 2,
                                                ),
                                              ),
                                              color: AcnooAppColors.kPrimary),
                                          child: Icon(UniconsLine.camera),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Company or Business Name
                            TextFormField(
                              controller: controller.businessNameController,
                              keyboardType: TextInputType.name,
                              decoration: InputDecoration(
                                labelText: LangKeys.companyOrShopName.tr,
                                hintText: LangKeys.enterCompanyOrShopName.tr,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return LangKeys
                                      .pleaseEnterCompanyOrShopName.tr;
                                }
                                return null;
                              },
                            ),
                            const RSizedBox(height: 16),

                            // Shop Owner Name
                            TextFormField(
                              controller: controller.fullNameController,
                              keyboardType: TextInputType.name,
                              decoration: InputDecoration(
                                labelText: LangKeys.shopOwnerName.tr,
                                hintText: LangKeys.enterShopOwnerName.tr,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Shop Address
                            TextFormField(
                              controller: controller.businessAddressController,
                              keyboardType: TextInputType.streetAddress,
                              decoration: InputDecoration(
                                labelText: LangKeys.shopAddress.tr,
                                hintText: LangKeys.enterShopAddress.tr,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Phone Number
                            TextFormField(
                              controller:
                                  controller.businessPhoneNumberController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                labelText: LangKeys.phoneNumber.tr,
                                hintText: LangKeys.enterPhoneNumber.tr,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Email
                            TextFormField(
                              controller: controller.businessEmailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                labelText: LangKeys.emailOptional.tr,
                                hintText: LangKeys.enterEmailAddress.tr,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Language
                            /*
                            DropdownButtonFormField2<String?>(
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              decoration: InputDecoration(
                                labelText: 'Language',
                              ),
                              hint: Text('Select Language'),
                              value: controller.selectedLanguage,
                              items: controller.localeRepo.languages
                                  .map<DropdownMenuItem<String?>>(
                                    (language) => DropdownMenuItem<String?>(
                                      child: Text(language.name ?? ''),
                                      value: language.alias,
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) => controller
                                  .selectedLanguage = value.toString(),
                            ),
                                                        const RSizedBox(height: 16),

                            */

                            // Country
                            DropdownButtonFormField2(
                              style: AcnooDropdownStyle.textStyle,
                              iconStyleData: AcnooDropdownStyle.iconStyle,
                              buttonStyleData: AcnooDropdownStyle.buttonStyle,
                              dropdownStyleData:
                                  AcnooDropdownStyle.dropdownStyle,
                              menuItemStyleData:
                                  AcnooDropdownStyle.menuItemStyle,
                              decoration: InputDecoration(
                                labelText: LangKeys.country.tr,
                              ),
                              hint: Text(LangKeys.selectedCountry.tr),
                              isExpanded: true,
                              value: controller.countryCode,
                              items: controller.localeRepo.countries
                                  .map(
                                    (country) => DropdownMenuItem(
                                      child: Text(
                                        country.name ?? '',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      value: country.alpha3Code,
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) =>
                                  controller.countryCode = value,
                            ),
                            const RSizedBox(height: 16),

                            //Opening Balance
                            TextFormField(
                              controller:
                                  controller.businessOpeningBalanceController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              decoration: InputDecoration(
                                labelText: LangKeys.openingBalanceOptional.tr,
                                hintText: LangKeys.enterOpeningBalance.tr,
                              ),
                              onTap: () => AcnooUtils.clearIfZero(
                                controller.businessOpeningBalanceController,
                              ),
                            ),
                            const RSizedBox(height: 16),

                            // Date Of Birth
                            TextFormField(
                              controller: controller.dateOfBirthController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: LangKeys.dateOfBirth.tr,
                                hintText: LangKeys.selectDate.tr,
                              ),
                              onTap: () => showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1900),
                                lastDate: DateTime.now(),
                              ).then((selectedDate) {
                                if (selectedDate != null) {
                                  controller.dateOfBirthController.text =
                                      DateFormat('dd/MM/yyyy')
                                          .format(selectedDate);
                                }
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
