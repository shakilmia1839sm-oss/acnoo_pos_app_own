import 'package:flutter/material.dart';

import 'package:get/get.dart';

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
  final List<Map<String, dynamic>> supportedLanguages = [
    {"name": "", "locale": const Locale("en" "US")},
    {"name": "", "locale": const Locale("bn" "BD")},
    /*
    {"name": "", "locale": const Locale("es" "ES")},
    {"name": "", "locale": const Locale("hi" "IN")},
    {"name": "", "locale": const Locale("ar" "SA")},
    {"name": "", "locale": const Locale("fr" "FR")},
    {"name": "", "locale": const Locale("tr" "TR")},
    {"name": "", "locale": const Locale("zh" "CN")},
    {"name": "", "locale": const Locale("ja" "JP")},
    {"name": "", "locale": const Locale("ro" "RO")},
    {"name": "", "locale": const Locale("de" "DE")},
    {"name": "", "locale": const Locale("it" "IT")},
    {"name": "", "locale": const Locale("vi" "VN")},
    {"name": "", "locale": const Locale("th" "TH")},
    {"name": "", "locale": const Locale("pt" "PT")},
    {"name": "", "locale": const Locale("he" "IL")},
    {"name": "", "locale": const Locale("pl" "PL")},
    {"name": "", "locale": const Locale("hu" "HU")},
    {"name": "", "locale": const Locale("fi" "FI")},
    {"name": "", "locale": const Locale("ko" "KR")},
    {"name": "", "locale": const Locale("ms" "MY")},
    {"name": "", "locale": const Locale("id" "ID")},
    {"name": "", "locale": const Locale("uk" "UA")},
    {"name": "", "locale": const Locale("bs" "BA")},
    {"name": "", "locale": const Locale("el" "GR")},
    {"name": "", "locale": const Locale("nl" "NL")},
    {"name": "", "locale": const Locale("ur" "PK")},
    {"name": "", "locale": const Locale("si" "LK")},
    {"name": "", "locale": const Locale("fa" "IR")},
    {"name": "", "locale": const Locale("sr" "RS")},
    {"name": "", "locale": const Locale("km" "KH")},
    {"name": "", "locale": const Locale("lo" "LA")},
    {"name": "", "locale": const Locale("ru" "RU")},
    {"name": "", "locale": const Locale("kn" "IN")},
    {"name": "", "locale": const Locale("mr" "IN")},
    {"name": "", "locale": const Locale("ta" "IN")},
    {"name": "", "locale": const Locale("af" "ZA")},
    {"name": "", "locale": const Locale("cs" "CZ")},
    {"name": "", "locale": const Locale("sv" "SE")},
    {"name": "", "locale": const Locale("sk" "SK")},
    {"name": "", "locale": const Locale("sw" "SK")},
    {"name": "", "locale": const Locale("my" "MM")},
    {"name": "", "locale": const Locale("sq" "AL")},
    {"name": "", "locale": const Locale("da" "DK")},
    {"name": "", "locale": const Locale("az" "AZ")},
    {"name": "", "locale": const Locale("kk" "KZ")},
    {"name": "", "locale": const Locale("hr" "HR")},
    {"name": "", "locale": const Locale("ne" "NP")},
    */
  ];
}
