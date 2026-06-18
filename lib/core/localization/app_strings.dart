import 'app_language.dart';

class AppStrings {
  static String text(AppLanguage language, String key) {
    return _localizedValues[language]?[key] ?? key;
  }

  static const Map<AppLanguage, Map<String, String>> _localizedValues = {
    AppLanguage.tr: {
      'uygulama_basligi': 'Görev Takip',
      'gorev_ara': 'Görev ara...',
      'yeni_gorev_ekle': 'Yeni görev ekle',
      'tum_gorevler': 'Tümü',
      'aktif_gorevler': 'Aktif',
      'tamamlanan_gorevler': 'Tamamlanan',
      'henuz_gorev_yok': 'Henüz görev yok',
      'gorev_ekleyerek_basla': 'Yeni bir görev ekleyerek başlayabilirsin.',
      'toplam': 'Toplam',
      'aktif': 'Aktif',
      'tamamlanan': 'Tamamlanan',
      'gorev_silindi': 'Görev silindi',
      'geri_al': 'Geri al',
    },
    AppLanguage.en: {
      'uygulama_basligi': 'Task Tracker',
      'gorev_ara': 'Search tasks...',
      'yeni_gorev_ekle': 'Add new task',
      'tum_gorevler': 'All',
      'aktif_gorevler': 'Active',
      'tamamlanan_gorevler': 'Completed',
      'henuz_gorev_yok': 'No tasks yet',
      'gorev_ekleyerek_basla': 'Start by adding a new task.',
      'toplam': 'Total',
      'aktif': 'Active',
      'tamamlanan': 'Completed',
      'gorev_silindi': 'Task deleted',
      'geri_al': 'Undo',
    },
  };
}
