import 'package:material_ui/material_ui.dart';

import '../../../listings/presentation/screens/listing_feed_screen.dart';

/// The Home tab is the combined sale and care feed. Kept as a named screen so
/// navigation and tests do not need to know the feed's constructor.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ListingFeedScreen(mode: ListingFeedMode.home);
  }
}
