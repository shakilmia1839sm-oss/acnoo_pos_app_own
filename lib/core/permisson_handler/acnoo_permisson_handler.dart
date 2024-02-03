import 'package:flutter/widgets.dart' show BuildContext;
import 'package:permission_handler/permission_handler.dart';

import '../../app/widgets/common_widgets.dart';

Future<bool> _requestPermission(Permission permission) async {
  var _status = await permission.status;

  if (_status != PermissionStatus.granted) {
    _status = await permission.request();
  }
  return _status == PermissionStatus.granted;
}

Future<bool> getStoragePermission(
  BuildContext context, {
  String denyMsg = 'Storage permission denied, couldn\'t process request',
}) async {
  bool _hasPermission = await _requestPermission(Permission.storage);
  if (!_hasPermission) {
    showScaffoldToast(context: context, message: denyMsg);
  }
  return _hasPermission;
}

Future<bool> getCameraPermission(
  BuildContext context, {
  String denyMsg = 'Camera permission denied, couldn\'t process request',
}) async {
  bool _hasPermission = await _requestPermission(Permission.camera);
  if (!_hasPermission) {
    showScaffoldToast(context: context, message: denyMsg);
  }
  return _hasPermission;
}

Future<bool> getGalleryPermission(
  BuildContext context, {
  String denyMsg = 'Gallery permission denied, couldn\'t process request',
}) async {
  bool _hasPermission = await _requestPermission(Permission.mediaLibrary);
  if (!_hasPermission) {
    showScaffoldToast(context: context, message: denyMsg);
  }
  return _hasPermission;
}
