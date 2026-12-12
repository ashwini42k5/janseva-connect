import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final ValueNotifier<Locale> localeNotifier = ValueNotifier(const Locale('en'));

Future<void> loadSavedLocale() async {
  final prefs = await SharedPreferences.getInstance();
  localeNotifier.value = Locale(prefs.getString('lang') ?? 'en');
}

Future<void> setLocale(String code) async {
  localeNotifier.value = Locale(code);
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('lang', code);
}

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static const supportedLocales = [Locale('en'), Locale('kn')];
  static const delegate = _AppDelegate();

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  String t(String key) {
    final value = _strings[locale.languageCode]?[key] ?? _strings['en']![key];
    if (value != null) return value;
    // Unknown category/occupation/level: show the plain name.
    return key.replaceFirst(RegExp(r'^(cat_|occ_|level_)'), '');
  }
}

class _AppDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'kn'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AppLocalizations(locale));

  @override
  bool shouldReload(_AppDelegate old) => false;
}

extension Tr on BuildContext {
  String tr(String key) => AppLocalizations.of(this).t(key);
}

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isEn = Localizations.localeOf(context).languageCode == 'en';
    return TextButton.icon(
      icon: const Icon(Icons.translate),
      label: Text(isEn ? 'ಕನ್ನಡ' : 'English'),
      onPressed: () => setLocale(isEn ? 'kn' : 'en'),
    );
  }
}

const Map<String, Map<String, String>> _strings = {
  'en': {
    'app_name': 'Janseva Connect',
    'home': 'Home',
    'check': 'Check',
    'saved': 'Saved',
    'profile': 'Profile',
    'banner_title': 'Find schemes made for you',
    'banner_sub': 'Search, check eligibility and apply on official websites.',
    'schemes': 'schemes',
    'search_schemes': 'Search schemes',
    'categories': 'Categories',
    'category': 'Category',
    'all_schemes': 'All Schemes',
    'no_schemes': 'No schemes found',
    'logout': 'Log out',
        'family_head': 'I am the woman head of my family',
    'ration_card': 'Ration card',
    'rc_none': 'None',
    'rc_apl': 'APL',
    'rc_bpl': 'BPL or Antyodaya',
    'unemployed_grad': 'I am an unemployed graduate or diploma holder',
    'state_questions': 'Extra questions for your state',
    'elig_state_hint':
    'Results include central schemes and schemes of the state you select.',
    'select_state': 'Select your state',
    'all_india': 'All India (central schemes only)',
    'tab_login': 'Log In',
    'tab_signup': 'Sign Up',
    'name': 'Full name',
    'err_name': 'Enter your name',
    'confirm_pw': 'Confirm password',
    'err_pw_match': 'Passwords do not match',
    'offline': 'No internet connection',
    'save_failed': 'Could not update. Please try again.',
    'cat_Farmers': 'Farmers',
    'cat_Students': 'Students',
    'cat_Women': 'Women',
    'cat_Health': 'Health',
    'cat_Housing': 'Housing',
    'cat_Jobs': 'Jobs',
    'level_Central': 'Central',
    'level_State': 'State',
    'saved_title': 'Saved Schemes',
    'no_saved': 'No saved schemes yet',
    'no_saved_hint': 'Tap the heart on any scheme to keep it here.',
    'profile_title': 'Profile',
    'saved_schemes': 'Saved schemes',
    'reset_password': 'Reset password',
    'reset_hint': 'We will email you a reset link',
    'reset_sent': 'Reset link sent to',
    'language': 'Language',
    'about': 'About',
    'benefits': 'Benefits',
    'eligibility': 'Eligibility',
    'documents': 'Documents needed',
    'how_to_apply': 'How to apply',
    'apply_btn': 'Apply on official website',
    'detail_note':
        'Details are for guidance. Please confirm on the official website before applying.',
    'elig_title': 'Eligibility Checker',
    'elig_intro':
        'Answer a few questions to see schemes you may qualify for.',
    'age': 'Age',
    'age_hint': 'Your age in years',
    'age_err': 'Enter a valid age',
    'gender': 'Gender',
    'male': 'Male',
    'female': 'Female',
    'other': 'Other',
    'occupation': 'Occupation',
    'occ_Student': 'Student',
    'occ_Farmer': 'Farmer',
    'occ_Self-employed': 'Self-employed',
    'occ_Job seeker': 'Job seeker',
    'occ_Homemaker': 'Homemaker',
    'occ_Other': 'Other',
    'income': 'Annual family income (₹)',
    'income_hint': 'For example 250000',
    'income_err': 'Enter a valid amount',
    'area': 'Area you live in',
    'urban': 'Urban',
    'rural': 'Rural',
    'no_pucca': 'I do not own a pucca house',
    'girl_child': 'I have a girl child below 10 years',
    'sc_st': 'I belong to SC/ST',
    'check_btn': 'Check eligibility',
    'no_match': 'No matching schemes found',
    'match_count': 'Schemes you may qualify for',
    'elig_note':
        'These results are indicative only. Please confirm eligibility on the official website before applying.',
    'login_sub': 'Log in to continue',
    'signup_sub': 'Create your account',
    'email': 'Email',
    'password': 'Password',
    'err_email_empty': 'Enter your email',
    'err_email_invalid': 'Enter a valid email',
    'err_pw_empty': 'Enter your password',
    'err_pw_short': 'At least 6 characters',
    'login_btn': 'Log In',
    'signup_btn': 'Sign Up',
    'switch_signup': 'New user? Create an account',
    'switch_login': 'Already have an account? Log in',
  },
  'kn': {
    'app_name': 'ಜನಸೇವಾ ಕನೆಕ್ಟ್',
    'home': 'ಮುಖಪುಟ',
    'check': 'ಪರಿಶೀಲಿಸಿ',
    'saved': 'ಉಳಿಸಿದವು',
    'profile': 'ಪ್ರೊಫೈಲ್',
    'banner_title': 'ನಿಮಗಾಗಿ ಇರುವ ಯೋಜನೆಗಳನ್ನು ಹುಡುಕಿ',
    'banner_sub':
        'ಹುಡುಕಿ, ಅರ್ಹತೆ ಪರಿಶೀಲಿಸಿ ಮತ್ತು ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಅರ್ಜಿ ಸಲ್ಲಿಸಿ.',
    'schemes': 'ಯೋಜನೆಗಳು',
    'search_schemes': 'ಯೋಜನೆಗಳನ್ನು ಹುಡುಕಿ',
    'categories': 'ವರ್ಗಗಳು',
    'category': 'ವರ್ಗ',
    'all_schemes': 'ಎಲ್ಲಾ ಯೋಜನೆಗಳು',
    'no_schemes': 'ಯಾವುದೇ ಯೋಜನೆಗಳು ಕಂಡುಬಂದಿಲ್ಲ',
    'logout': 'ಲಾಗ್ ಔಟ್',
    'family_head': 'ನಾನು ನನ್ನ ಕುಟುಂಬದ ಮಹಿಳಾ ಯಜಮಾನಿ',
    'ration_card': 'ಪಡಿತರ ಚೀಟಿ',
    'rc_none': 'ಇಲ್ಲ',
    'rc_apl': 'ಎಪಿಎಲ್',
    'rc_bpl': 'ಬಿಪಿಎಲ್ ಅಥವಾ ಅಂತ್ಯೋದಯ',
    'unemployed_grad': 'ನಾನು ನಿರುದ್ಯೋಗಿ ಪದವೀಧರ ಅಥವಾ ಡಿಪ್ಲೊಮಾ ಪಡೆದವನು/ಳು',
    'state_questions': 'ನಿಮ್ಮ ರಾಜ್ಯಕ್ಕೆ ಹೆಚ್ಚುವರಿ ಪ್ರಶ್ನೆಗಳು',
    'elig_state_hint':
    'ಫಲಿತಾಂಶಗಳಲ್ಲಿ ಕೇಂದ್ರ ಯೋಜನೆಗಳು ಮತ್ತು ನೀವು ಆರಿಸುವ ರಾಜ್ಯದ ಯೋಜನೆಗಳು ಸೇರಿರುತ್ತವೆ.',
    'select_state': 'ನಿಮ್ಮ ರಾಜ್ಯವನ್ನು ಆರಿಸಿ',
    'all_india': 'ಇಡೀ ಭಾರತ (ಕೇಂದ್ರ ಯೋಜನೆಗಳು ಮಾತ್ರ)',
    'tab_login': 'ಲಾಗಿನ್',
    'tab_signup': 'ಸೈನ್ ಅಪ್',
    'name': 'ಪೂರ್ಣ ಹೆಸರು',
    'err_name': 'ನಿಮ್ಮ ಹೆಸರನ್ನು ನಮೂದಿಸಿ',
    'confirm_pw': 'ಪಾಸ್‌ವರ್ಡ್ ದೃಢೀಕರಿಸಿ',
    'err_pw_match': 'ಪಾಸ್‌ವರ್ಡ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ',
    'offline': 'ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕವಿಲ್ಲ',
    'save_failed': 'ಅಪ್‌ಡೇಟ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ದಯವಿಟ್ಟು ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
    'cat_Farmers': 'ರೈತರು',
    'cat_Students': 'ವಿದ್ಯಾರ್ಥಿಗಳು',
    'cat_Women': 'ಮಹಿಳೆಯರು',
    'cat_Health': 'ಆರೋಗ್ಯ',
    'cat_Housing': 'ವಸತಿ',
    'cat_Jobs': 'ಉದ್ಯೋಗ',
    'level_Central': 'ಕೇಂದ್ರ',
    'level_State': 'ರಾಜ್ಯ',
    'saved_title': 'ಉಳಿಸಿದ ಯೋಜನೆಗಳು',
    'no_saved': 'ಇನ್ನೂ ಯಾವುದೇ ಯೋಜನೆ ಉಳಿಸಿಲ್ಲ',
    'no_saved_hint':
        'ಯಾವುದೇ ಯೋಜನೆಯಲ್ಲಿ ಹೃದಯದ ಚಿಹ್ನೆಯನ್ನು ಒತ್ತಿ, ಇಲ್ಲಿ ಉಳಿಸಿ.',
    'profile_title': 'ಪ್ರೊಫೈಲ್',
    'saved_schemes': 'ಉಳಿಸಿದ ಯೋಜನೆಗಳು',
    'reset_password': 'ಪಾಸ್‌ವರ್ಡ್ ಮರುಹೊಂದಿಸಿ',
    'reset_hint': 'ಮರುಹೊಂದಿಸುವ ಲಿಂಕ್ ಅನ್ನು ನಿಮಗೆ ಇಮೇಲ್ ಮಾಡಲಾಗುತ್ತದೆ',
    'reset_sent': 'ಮರುಹೊಂದಿಸುವ ಲಿಂಕ್ ಕಳುಹಿಸಲಾಗಿದೆ:',
    'language': 'ಭಾಷೆ',
    'about': 'ಬಗ್ಗೆ',
    'benefits': 'ಪ್ರಯೋಜನಗಳು',
    'eligibility': 'ಅರ್ಹತೆ',
    'documents': 'ಅಗತ್ಯ ದಾಖಲೆಗಳು',
    'how_to_apply': 'ಅರ್ಜಿ ಸಲ್ಲಿಸುವ ವಿಧಾನ',
    'apply_btn': 'ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಅರ್ಜಿ ಸಲ್ಲಿಸಿ',
    'detail_note':
        'ವಿವರಗಳು ಮಾರ್ಗದರ್ಶನಕ್ಕಾಗಿ ಮಾತ್ರ. ಅರ್ಜಿ ಸಲ್ಲಿಸುವ ಮೊದಲು ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.',
    'elig_title': 'ಅರ್ಹತಾ ಪರಿಶೀಲನೆ',
    'elig_intro':
        'ಕೆಲವು ಪ್ರಶ್ನೆಗಳಿಗೆ ಉತ್ತರಿಸಿ ಮತ್ತು ನೀವು ಅರ್ಹರಾಗಬಹುದಾದ ಯೋಜನೆಗಳನ್ನು ನೋಡಿ.',
    'age': 'ವಯಸ್ಸು',
    'age_hint': 'ನಿಮ್ಮ ವಯಸ್ಸು (ವರ್ಷಗಳಲ್ಲಿ)',
    'age_err': 'ಸರಿಯಾದ ವಯಸ್ಸನ್ನು ನಮೂದಿಸಿ',
    'gender': 'ಲಿಂಗ',
    'male': 'ಪುರುಷ',
    'female': 'ಮಹಿಳೆ',
    'other': 'ಇತರೆ',
    'occupation': 'ವೃತ್ತಿ',
    'occ_Student': 'ವಿದ್ಯಾರ್ಥಿ',
    'occ_Farmer': 'ರೈತ',
    'occ_Self-employed': 'ಸ್ವಯಂ ಉದ್ಯೋಗಿ',
    'occ_Job seeker': 'ಉದ್ಯೋಗ ಹುಡುಕುತ್ತಿರುವವರು',
    'occ_Homemaker': 'ಗೃಹಿಣಿ',
    'occ_Other': 'ಇತರೆ',
    'income': 'ವಾರ್ಷಿಕ ಕುಟುಂಬ ಆದಾಯ (₹)',
    'income_hint': 'ಉದಾಹರಣೆಗೆ 250000',
    'income_err': 'ಸರಿಯಾದ ಮೊತ್ತವನ್ನು ನಮೂದಿಸಿ',
    'area': 'ನೀವು ವಾಸಿಸುವ ಪ್ರದೇಶ',
    'urban': 'ನಗರ',
    'rural': 'ಗ್ರಾಮೀಣ',
    'no_pucca': 'ನನಗೆ ಪಕ್ಕಾ ಮನೆ ಇಲ್ಲ',
    'girl_child': 'ನನಗೆ 10 ವರ್ಷಕ್ಕಿಂತ ಕಡಿಮೆ ವಯಸ್ಸಿನ ಹೆಣ್ಣು ಮಗು ಇದೆ',
    'sc_st': 'ನಾನು ಎಸ್‌ಸಿ/ಎಸ್‌ಟಿ ಸಮುದಾಯಕ್ಕೆ ಸೇರಿದವನು/ಳು',
    'check_btn': 'ಅರ್ಹತೆ ಪರಿಶೀಲಿಸಿ',
    'no_match': 'ಹೊಂದುವ ಯೋಜನೆಗಳು ಕಂಡುಬಂದಿಲ್ಲ',
    'match_count': 'ನೀವು ಅರ್ಹರಾಗಬಹುದಾದ ಯೋಜನೆಗಳು',
    'elig_note':
        'ಈ ಫಲಿತಾಂಶಗಳು ಸೂಚನೆಗೆ ಮಾತ್ರ. ಅರ್ಜಿ ಸಲ್ಲಿಸುವ ಮೊದಲು ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಅರ್ಹತೆಯನ್ನು ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.',
    'login_sub': 'ಮುಂದುವರಿಯಲು ಲಾಗಿನ್ ಮಾಡಿ',
    'signup_sub': 'ನಿಮ್ಮ ಖಾತೆಯನ್ನು ರಚಿಸಿ',
    'email': 'ಇಮೇಲ್',
    'password': 'ಪಾಸ್‌ವರ್ಡ್',
    'err_email_empty': 'ನಿಮ್ಮ ಇಮೇಲ್ ನಮೂದಿಸಿ',
    'err_email_invalid': 'ಸರಿಯಾದ ಇಮೇಲ್ ನಮೂದಿಸಿ',
    'err_pw_empty': 'ನಿಮ್ಮ ಪಾಸ್‌ವರ್ಡ್ ನಮೂದಿಸಿ',
    'err_pw_short': 'ಕನಿಷ್ಠ 6 ಅಕ್ಷರಗಳು ಬೇಕು',
    'login_btn': 'ಲಾಗಿನ್',
    'signup_btn': 'ಸೈನ್ ಅಪ್',
    'switch_signup': 'ಹೊಸ ಬಳಕೆದಾರರೇ? ಖಾತೆ ರಚಿಸಿ',
    'switch_login': 'ಈಗಾಗಲೇ ಖಾತೆ ಇದೆಯೇ? ಲಾಗಿನ್ ಮಾಡಿ',
  },
};