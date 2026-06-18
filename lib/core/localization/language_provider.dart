import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'app_language.dart';
import 'app_strings.dart';

final appLanguageProvider = StateProvider<AppLanguage>((ref) {
  // Uygulama başlangıç dili.
  return AppLanguage.tr;
});

final appTextProvider = Provider<AppText>((ref) {
  final language = ref.watch(appLanguageProvider);
  return AppText(language);
});

class AppText {
  AppText(this.language);

  final AppLanguage language;

  String get uygulamaBasligi => AppStrings.text(language, 'uygulama_basligi');

  String get gorevAra => AppStrings.text(language, 'gorev_ara');

  String get yeniGorevEkle => AppStrings.text(language, 'yeni_gorev_ekle');

  String get tumGorevler => AppStrings.text(language, 'tum_gorevler');

  String get aktifGorevler => AppStrings.text(language, 'aktif_gorevler');

  String get tamamlananGorevler =>
      AppStrings.text(language, 'tamamlanan_gorevler');

  String get henuzGorevYok => AppStrings.text(language, 'henuz_gorev_yok');

  String get gorevEkleyerekBasla =>
      AppStrings.text(language, 'gorev_ekleyerek_basla');

  String get toplam => AppStrings.text(language, 'toplam');

  String get aktif => AppStrings.text(language, 'aktif');

  String get tamamlanan => AppStrings.text(language, 'tamamlanan');
  String get gorevSilindi => AppStrings.text(language, 'gorev_silindi');

  String get geriAl => AppStrings.text(language, 'geri_al');
}
