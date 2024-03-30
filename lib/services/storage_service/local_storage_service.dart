import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AcnooLocalStorageKeys {
  final String onboardComplete = 'onboard-complete';
  final String bearerToken = 'bearer-token';
  final String profileUpdated = 'profile-updated';
  final String savedEmail = 'saved-email';
  final String savedPassword = 'saved-password';
  final String invoiceSettings = 'invoice-settings';
  final String quickGridOrder = 'quick-grid-order';
}

class AcnooLocalStorageService extends GetxService {
  late GetStorage _box;
  Future<AcnooLocalStorageService> init() async {
    _box = GetStorage();
    if (await _box.initStorage) return this;

    print('Initialization failed.');
    throw Exception('Initialization failed.');
  }

  T? readData<T>(String key) => _box.read<T>(key);

  Future<void> writeData(String key, dynamic value) async {
    await _box.write(key, value);
  }

  Future<void> writeDataIfNull(String key, dynamic value) async {
    await _box.writeIfNull(key, value);
  }

  Future<void> deleteData(String key) async => await _box.remove(key);
}
