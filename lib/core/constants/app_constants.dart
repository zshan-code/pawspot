/// Product-level constants that are safe to show in UI.
abstract final class AppConstants {
  static const String appName = 'Pawspot';
  static const String version = '1.0.0';
  static const String tagline = 'Animals, cared for nearby.';
  static const String country = 'Pakistan';
  static const String currencyCode = 'PKR';
  static const int pageSize = 20;
  static const int maxPhotosPerListing = 5;
  static const Duration maxVideoDuration = Duration(seconds: 20);
  static const int maxVideoBytes = 25 * 1024 * 1024;
}

/// Named routes keep navigation strings in one place.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String sell = '/sell';
  static const String care = '/care';
  static const String chats = '/chats';
  static const String chatPattern = '/chat/:id';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String createListing = '/listings/new';
  static const String listingPattern = '/listing/:id';
  static const String myListings = '/my-listings';
  static const String myCareRequests = '/my-care';
  static const String myOffers = '/my-offers';
  static const String favorites = '/favorites';

  static String listing(int id) => '/listing/$id';
  static String chat(int id) => '/chat/$id';
}
