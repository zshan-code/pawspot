// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listings_dao.dart';

// ignore_for_file: type=lint
mixin _$ListingsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTable get users => attachedDatabase.users;
  $ListingsTable get listings => attachedDatabase.listings;
  $ListingPhotosTable get listingPhotos => attachedDatabase.listingPhotos;
  $ListingVideosTable get listingVideos => attachedDatabase.listingVideos;
  $CareOffersTable get careOffers => attachedDatabase.careOffers;
  $FavoritesTable get favorites => attachedDatabase.favorites;
  ListingsDaoManager get managers => ListingsDaoManager(this);
}

class ListingsDaoManager {
  final _$ListingsDaoMixin _db;
  ListingsDaoManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db.attachedDatabase, _db.users);
  $$ListingsTableTableManager get listings =>
      $$ListingsTableTableManager(_db.attachedDatabase, _db.listings);
  $$ListingPhotosTableTableManager get listingPhotos =>
      $$ListingPhotosTableTableManager(_db.attachedDatabase, _db.listingPhotos);
  $$ListingVideosTableTableManager get listingVideos =>
      $$ListingVideosTableTableManager(_db.attachedDatabase, _db.listingVideos);
  $$CareOffersTableTableManager get careOffers =>
      $$CareOffersTableTableManager(_db.attachedDatabase, _db.careOffers);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db.attachedDatabase, _db.favorites);
}
