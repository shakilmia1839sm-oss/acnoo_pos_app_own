import 'package:flutter/material.dart';

import 'package:country_flags/country_flags.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../../../controllers/settings_controller.dart';
import '../controllers/languages_controller.dart';

class LanguagesView extends GetView<LanguagesController> {
  const LanguagesView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Scaffold(
      appBar: AppBar(title: Text('Language')),
      body: AcnooScaffoldContainer(
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: _screenXPadding),
          itemCount: controller.supportedLanguage.length,
          itemBuilder: (context, index) => Padding(
            padding: REdgeInsets.only(
              top: index == 0 ? _screenYPadding : 0,
              bottom: 16,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: AcnooAppColors.kLine),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                onTap: () {
                  controller.selectedLanguage.value =
                      controller.supportedLanguage.entries.toList()[index];
                  // Get.find<SettingsController>().selectedLanguage.value =
                  //     controller.supportedLanguage.keys.toList()[index];
                  Get.find<SettingsController>().update();
                },
                leading: CountryFlag.fromCountryCode(
                  controller.supportedLanguage.values.toList()[index],
                  height: 45.h,
                  width: 45.h,
                  borderRadius: 2,
                ),
                title: Text(
                  controller.supportedLanguage.keys.toList()[index],
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 16.spMax,
                  ),
                ),
                trailing: Obx(
                  () => Radio<String>(
                    value: controller.supportedLanguage.keys.toList()[index],
                    groupValue: controller.selectedLanguage.value.key,
                    onChanged: (value) {
                      controller.selectedLanguage.value = controller
                          .supportedLanguage.entries
                          .firstWhere((entry) => entry.key == value);

                      // Get.find<SettingsController>().selectedLanguage.value =
                      //     value!;
                      Get.find<SettingsController>().update();
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
