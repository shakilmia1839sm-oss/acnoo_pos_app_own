import 'dart:convert';

import 'package:get/get.dart';

import '../../../../data/business/business_settings/business_currency_model.dart'
    as cur;
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../services/storage_service/local_storage_service.dart';

class SettingsController extends GetxController {
  //----------------------Dependencies----------------------//
  final _box = Get.find<AcnooLocalStorageService>();
  final businessSettings = Get.find<BusinessSettingsRepository>();
  final _storageKeys = AcnooLocalStorageKeys();
  //----------------------Dependencies----------------------//

  //----------------------Business Settings----------------------//
  Map<String, Map<String, dynamic>> drawerSettings = {};

  Future<void> handleSavingSettings({
    Function(String error)? onError,
  }) async {
    /*Set Business Currency*/
    drawerSettings['application']?['currency_id'] =
        selectedCurrency.value?.id?.toString();
    businessSettings.setBusinessCurrency = selectedCurrency.value?.symbol ?? '';
    _box.writeData<String?>(
      _storageKeys.businessCurrency,
      jsonEncode(selectedCurrency.value?.toJson()),
    );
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
      print(error.toString());
      await onError?.call(
        'An unexpected error occurred while saving settings.',
      );
    }
  }
  //----------------------Business Settings----------------------//

  //----------------------Business Currency----------------------//
  List<cur.Currencies> currencies = <cur.Currencies>[];
  Rx<cur.Currencies?> selectedCurrency = Rx<cur.Currencies?>(null);
  //----------------------Business Currency----------------------//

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
    final _noCurrency = cur.Currencies(
      id: 0,
      name: 'No Currency',
      isoCode: 'No currency',
      symbol: '',
      defaults: 0,
      status: 0,
    );
    await businessSettings.fetchCurrency().then((cList) {
      currencies = (cList ?? [])..insert(0, _noCurrency);
      final _bCurrency = drawerSettings['application']?['currency_id'];
      if (_bCurrency != null && _bCurrency is String?) {
        final _rCur = currencies.firstWhereOrNull(
          (nCur) => nCur.id.toString() == _bCurrency,
        );
        selectedCurrency(_rCur);
      }
      update();
    });

    super.onInit();
  }
}
