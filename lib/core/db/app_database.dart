import 'package:drift/drift.dart';

import '../../features/auth/data/daos/auth_dao.dart';
import '../../features/chat/data/daos/chat_dao.dart';
import '../../features/listings/data/daos/listings_dao.dart';
import 'connection/connection.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// The single local source of truth. Everything in Pawspot — accounts,
/// listings, favourites, chats — lives in this SQLite database.
@DriftDatabase(
  tables: [
    Users,
    Sessions,
    SavedDevices,
    Listings,
    ListingPhotos,
    ListingVideos,
    CareOffers,
    Favorites,
    Conversations,
    Messages,
    Reports,
  ],
  daos: [AuthDao, ListingsDao, ChatDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openPawspotDatabase());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(listings, listings.medicationNotes);
        await m.addColumn(listings, listings.behaviourNotes);
        await m.createTable(careOffers);
        // Care requests used one shared `active` status before Milestone 4.
        await (update(listings)..where(
              (row) => row.kind.equals('care') & row.status.equals('active'),
            ))
            .write(const ListingsCompanion(status: Value('open')));
      }
      if (from < 3) {
        await m.addColumn(conversations, conversations.lastMessageBody);
        await m.addColumn(conversations, conversations.lastMessageSenderId);
        await m.addColumn(conversations, conversations.buyerUnread);
        await m.addColumn(conversations, conversations.sellerUnread);
        await m.addColumn(conversations, conversations.buyerDeletedAt);
        await m.addColumn(conversations, conversations.sellerDeletedAt);
        await m.addColumn(conversations, conversations.blockedById);
      }
    },
  );

  /// Removes every row. Used by "Reset demo data" and by integration tests.
  Future<void> clearAll() async {
    await transaction(() async {
      await delete(messages).go();
      await delete(conversations).go();
      await delete(favorites).go();
      await delete(reports).go();
      await delete(careOffers).go();
      await delete(listingPhotos).go();
      await delete(listingVideos).go();
      await delete(listings).go();
      await delete(sessions).go();
      await delete(savedDevices).go();
      await delete(users).go();
    });
  }
}
