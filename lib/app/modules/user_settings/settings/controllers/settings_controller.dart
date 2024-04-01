import 'package:get/get.dart';

import '../../../../data/business/business_settings/business_currency_model.dart'
    as cur;
import '../../../../data/business/business_settings/business_settings_repo.dart';

class SettingsController extends GetxController {
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, Map<String, dynamic>> drawerSettings = {};

  Future<void> handleSavingSettings({
    Function(String error)? onError,
  }) async {
    /*Set Business Currency*/
    drawerSettings['application']?['currency_id'] = selectedCurrency.value;
    /*Set Business Currency*/

    try {
      String? _savedSettings = await businessSettings.updateBusinessSettings(
        settingsType: ABSettingsType.PRODUCT,
        settings: drawerSettings,
      );
      if (_savedSettings != null) {
        await onError?.call(_savedSettings);
      }
    } catch (error) {
      await onError?.call(
        'An unexpected error occurred while saving settings.',
      );
    }
  }

  List<cur.Currencies> currencies = <cur.Currencies>[];

  Rx<String?> selectedCurrency = Rx<String?>(null);

  @override
  void onInit() async {
    businessSettings.cloudSettings?.product?.toJson().forEach((key, value) {
      Map<String, Map<String, dynamic>> _temp = {};
      _temp[key] = {};
      (value as Map<String, dynamic>?)?.forEach(
        (innerKey, innerValue) => _temp[key]![innerKey] = innerValue,
      );
      drawerSettings.addAll(_temp);
    });

    await businessSettings.fetchCurrency().then((cList) {
      currencies = cList ?? [];
      final _bCurrency = drawerSettings['application']?['currency_id'];
      if (_bCurrency != null && _bCurrency is String?) {
        selectedCurrency(_bCurrency);
      }
      update();
    });

    super.onInit();
  }
}
