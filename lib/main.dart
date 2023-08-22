import 'package:electronics_pos/app/widgets/theme/theme_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/routes/app_pages.dart';

void main() async {
  await GetStorage.init();
  await ScreenUtil.ensureScreenSize();
  runApp(const AcnooApp());

  //TODO: Remove this line after completing the authentication part
  GetStorage().erase();
}

class AcnooApp extends StatelessWidget {
  const AcnooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) => GetMaterialApp(
        title: "Electronic POS",
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        theme: AcnooTheme.lightTheme,
      ),
      designSize: Size(414, 896),
    );
  }
}
