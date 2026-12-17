import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/features/listings/domain/listing.dart';

void main() {
  test('copyWith updates and clears nullable filters', () {
    const base = ListingFilter();
    final filtered = base.copyWith(
      species: 'Cat',
      city: 'Lahore',
      minPricePkr: 1000,
      maxPricePkr: 5000,
      age: ListingAgeBand.young,
      sort: ListingSort.priceLow,
    );

    expect(filtered.species, 'Cat');
    expect(filtered.city, 'Lahore');
    expect(filtered.hasPriceRange, isTrue);
    expect(filtered.activeFilterCount, 4);

    final cleared = filtered.copyWith(species: null, minPricePkr: null);
    expect(cleared.species, isNull);
    expect(cleared.minPricePkr, isNull);
    expect(cleared.maxPricePkr, 5000);

    final reset = filtered.clearFilters();
    expect(reset.hasActiveFilters, isFalse);
    expect(reset.sort, ListingSort.priceLow);
  });

  test('equality drives feed reload decisions', () {
    const a = ListingFilter(search: 'cat', city: 'Lahore');
    const b = ListingFilter(search: 'cat', city: 'Lahore');
    const c = ListingFilter(search: 'cat', city: 'Karachi');
    expect(a, b);
    expect(a.hashCode, b.hashCode);
    expect(a, isNot(c));
  });

  test('age bands map months to inclusive ranges', () {
    const baby = ListingAgeBand.baby;
    const young = ListingAgeBand.young;
    const adult = ListingAgeBand.adult;
    const any = ListingAgeBand.any;

    expect(any.matches(null), isTrue);
    expect(baby.matches(null), isFalse);
    expect(baby.matches(0), isTrue);
    expect(baby.matches(11), isTrue);
    expect(baby.matches(12), isFalse);
    expect(young.matches(12), isTrue);
    expect(young.matches(35), isTrue);
    expect(young.matches(36), isFalse);
    expect(adult.matches(36), isTrue);
    expect(adult.matches(120), isTrue);
  });

  test('listing formats prices and age for the UI', () {
    final listing = _listing(pricePkr: 85000, ageMonths: 14);
    expect(listing.priceLabel, 'PKR 85,000');
    expect(listing.ageLabel, '1 yr 2 mo');

    final freeCare = _listing(
      kind: ListingKind.care,
      isFree: true,
      paymentOfferedPkr: null,
    );
    expect(freeCare.priceLabel, 'Free');

    final paidCare = _listing(
      kind: ListingKind.care,
      paymentOfferedPkr: 4000,
    );
    expect(paidCare.priceLabel, 'PKR 4,000');
  });
}

Listing _listing({
  ListingKind kind = ListingKind.sell,
  int? pricePkr = 1000,
  int? ageMonths = 6,
  bool isFree = false,
  int? paymentOfferedPkr,
}) {
  final now = DateTime(2026);
  return Listing(
    id: 1,
    ownerId: 1,
    ownerName: 'Amara Khan',
    kind: kind,
    title: 'Test listing',
    species: 'Cat',
    breed: 'Persian',
    ageMonths: ageMonths,
    gender: ListingGender.female,
    city: 'Lahore',
    description: 'A test listing used by the filter tests.',
    pricePkr: pricePkr,
    careFrom: null,
    careTo: null,
    careRoutine: null,
    paymentOfferedPkr: paymentOfferedPkr,
    isFree: isFree,
    coverPhotoPath: null,
    photoCount: 0,
    status: 'active',
    createdAt: now,
    updatedAt: now,
  );
}
