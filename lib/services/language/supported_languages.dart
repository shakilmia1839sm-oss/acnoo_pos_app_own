import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:get/get.dart';

part 'language_keys/en_US.dart';

class LangConfig extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': _en_US,
        /*
        'bn_BD': bnLangMap,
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
