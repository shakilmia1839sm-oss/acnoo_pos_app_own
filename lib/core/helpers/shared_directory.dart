import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

Future<Directory?> getDownloadDirectory() async {
  if (Platform.isIOS) return getApplicationDocumentsDirectory();

  final deviceInfo = await DeviceInfoPlugin().androidInfo;

  bool isAndroidX = deviceInfo.version.sdkInt < 33;

  // try{
  //   isAndroidX =  deviceInfo.version.sdkInt < 33;
  // }catch(e){
  //   isAndroidX = false;
  // }

  if (!isAndroidX && !await Permission.storage.isGranted) {
    await Permission.storage.request();
  }

  // if (!isAndroidX &&
  //     (await Permission.storage.isDenied ||
  //         await Permission.storage.isPermanentlyDenied)) {
  //   Get.snackbar('Permission Required', 'Please allow storage permission $isAndroidX');
  //   return null;
  // }

  String _localPath = '/storage/emulated/0/Download';
  final savedDir = Directory(_localPath);
  bool hasExisted = await savedDir.exists();
  if (!hasExisted) {
    savedDir.create();
  }

  return getApplicationDocumentsDirectory();
}
