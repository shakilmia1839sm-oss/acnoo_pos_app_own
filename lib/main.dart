import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/data/business/business_settings/business_settings_repo.dart';
import 'app/routes/app_pages.dart';
import 'app/widgets/theme/theme_data.dart';
import 'services/storage_service/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await ScreenUtil.ensureScreenSize();
  await Get.putAsync(() => AcnooLocalStorageService().init());
  await Get.putAsync(() => BusinessSettingsRepository().init());

  runApp(const AcnooApp());
}

class AcnooApp extends StatelessWidget {
  const AcnooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) => ThemeProvider(
        initTheme: AcnooTheme.lightTheme,
        builder: (p0, theme) => GetMaterialApp(
          title: "Acnoo POS",
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
          themeMode: ThemeMode.light,
          theme: AcnooTheme.lightTheme,
          darkTheme: AcnooTheme.darkTheme,
        ),
      ),
      designSize: Size(414, 896),
    );
  }
}
