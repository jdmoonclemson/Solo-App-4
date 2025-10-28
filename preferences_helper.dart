import 'package:shared_preferences/shared_preferences.dart';

class PreferencesHelper {
  static const String _sortOrderKey = 'sort_order';
  static const String _viewModeKey = 'view_mode';
  static const String _defaultCategoryKey = 'default_category';
  static const String _themeKey = 'theme_mode';
  static const String _firstRunKey = 'first_run';

  // Sort order: 'newest', 'oldest', 'title'
  Future<String> getSortOrder() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_sortOrderKey) ?? 'newest';
    } catch (e) {
      print('Error reading sort order: $e');
      return 'newest';
    }
  }

  Future<bool> setSortOrder(String order) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_sortOrderKey, order);
    } catch (e) {
      print('Error saving sort order: $e');
      return false;
    }
  }

  // View mode: 'grid', 'list'
  Future<String> getViewMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_viewModeKey) ?? 'list';
    } catch (e) {
      print('Error reading view mode: $e');
      return 'list';
    }
  }

  Future<bool> setViewMode(String mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_viewModeKey, mode);
    } catch (e) {
      print('Error saving view mode: $e');
      return false;
    }
  }

  // Default category
  Future<String> getDefaultCategory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_defaultCategoryKey) ?? 'General';
    } catch (e) {
      print('Error reading default category: $e');
      return 'General';
    }
  }

  Future<bool> setDefaultCategory(String category) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_defaultCategoryKey, category);
    } catch (e) {
      print('Error saving default category: $e');
      return false;
    }
  }

  // Theme mode: 'light', 'dark', 'system'
  Future<String> getThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_themeKey) ?? 'system';
    } catch (e) {
      print('Error reading theme mode: $e');
      return 'system';
    }
  }

  Future<bool> setThemeMode(String mode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(_themeKey, mode);
    } catch (e) {
      print('Error saving theme mode: $e');
      return false;
    }
  }

  // First run flag
  Future<bool> isFirstRun() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_firstRunKey) ?? true;
    } catch (e) {
      print('Error reading first run flag: $e');
      return true;
    }
  }

  Future<bool> setFirstRunComplete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setBool(_firstRunKey, false);
    } catch (e) {
      print('Error saving first run flag: $e');
      return false;
    }
  }

  // Clear all preferences
  Future<bool> clearAllPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.clear();
    } catch (e) {
      print('Error clearing preferences: $e');
      return false;
    }
  }
}
