import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

import 'app/data/business/business_settings/business_settings_repo.dart';
import 'app/routes/app_pages.dart';
import 'app/widgets/theme/theme_data.dart';
import 'services/language/supported_languages.dart';
import 'services/storage_service/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await ScreenUtil.ensureScreenSize();
  final _localStorage = await Get.putAsync(
    () => AcnooLocalStorageService().init(),
  );
  await Get.putAsync(() => BusinessSettingsRepository().init());

  final _languageService = Get.put<AcnooLanguageService>(
    AcnooLanguageService(_localStorage),
    permanent: true,
  );
  await Hive.initFlutter();
  await Hive.openBox(AcnooAppApi().localBaseUrl);
  runApp(AcnooApp(languageService: _languageService));
}

class AcnooApp extends StatelessWidget {
  const AcnooApp({
    super.key,
    required this.languageService,
  });

  final AcnooLanguageService languageService;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) => GetMaterialApp(
        title: "Acnoo POS",
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        themeMode: ThemeMode.light,
        theme: AcnooTheme.lightTheme,
        darkTheme: AcnooTheme.darkTheme,
        translations: SupportedLanguages(),
        locale: languageService.savedLanguage?.locale,
        fallbackLocale: const Locale('en', 'US'),
      ),
      designSize: Size(414, 896),
    );
  }
}
