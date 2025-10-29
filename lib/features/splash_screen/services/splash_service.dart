import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_strings.dart';

class SplashService {
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppStrings.onboardingCompletedKey) ?? false;
  }

  static Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppStrings.onboardingCompletedKey, true);
  }

  static Future<void> clearOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppStrings.onboardingCompletedKey);
  }
}
