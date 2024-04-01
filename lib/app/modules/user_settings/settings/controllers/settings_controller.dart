import 'package:get/get.dart';

import '../../../../data/business/business_settings/business_currency_model.dart' as cur;
import '../../../../data/business/business_settings/business_settings_repo.dart';

class SettingsController extends GetxController {
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, Map<String, bool>> drawerSettings = {};

  Future<void> handleSavingSettings({
    Function(String error)? onError,
  }) async {
    print(drawerSettings['application']);

    // try {
    //   String? _savedSettings = await businessSettings.updateBusinessSettings(
    //     settingsType: ABSettingsType.PRODUCT,
    //     settings: drawerSettings,
    //   );
    //   if (_savedSettings != null) {
    //     await onError?.call(_savedSettings);
    //   }
    // } catch (error) {
    //   await onError?.call(
    //     'An unexpected error occurred while saving settings.',
    //   );
    // }
  }

  List<cur.Currencies> currencies = <cur.Currencies>[];

  Rx<String?>selectedCurrency = Rx<String?> (null);

  @override
  void onInit() async {
    businessSettings.cloudSettings?.product?.toJson().forEach((key, value) {
      Map<String, Map<String, bool>> _temp = {};
      _temp[key] = {};
      value.forEach((innerKey, innerValue) {
        if (innerValue is bool) {
          _temp[key]![innerKey] = innerValue;
        }
      });
      drawerSettings.addAll(_temp);
    });
    await businessSettings.fetchCurrency().then((value) => currencies = value ?? []).then((_) => update());
    super.onInit();
  }
}
