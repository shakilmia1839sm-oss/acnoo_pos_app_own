import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../storage_service/local_storage_service.dart';

import 'lang_keys.dart';

part 'language_keys/en_US.dart';
part 'language_keys/bn_BD.dart';

class SupportedLanguages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': _en_US,
        'bn_BD': _bn_BD,
        /*
        'es_ES': esLangMap,
        'hi_IN': hiLangMap,
        'ar_SA': arLangMap,
        'fr_FR': frLangMap,
        'tr_TR': trLangMap,
        'zh_CN': zhLangMap,
        'ja_JP': jaLangMap,
        'ro_RO': roLangMap,
        'de_DE': deLangMap,
        'it_IT': itLangMap,
        'vi_VN': viLangMap,
        'th_TH': thLangMap,
        'pt_PT': ptLangMap,
        'he_IL': heLangMap,
        'pl_PL': plLangMap,
        'hu_HU': huLangMap,
        'fi_FI': fiLangMap,
        'ko_KR': koLangMap,
        'ms_MY': msLangMap,
        'id_ID': idLangMap,
        'uk_UA': ukLangMap,
        'bs_BA': bsLangMap,
        'el_GR': elLangMap,
        'nl_NL': nlLangMap,
        'ur_PK': urLangMap,
        'si_LK': siLangMap,
        'fa_IR': faLangMap,
        'sr_RS': srLangMap,
        'km_KH': kmLangMap,
        'lo_LA': loLangMap,
        'ru_RU': ruLangMap,
        'kn_IN': knLangMap,
        'mr_IN': mrLangMap,
        'ta_IN': taLangMap,
        'af_ZA': afLangMap,
        'cs_CZ': csLangMap,
        'sv_SE': svLangMap,
        'sk_SK': skLangMap,
        'sw_SK': swLangMap,
        'my_MM': myLangMap,
        'sq_AL': sqLangMap,
        'da_DK': daLangMap,
        'az_AZ': azLangMap,
        'kk_KZ': kkLangMap,
        'hr_HR': hrLangMap,
        'ne_NP': neLangMap,
        */
      };
}

class AcnooLanguageService extends GetxService {
  AcnooLanguageService(this.storageService);

  final AcnooLocalStorageService storageService;

  final List<AcnooLanguageModel> supportedLanguages = [
    AcnooLanguageModel("English", const Locale("en", "US")),
    AcnooLanguageModel("Bangla", const Locale("bn", "BD")),

    /*
    AcnooLanguageModel("Spanish", const Locale("es", "ES")),
    AcnooLanguageModel("Hindi", const Locale("hi", "IN")),
    AcnooLanguageModel("Arabic", const Locale("ar", "SA")),
    AcnooLanguageModel("French", const Locale("fr", "FR")),
    AcnooLanguageModel("Turkish", const Locale("tr", "TR")),
    AcnooLanguageModel("Chinese", const Locale("zh", "CN")),
    AcnooLanguageModel("Japanese", const Locale("ja", "JP")),
    AcnooLanguageModel("Romanian", const Locale("ro", "RO")),
    AcnooLanguageModel("German", const Locale("de", "DE")),
    AcnooLanguageModel("Italian", const Locale("it", "IT")),
    AcnooLanguageModel("Vietnamese", const Locale("vi", "VN")),
    AcnooLanguageModel("Thai", const Locale("th", "TH")),
    AcnooLanguageModel("Portuguese", const Locale("pt", "PT")),
    AcnooLanguageModel("Hebrew", const Locale("he", "IL")),
    AcnooLanguageModel("Polish", const Locale("pl", "PL")),
    AcnooLanguageModel("Hungarian", const Locale("hu", "HU")),
    AcnooLanguageModel("Finnish", const Locale("fi", "FI")),
    AcnooLanguageModel("Korean", const Locale("ko", "KR")),
    AcnooLanguageModel("Malay", const Locale("ms", "MY")),
    AcnooLanguageModel("Indonesian", const Locale("id", "ID")),
    AcnooLanguageModel("Ukrainian", const Locale("uk", "UA")),
    AcnooLanguageModel("Bosnian", const Locale("bs", "BA")),
    AcnooLanguageModel("Greek", const Locale("el", "GR")),
    AcnooLanguageModel("Dutch", const Locale("nl", "NL")),
    AcnooLanguageModel("Urdu", const Locale("ur", "PK")),
    AcnooLanguageModel("Sinhala", const Locale("si", "LK")),
    AcnooLanguageModel("Persian", const Locale("fa", "IR")),
    AcnooLanguageModel("Serbian", const Locale("sr", "RS")),
    AcnooLanguageModel("Khmer", const Locale("km", "KH")),
    AcnooLanguageModel("Lao", const Locale("lo", "LA")),
    AcnooLanguageModel("Russian", const Locale("ru", "RU")),
    AcnooLanguageModel("Kannada", const Locale("kn", "IN")),
    AcnooLanguageModel("Marathi", const Locale("mr", "IN")),
    AcnooLanguageModel("Tamil", const Locale("ta", "IN")),
    AcnooLanguageModel("Afrikaans", const Locale("af", "ZA")),
    AcnooLanguageModel("Czech", const Locale("cs", "CZ")),
    AcnooLanguageModel("Swedish", const Locale("sv", "SE")),
    AcnooLanguageModel("Slovak", const Locale("sk", "SK")),
    AcnooLanguageModel("Swahili", const Locale("sw", "SK")),
    AcnooLanguageModel("Burmese", const Locale("my", "MM")),
    AcnooLanguageModel("Albanian", const Locale("sq", "AL")),
    AcnooLanguageModel("Danish", const Locale("da", "DK")),
    AcnooLanguageModel("Azerbaijani", const Locale("az", "AZ")),
    AcnooLanguageModel("Kazakh", const Locale("kk", "KZ")),
    AcnooLanguageModel("Croatian", const Locale("hr", "HR")),
    AcnooLanguageModel("Nepali", const Locale("ne", "NP")),
    */
  ];

  AcnooLanguageModel? savedLanguage;
  Future<void> storeLanguage(AcnooLanguageModel language) async {
    await storageService.writeData<String>(
      AcnooLocalStorageKeys.appLanguage,
      language.toString(),
    );
    savedLanguage = language;
  }

  Future<void> _retrieveLanguage() async {
    final _savedLanguage = storageService.readData<String>(
      AcnooLocalStorageKeys.appLanguage,
    );

    if (_savedLanguage == null) return;
    savedLanguage = supportedLanguages.firstWhereOrNull(
      (element) => element.toString() == _savedLanguage,
    );
  }

  @override
  void onInit() async {
    await _retrieveLanguage();
    super.onInit();
  }
}

class AcnooLanguageModel {
  final String name;
  final Locale locale;

  AcnooLanguageModel(this.name, this.locale);

  @override
  String toString() {
    return '${name} ${locale.toString()}';
  }
}
