import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

Future<Directory?> getDownloadDirectory() async {
  if (Platform.isIOS) return getApplicationDocumentsDirectory();
  final deviceInfo = await DeviceInfoPlugin().androidInfo;

  bool isAndroidX = int.parse(deviceInfo.version.release.substring(0, 1)) > 10;
  if (!isAndroidX && !await Permission.storage.isGranted) {
    await Permission.storage.request();
  }
  if (!isAndroidX &&
      (await Permission.storage.isDenied ||
          await Permission.storage.isPermanentlyDenied)) {
    Get.rawSnackbar(
      title: 'Error',
      message: 'Storage permission is not given',
    );
    return null;
  }
  String _localPath = '/storage/emulated/0/Download';
  final savedDir = Directory(_localPath);
  bool hasExisted = await savedDir.exists();
  if (!hasExisted) savedDir.create();

  return savedDir;
}
