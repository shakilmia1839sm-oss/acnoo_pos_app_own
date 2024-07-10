import 'package:flutter/material.dart';

import 'package:country_flags/country_flags.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../services/language/supported_languages.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/languages_controller.dart';

class LanguagesView extends GetView<LanguagesController> {
  const LanguagesView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return Scaffold(
      appBar: AppBar(title: Text(LangKeys.language.tr)),
      body: AcnooScaffoldContainer(
        child: ListView.builder(
          padding: REdgeInsets.symmetric(horizontal: _screenXPadding),
          itemCount: controller.languageService.supportedLanguages.length,
          itemBuilder: (context, index) {
            final _language =
                controller.languageService.supportedLanguages[index];

            return Padding(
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
                  onTap: () => controller.handleChangingLanguage(_language),
                  leading: CountryFlag.fromCountryCode(
                    _language.locale.countryCode!,
                    height: 45.h,
                    width: 45.h,
                    borderRadius: 2,
                  ),
                  title: Text(
                    _language.name,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                    ),
                  ),
                  trailing: ObxValue(
                    (selected) => Radio<AcnooLanguageModel>(
                      value: _language,
                      groupValue: selected.value,
                      onChanged: controller.handleChangingLanguage,
                    ),
                    controller.selectedLanguage,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
