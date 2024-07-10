import 'package:flutter/widgets.dart';

import 'package:get/get.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class InvoicePrefixController extends GetxController {
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, dynamic> prefixSettings = {};

  final formKey = GlobalKey<FormState>();

  Future<String?> handleSavingSettings() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async {
        try {
          String? _savedSettings =
              await businessSettings.updateSingleBusinessSettings(
            settingsType: ABSettingsType.PREFIX,
            settings: prefixSettings,
          );

          if (_savedSettings != null) return _savedSettings;

          return null;
        } catch (error) {
          return LangKeys.anUnexpectedErrorOccurredWhileSavingSettings
              .tr; //'An unexpected error occurred while saving settings.';
        }
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _result;
  }

  @override
  void onInit() {
    businessSettings.cloudSettings?.prefix?.toJson().forEach((key, value) {
      Map<String, dynamic> _temp = {};
      if (value != null) {
        _temp[key] = value;
      }
      prefixSettings.addAll(_temp);
    });

    super.onInit();
  }
}
