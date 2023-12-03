import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../../app/widgets/helper_widgets/no_internet_dialog.dart';

class AcnooConnectivityService extends GetxService {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription _streamSubscription;

  void _updateConnectionStatus(ConnectivityResult result) async {
    if (result == ConnectivityResult.none) {
      _closeOverlay();
      Get.dialog(
        AcnooNoInternetDialog(
          onRetry: () {
            _closeOverlay();

            Future.delayed(
              Duration(milliseconds: 650),
              () async => _updateConnectionStatus(
                await _connectivity.checkConnectivity(),
              ),
            );
          },
        ),
        barrierDismissible: false,
      );
    } else {
      _closeOverlay();
    }
  }

  void _closeOverlay() {
    if (Get.isOverlaysOpen) {
      Get.close(1);
    }
  }

  @override
  void onInit() async {
    super.onInit();
    _updateConnectionStatus(await _connectivity.checkConnectivity());
    _streamSubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  @override
  void onClose() {
    _streamSubscription.cancel();
  }
}
