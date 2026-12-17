import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/core/theme/app_theme.dart';
import 'package:pawspot/features/listings/presentation/widgets/listing_photo_gallery.dart';

void main() {
  Widget gallery() {
    return MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: SizedBox(
          height: 340,
          child: ListingPhotoGallery(
            listingId: 42,
            paths: const [
              'assets/demo/01-golden-retriever.jpg',
              'assets/demo/02-persian-cat.jpg',
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('shows a page indicator and pages through photos', (
    tester,
  ) async {
    await tester.pumpWidget(gallery());
    await tester.pumpAndSettle();

    expect(find.byType(PageView), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-500, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('2 / 2'), findsOneWidget);
  });

  testWidgets('opens the pinch-to-zoom viewer and closes it', (tester) async {
    await tester.pumpWidget(gallery());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(PageView));
    await tester.pumpAndSettle();

    expect(find.byType(PhotoGalleryViewer), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    expect(find.byTooltip('Close photo'), findsOneWidget);

    await tester.tap(find.byTooltip('Close photo'));
    await tester.pumpAndSettle();

    expect(find.byType(PhotoGalleryViewer), findsNothing);
  });
}
