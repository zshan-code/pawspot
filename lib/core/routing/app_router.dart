import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/chat/presentation/screens/chats_screen.dart';
import '../../features/listings/domain/listing.dart';
import '../../features/listings/presentation/screens/create_listing_screen.dart';
import '../../features/listings/presentation/screens/listing_collection_screen.dart';
import '../../features/listings/presentation/screens/listing_detail_screen.dart';
import '../../features/listings/presentation/screens/listing_feed_screen.dart';
import '../../features/listings/presentation/screens/my_care_requests_screen.dart';
import '../../features/listings/presentation/screens/my_offers_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/splash_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/shell/presentation/screens/main_shell.dart';
import '../constants/app_constants.dart';
import '../storage/app_preferences.dart';
import '../../features/auth/presentation/controllers/auth_session_controller.dart';

/// Router with the local auth redirect guard.
///
/// The guard reads the already-restored session synchronously, so there is no
/// "logged out for a frame" flash. A [ValueNotifier] bridges Riverpod changes
/// to go_router's refreshListenable.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionControllerProvider, (_, _) => refresh.value++);
  ref.listen(preferencesProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    debugLogDiagnostics: false,
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (location == AppRoutes.splash) return null;

      final preferences = ref.read(preferencesProvider);
      final session = ref.read(sessionControllerProvider);

      if (!preferences.onboardingComplete) {
        return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
      }

      final isAuthRoute =
          location == AppRoutes.login || location == AppRoutes.signup;
      final isAddingAccount = state.uri.queryParameters['add'] == '1';

      if (location == AppRoutes.onboarding) {
        return session.isAuthenticated ? AppRoutes.home : AppRoutes.login;
      }
      if (!session.isAuthenticated && !isAuthRoute) {
        return AppRoutes.login;
      }
      if (session.isAuthenticated && isAuthRoute && !isAddingAccount) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) =>
            LoginScreen(addingAccount: state.uri.queryParameters['add'] == '1'),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => SignupScreen(
          addingAccount: state.uri.queryParameters['add'] == '1',
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) =>
                    const ListingFeedScreen(mode: ListingFeedMode.home),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.sell,
                builder: (context, state) =>
                    const ListingFeedScreen(mode: ListingFeedMode.sell),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.care,
                builder: (context, state) =>
                    const ListingFeedScreen(mode: ListingFeedMode.care),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.chats,
                builder: (context, state) => const ChatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.createListing,
        builder: (context, state) {
          final kind = ListingKind.fromDb(
            state.uri.queryParameters['kind'] ?? ListingKind.sell.dbValue,
          );
          final edit = int.tryParse(state.uri.queryParameters['edit'] ?? '');
          return CreateListingScreen(kind: kind, listingId: edit);
        },
      ),
      GoRoute(
        path: AppRoutes.listingPattern,
        builder: (context, state) => ListingDetailScreen(
          listingId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: AppRoutes.chatPattern,
        builder: (context, state) => ChatScreen(
          conversationId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: AppRoutes.myListings,
        builder: (context, state) => ListingCollectionScreen.myListings(),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => ListingCollectionScreen.favorites(),
      ),
      GoRoute(
        path: AppRoutes.myCareRequests,
        builder: (context, state) => const MyCareRequestsScreen(),
      ),
      GoRoute(
        path: AppRoutes.myOffers,
        builder: (context, state) => const MyOffersScreen(),
      ),
    ],
  );
});
