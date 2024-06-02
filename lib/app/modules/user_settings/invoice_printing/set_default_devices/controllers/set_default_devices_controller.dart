import 'package:get/get.dart';

class SetDefaultDevicesController extends GetxController {
  Rx<Map<String, dynamic>> demoBluetoothDevices = Rx({
    "86:67:7A:3B:9F:11": {
      "name": "PT-280",
      "isDefault": true,
    },
    "80:91:7A:3B:9F:11": {
      "name": "DESKTOP-UVL6UG1",
      "isDefault": false,
    },
    "E2:67:7A:3B:9F:11": {
      "name": "VS52",
      "isDefault": false,
    },
    "FF:F0:F0:3B:9F:11": {
      "name": "BT",
      "isDefault": false,
    },
  });
  Rx<Map<String, dynamic>> demoWifiDevices = Rx({});

  Rx<bool?> isScanning = Rx<bool?>(null);
  RxDouble scanningTimeout = RxDouble(30);
  Future<void> handleScanButton() async {
    isScanning(true);
    await Future.delayed(
      const Duration(seconds: 5),
      () => isScanning(false),
    );
  }
}

enum SearchStatus { Searching, NotFound }
