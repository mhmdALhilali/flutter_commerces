/// App Constants
/// يحتوي على جميع الثوابت المستخدمة في التطبيق
class AppConstants {
  // Database
  static const String databaseName = 'ecommerce_db';
  static const int databaseVersion = 1;

  // Storage Keys
  static const String keyFirstLaunch = 'first_launch';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';

  // App Info
  static const String appName = 'متجري';
  static const String appVersion = '1.0.0';

  // Pagination
  static const int itemsPerPage = 20;

  // Images
  static const String placeholderImage = 'https://via.placeholder.com/300x200';
  static const String noImageAvailable = 'assets/images/no_image.png';

  // Categories
  static const List<String> defaultCategories = [
    'إلكترونيات',
    'ملابس',
    'طعام',
    'كتب',
    'رياضة',
    'منزل',
    'أخرى',
  ];

  // Validation
  static const int minProductNameLength = 3;
  static const int maxProductNameLength = 100;
  static const int minProductDescriptionLength = 10;
  static const int maxProductDescriptionLength = 1000;
  static const double minPrice = 0.01;
  static const double maxPrice = 999999.99;
  static const int minStock = 0;
  static const int maxStock = 999999;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Snackbar Duration
  static const Duration snackbarDuration = Duration(seconds: 3);
}
