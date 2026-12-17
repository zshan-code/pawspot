import 'package:drift/drift.dart';

/// Registered people. Passwords are stored as PBKDF2 hashes with a salt.
class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get email => text().withLength(min: 3, max: 190).unique()();
  TextColumn get phone => text().withLength(min: 6, max: 24)();
  TextColumn get passwordHash => text()();
  TextColumn get passwordSalt => text()();
  IntColumn get passwordIterations => integer()();
  TextColumn get avatarPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastActiveAt => dateTime().nullable()();
}

/// Long-lived local sessions. One row per signed-in device account.
class Sessions extends Table {
  TextColumn get token => text()();
  IntColumn get userId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastUsedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {token};
}

/// Accounts offered in the switcher, most recent first. The class is named
/// `SavedDevices` to avoid clashing with the domain `SavedAccount` entity.
class SavedDevices extends Table {
  @override
  String get tableName => 'saved_accounts';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade).unique()();
  DateTimeColumn get lastUsedAt => dateTime()();
}

/// A sale listing or a care request. One table keeps browsing fast and simple.
@TableIndex(name: 'listings_kind_created', columns: {#kind, #createdAt})
@TableIndex(name: 'listings_species', columns: {#species})
@TableIndex(name: 'listings_city', columns: {#city})
@TableIndex(name: 'listings_price', columns: {#pricePkr})
@DataClassName('ListingRow')
class Listings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ownerId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get kind => text().withLength(min: 3, max: 8)();

  TextColumn get title => text().withLength(min: 3, max: 100)();
  TextColumn get species => text().withLength(min: 2, max: 40)();
  TextColumn get breed =>
      text().withLength(max: 60).withDefault(const Constant(''))();
  IntColumn get ageMonths => integer().nullable()();
  TextColumn get gender => text().withLength(min: 3, max: 10)();
  TextColumn get city => text().withLength(min: 2, max: 60)();
  TextColumn get description => text().withLength(min: 10, max: 2000)();

  // Sale fields
  IntColumn get pricePkr => integer().nullable()();

  // Care fields
  DateTimeColumn get careFrom => dateTime().nullable()();
  DateTimeColumn get careTo => dateTime().nullable()();
  TextColumn get careRoutine => text().nullable()();
  TextColumn get medicationNotes => text().nullable()();
  TextColumn get behaviourNotes => text().nullable()();
  IntColumn get paymentOfferedPkr => integer().nullable()();
  BoolColumn get isFree => boolean().withDefault(const Constant(false))();

  TextColumn get coverPhotoPath => text().nullable()();
  IntColumn get photoCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

class ListingPhotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  TextColumn get path => text()();
  IntColumn get position => integer()();
}

@DataClassName('ListingVideoRow')
class ListingVideos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId => integer()
      .references(Listings, #id, onDelete: KeyAction.cascade)
      .unique()();
  TextColumn get path => text()();
  TextColumn get thumbnailPath => text()();
  IntColumn get durationMs => integer()();
  IntColumn get sizeBytes => integer()();
}

/// A caretaker's application to help with one care request. One person can
/// offer once per request; accepting one permanently declines the rest.
@TableIndex(name: 'care_offers_listing_status', columns: {#listingId, #status})
@TableIndex(name: 'care_offers_caretaker', columns: {#caretakerId})
@DataClassName('CareOfferRow')
class CareOffers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get caretakerId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get message => text().withLength(min: 10, max: 1000)();
  TextColumn get experience => text().withLength(max: 40)();
  TextColumn get availability => text().withLength(max: 200)();
  IntColumn get proposedPricePkr => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {listingId, caretakerId},
  ];
}

class Favorites extends Table {
  IntColumn get userId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {userId, listingId};
}

/// A one-to-one thread about a listing.
///
/// The last-message and unread fields are denormalised so the chat list stays
/// a single reactive query: every send, read or delete updates this row, and
/// drift re-emits the list. `buyerDeletedAt` / `sellerDeletedAt` make deletion
/// local to one side; the other participant keeps the thread.
@TableIndex(name: 'conversations_last_message', columns: {#lastMessageAt})
class Conversations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('buyerThreads')
  IntColumn get buyerId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  @ReferenceName('sellerThreads')
  IntColumn get sellerId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastMessageAt => dateTime()();
  TextColumn get lastMessageBody => text().nullable()();
  IntColumn get lastMessageSenderId => integer().nullable()();
  IntColumn get buyerUnread => integer().withDefault(const Constant(0))();
  IntColumn get sellerUnread => integer().withDefault(const Constant(0))();
  DateTimeColumn get buyerDeletedAt => dateTime().nullable()();
  DateTimeColumn get sellerDeletedAt => dateTime().nullable()();
  IntColumn get blockedById => integer().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {listingId, buyerId, sellerId},
  ];
}

@TableIndex(
  name: 'messages_conversation_created',
  columns: {#conversationId, #createdAt},
)
class Messages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get conversationId =>
      integer().references(Conversations, #id, onDelete: KeyAction.cascade)();
  IntColumn get senderId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get body => text().withLength(min: 1, max: 2000)();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get readAt => dateTime().nullable()();
}

class Reports extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listingId =>
      integer().references(Listings, #id, onDelete: KeyAction.cascade)();
  IntColumn get reporterId =>
      integer().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get reason => text().withLength(min: 2, max: 80)();
  TextColumn get note => text().withLength(max: 500).nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
