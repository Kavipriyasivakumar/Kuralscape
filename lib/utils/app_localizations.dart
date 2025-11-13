import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_name': 'Thirukural',
      'login': 'Log in',
      'create_account': 'Create account',
      'email': 'Email',
      'username': 'Username',
      'password': 'Password',
      'hello_user': 'Hello, User',
      'home': 'Home',
      'search': 'Search',
      'calendar': 'Calendar',
      'profile': 'Profile',
      'virtue': 'Virtue',
      'wealth': 'Wealth',
      'love': 'Love',
      'all': 'All',
      'today_kural': 'Today\'s Kural',
      'search_kurals': 'Search Kurals...',
      'popular_search': 'Popular search',
      'edit_profile': 'Edit profile',
      'favorites': 'Favorites',
      'theme': 'Theme',
      'language': 'Language',
      'about_app': 'About the app',
      'dark_theme': 'Dark Theme',
      'light_theme': 'Light Theme',
    },
    'hi': {
      'app_name': 'तिरुक्कुरल',
      'login': 'लॉग इन करें',
      'create_account': 'खाता बनाएं',
      'email': 'ईमेल',
      'username': 'उपयोगकर्ता नाम',
      'password': 'पासवर्ड',
      'hello_user': 'नमस्ते, उपयोगकर्ता',
      'home': 'होम',
      'search': 'खोजें',
      'calendar': 'कैलेंडर',
      'profile': 'प्रोफ़ाइल',
      'virtue': 'सदाचार',
      'wealth': 'धन',
      'love': 'प्रेम',
      'all': 'सभी',
      'today_kural': 'आज का कुरल',
      'search_kurals': 'कुरल खोजें...',
      'popular_search': 'लोकप्रिय खोज',
      'edit_profile': 'प्रोफ़ाइल संपादित करें',
      'favorites': 'पसंदीदा',
      'theme': 'थीम',
      'language': 'भाषा',
      'about_app': 'ऐप के बारे में',
      'dark_theme': 'डार्क थीम',
      'light_theme': 'लाइट थीम',
    },
    'kn': {
      'app_name': 'ತಿರುಕ್ಕುರಲ್',
      'login': 'ಲಾಗಿನ್',
      'create_account': 'ಖಾತೆ ರಚಿಸಿ',
      'email': 'ಇಮೇಲ್',
      'username': 'ಬಳಕೆದಾರ ಹೆಸರು',
      'password': 'ಪಾಸ್ವರ್ಡ್',
      'hello_user': 'ನಮಸ್ಕಾರ, ಬಳಕೆದಾರ',
      'home': 'ಮುಖಪುಟ',
      'search': 'ಹುಡುಕಿ',
      'calendar': 'ಕ್ಯಾಲೆಂಡರ್',
      'profile': 'ಪ್ರೊಫೈಲ್',
      'virtue': 'ಸದ್ಗುಣ',
      'wealth': 'ಸಂಪತ್ತು',
      'love': 'ಪ್ರೀತಿ',
      'all': 'ಎಲ್ಲಾ',
      'today_kural': 'ಇಂದಿನ ಕುರಲ್',
      'search_kurals': 'ಕುರಲ್ ಹುಡುಕಿ...',
      'popular_search': 'ಜನಪ್ರಿಯ ಹುಡುಕಾಟ',
      'edit_profile': 'ಪ್ರೊಫೈಲ್ ಸಂಪಾದಿಸಿ',
      'favorites': 'ಮೆಚ್ಚಿನವುಗಳು',
      'theme': 'ಥೀಮ್',
      'language': 'ಭಾಷೆ',
      'about_app': 'ಅಪ್ಲಿಕೇಶನ್ ಬಗ್ಗೆ',
      'dark_theme': 'ಡಾರ್ಕ್ ಥೀಮ್',
      'light_theme': 'ಲೈಟ್ ಥೀಮ್',
    },
    'ta': {
      'app_name': 'திருக்குறள்',
      'login': 'உள்நுழைய',
      'create_account': 'கணக்கை உருவாக்கு',
      'email': 'மின்னஞ்சல்',
      'username': 'பயனர் பெயர்',
      'password': 'கடவுச்சொல்',
      'hello_user': 'வணக்கம், பயனர்',
      'home': 'முகப்பு',
      'search': 'தேடு',
      'calendar': 'நாட்காட்டி',
      'profile': 'சுயவிவரம்',
      'virtue': 'அறம்',
      'wealth': 'பொருள்',
      'love': 'காமம்',
      'all': 'அனைத்தும்',
      'today_kural': 'இன்றைய குறள்',
      'search_kurals': 'குறள்களைத் தேடு...',
      'popular_search': 'பிரபலமான தேடல்',
      'edit_profile': 'சுயவிவரத்தைத் திருத்து',
      'favorites': 'விருப்பங்கள்',
      'theme': 'தீம்',
      'language': 'மொழி',
      'about_app': 'பயன்பாடு பற்றி',
      'dark_theme': 'இருண்ட தீம்',
      'light_theme': 'ஒளி தீம்',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'hi', 'kn', 'ta'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
