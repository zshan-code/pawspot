import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// The two kinds of post in Pawspot. They share one table and one feed, but
/// mean different things: one offers an animal, the other asks for care.
enum ListingKind {
  sell('sell', 'For sale'),
  care('care', 'Care');

  const ListingKind(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static ListingKind fromDb(String value) =>
      value == care.dbValue ? care : sell;
}

enum ListingGender {
  male('male', 'Male'),
  female('female', 'Female'),
  unknown('unknown', 'Not sure');

  const ListingGender(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static ListingGender fromDb(String value) {
    return switch (value) {
      'male' => male,
      'female' => female,
      _ => unknown,
    };
  }
}

enum ListingSort {
  newest('Newest first'),
  soonest('Soonest start'),
  priceLow('Price: low to high'),
  priceHigh('Price: high to low');

  const ListingSort(this.label);

  final String label;
}

/// Care requests move through a small local lifecycle. `expired` is applied
/// automatically when the end date has passed.
enum CareStatus {
  open('open', 'Open'),
  assigned('assigned', 'Assigned'),
  completed('completed', 'Completed'),
  expired('expired', 'Expired');

  const CareStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static CareStatus fromDb(String value) {
    return switch (value) {
      'assigned' => assigned,
      'completed' => completed,
      'expired' => expired,
      _ => open,
    };
  }
}

/// Payment filter used by the Care feed.
enum CarePaymentFilter {
  any('Any payment'),
  free('Free'),
  paid('Paid');

  const CarePaymentFilter(this.label);

  final String label;
}

/// How much experience a caretaker says they have when offering.
enum CareExperience {
  firstTime('first-time', 'First time'),
  some('some', 'Some experience'),
  experienced('experienced', 'Experienced');

  const CareExperience(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static CareExperience fromDb(String value) {
    return switch (value) {
      'experienced' => experienced,
      'some' => some,
      _ => firstTime,
    };
  }
}

/// Offer lifecycle: pending while the owner decides, then accepted/declined.
/// A caretaker can withdraw a pending offer.
enum CareOfferStatus {
  pending('pending', 'Pending'),
  accepted('accepted', 'Accepted'),
  declined('declined', 'Declined'),
  withdrawn('withdrawn', 'Withdrawn');

  const CareOfferStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static CareOfferStatus fromDb(String value) {
    return switch (value) {
      'accepted' => accepted,
      'declined' => declined,
      'withdrawn' => withdrawn,
      _ => pending,
    };
  }
}

/// Coarse age filter bands. Stored ages are months, so the bands map to
/// month ranges that are easy to query and explain.
enum ListingAgeBand {
  any('Any age'),
  baby('Under 1 year'),
  young('1–3 years'),
  adult('3+ years');

  const ListingAgeBand(this.label);

  final String label;

  int? get minMonths => switch (this) {
    any => null,
    baby => 0,
    young => 12,
    adult => 36,
  };

  int? get maxMonths => switch (this) {
    any => null,
    baby => 11,
    young => 35,
    adult => null,
  };

  bool matches(int? months) {
    if (this == any) return true;
    if (months == null) return false;
    final min = minMonths;
    final max = maxMonths;
    return (min == null || months >= min) && (max == null || months <= max);
  }
}

/// The optional clip attached to a listing. Paths are relative to the app
/// documents directory, or bundled asset paths for the demo listings.
@immutable
class ListingVideo {
  const ListingVideo({
    required this.path,
    required this.thumbnailPath,
    required this.duration,
    required this.sizeBytes,
  });

  final String path;
  final String thumbnailPath;
  final Duration duration;
  final int sizeBytes;

  bool get hasThumbnail => thumbnailPath.isNotEmpty;

  String get durationLabel {
    final seconds = duration.inSeconds;
    if (seconds <= 0) return 'Video';
    final minutes = seconds ~/ 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  String get sizeLabel {
    if (sizeBytes <= 0) return '';
    final megabytes = sizeBytes / (1024 * 1024);
    if (megabytes >= 1) return '${megabytes.toStringAsFixed(1)} MB';
    return '${(sizeBytes / 1024).round()} KB';
  }
}

/// A complete listing, joined with the owner's display name. Photo paths are
/// relative asset or file paths; [photoPaths] is filled for the detail view.
@immutable
class Listing {
  const Listing({
    required this.id,
    required this.ownerId,
    required this.ownerName,
    required this.kind,
    required this.title,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.gender,
    required this.city,
    required this.description,
    required this.pricePkr,
    required this.careFrom,
    required this.careTo,
    required this.careRoutine,
    required this.paymentOfferedPkr,
    required this.isFree,
    required this.coverPhotoPath,
    required this.photoCount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.ownerPhone = '',
    this.medicationNotes,
    this.behaviourNotes,
    this.offerCount = 0,
    this.photoPaths = const [],
    this.video,
  });

  final int id;
  final int ownerId;
  final String ownerName;
  final String ownerPhone;
  final ListingKind kind;
  final String title;
  final String species;
  final String breed;
  final int? ageMonths;
  final ListingGender gender;
  final String city;
  final String description;
  final int? pricePkr;
  final DateTime? careFrom;
  final DateTime? careTo;
  final String? careRoutine;
  final String? medicationNotes;
  final String? behaviourNotes;
  final int? paymentOfferedPkr;
  final bool isFree;
  final String? coverPhotoPath;
  final int photoCount;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int offerCount;
  final List<String> photoPaths;
  final ListingVideo? video;

  bool get isSell => kind == ListingKind.sell;
  bool get isCare => kind == ListingKind.care;
  bool get hasVideo => video != null;
  bool get isSold => isSell && status == 'sold';

  /// Persisted state plus the automatic expiry rule, so a request whose end
  /// date has passed never reads as Open even before the next write.
  CareStatus get careStatus {
    if (!isCare) return CareStatus.open;
    final stored = CareStatus.fromDb(status);
    final end = careTo;
    if (stored == CareStatus.open &&
        end != null &&
        end.isBefore(DateTime.now())) {
      return CareStatus.expired;
    }
    return stored;
  }

  bool get isCareOpen => isCare && careStatus == CareStatus.open;
  bool get isCareAssigned => isCare && careStatus == CareStatus.assigned;
  bool get isCareCompleted => isCare && careStatus == CareStatus.completed;
  bool get isCareExpired => isCare && careStatus == CareStatus.expired;

  bool get visibleInFeed => isSell ? status == 'active' : isCareOpen;

  String get statusLabel => isSell ? (isSold ? 'Sold' : 'For sale') : careStatus.label;

  int? get careDurationDays {
    final from = careFrom;
    final to = careTo;
    if (from == null || to == null) return null;
    final days = to.difference(from).inDays + 1;
    return days < 1 ? 1 : days;
  }

  String get careDurationLabel {
    final days = careDurationDays;
    if (days == null) return 'Dates to arrange';
    return '$days ${days == 1 ? 'day' : 'days'}';
  }

  String get carePaymentLabel {
    if (isFree) return 'Free';
    final amount = paymentOfferedPkr;
    if (amount == null) return 'Payment to discuss';
    return 'Paid · PKR ${NumberFormat.decimalPattern().format(amount)}';
  }

  String get coverPath {
    final path = coverPhotoPath;
    if (path != null && path.isNotEmpty) return path;
    if (photoPaths.isNotEmpty) return photoPaths.first;
    return '';
  }

  int? get effectivePricePkr {
    if (isSell) return pricePkr;
    if (isFree) return 0;
    return paymentOfferedPkr;
  }

  String get priceLabel {
    final amount = effectivePricePkr;
    if (amount == null) {
      return isCare ? 'Payment to discuss' : 'Price on request';
    }
    if (amount == 0) return 'Free';
    return 'PKR ${NumberFormat.decimalPattern().format(amount)}';
  }

  String get ageLabel {
    final months = ageMonths;
    if (months == null) return 'Age unknown';
    if (months < 1) return 'Newborn';
    if (months < 12) return '$months ${months == 1 ? 'month' : 'months'}';
    final years = months ~/ 12;
    final rest = months % 12;
    if (rest == 0) return '$years ${years == 1 ? 'year' : 'years'}';
    return '$years yr $rest mo';
  }

  String get genderLabel => gender.label;

  String get careDateLabel {
    final from = careFrom;
    final to = careTo;
    if (from == null || to == null) return 'Dates to arrange';
    final format = DateFormat('d MMM');
    return '${format.format(from)} – ${format.format(to)}';
  }

  String get quickFacts => '$species · ${ageLabel.toLowerCase()} · $city';

  Listing copyWith({
    List<String>? photoPaths,
    ListingVideo? video,
    String? status,
    int? offerCount,
  }) {
    return Listing(
      id: id,
      ownerId: ownerId,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      kind: kind,
      title: title,
      species: species,
      breed: breed,
      ageMonths: ageMonths,
      gender: gender,
      city: city,
      description: description,
      pricePkr: pricePkr,
      careFrom: careFrom,
      careTo: careTo,
      careRoutine: careRoutine,
      medicationNotes: medicationNotes,
      behaviourNotes: behaviourNotes,
      paymentOfferedPkr: paymentOfferedPkr,
      isFree: isFree,
      coverPhotoPath: coverPhotoPath,
      photoCount: photoCount,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt,
      offerCount: offerCount ?? this.offerCount,
      photoPaths: photoPaths ?? this.photoPaths,
      video: video ?? this.video,
    );
  }
}

/// One caretaker's offer on a care request.
@immutable
class CareOffer {
  const CareOffer({
    required this.id,
    required this.listingId,
    required this.caretakerId,
    required this.caretakerName,
    required this.caretakerPhone,
    required this.caretakerAvatarPath,
    required this.message,
    required this.experience,
    required this.availability,
    required this.proposedPricePkr,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final int listingId;
  final int caretakerId;
  final String caretakerName;
  final String caretakerPhone;
  final String? caretakerAvatarPath;
  final String message;
  final CareExperience experience;
  final String availability;
  final int? proposedPricePkr;
  final CareOfferStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isPending => status == CareOfferStatus.pending;
  bool get isAccepted => status == CareOfferStatus.accepted;

  String get priceLabel {
    final amount = proposedPricePkr;
    if (amount == null) return 'As offered';
    return 'PKR ${NumberFormat.decimalPattern().format(amount)}';
  }
}

/// An offer joined with the request it belongs to, used by "My offers".
@immutable
class CareOfferWithListing {
  const CareOfferWithListing({required this.offer, required this.listing});

  final CareOffer offer;
  final Listing listing;
}

/// The caretaker's side of an offer. Validated in one place so the form and
/// the repository share the same rules.
@immutable
class CareOfferInput {
  const CareOfferInput({
    required this.message,
    required this.experience,
    required this.availability,
    this.proposedPricePkr,
  });

  final String message;
  final CareExperience experience;
  final String availability;
  final int? proposedPricePkr;
}

/// One page of a paginated feed.
@immutable
class ListingPage {
  const ListingPage({required this.items, required this.hasMore});

  final List<Listing> items;
  final bool hasMore;
}

/// Everything the create/edit wizard writes. Validated in one place so the
/// UI and the repository agree on the rules.
@immutable
class ListingInput {
  const ListingInput({
    required this.kind,
    required this.title,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.gender,
    required this.city,
    required this.description,
    required this.pricePkr,
    required this.careFrom,
    required this.careTo,
    required this.careRoutine,
    required this.paymentOfferedPkr,
    required this.isFree,
    required this.photoPaths,
    this.medicationNotes,
    this.behaviourNotes,
    this.video,
  });

  final ListingKind kind;
  final String title;
  final String species;
  final String breed;
  final int? ageMonths;
  final ListingGender gender;
  final String city;
  final String description;
  final int? pricePkr;
  final DateTime? careFrom;
  final DateTime? careTo;
  final String? careRoutine;
  final String? medicationNotes;
  final String? behaviourNotes;
  final int? paymentOfferedPkr;
  final bool isFree;
  final List<String> photoPaths;
  final ListingVideo? video;
}

/// The filters shown in the filter sheet and applied by the DAO.
@immutable
class ListingFilter {
  const ListingFilter({
    this.search = '',
    this.species,
    this.city,
    this.minPricePkr,
    this.maxPricePkr,
    this.age = ListingAgeBand.any,
    this.sort = ListingSort.newest,
    this.carePayment = CarePaymentFilter.any,
    this.careStart,
    this.careEnd,
  });

  static const Object _unset = Object();

  final String search;
  final String? species;
  final String? city;
  final int? minPricePkr;
  final int? maxPricePkr;
  final ListingAgeBand age;
  final ListingSort sort;
  final CarePaymentFilter carePayment;
  final DateTime? careStart;
  final DateTime? careEnd;

  bool get hasPriceRange => minPricePkr != null || maxPricePkr != null;
  bool get hasCareDates => careStart != null || careEnd != null;

  int get activeFilterCount {
    var count = 0;
    if (species != null) count++;
    if (city != null) count++;
    if (hasPriceRange) count++;
    if (age != ListingAgeBand.any) count++;
    if (carePayment != CarePaymentFilter.any) count++;
    if (hasCareDates) count++;
    return count;
  }

  bool get hasActiveFilters => activeFilterCount > 0;

  ListingFilter copyWith({
    String? search,
    Object? species = _unset,
    Object? city = _unset,
    Object? minPricePkr = _unset,
    Object? maxPricePkr = _unset,
    ListingAgeBand? age,
    ListingSort? sort,
    CarePaymentFilter? carePayment,
    Object? careStart = _unset,
    Object? careEnd = _unset,
  }) {
    return ListingFilter(
      search: search ?? this.search,
      species: identical(species, _unset) ? this.species : species as String?,
      city: identical(city, _unset) ? this.city : city as String?,
      minPricePkr: identical(minPricePkr, _unset)
          ? this.minPricePkr
          : minPricePkr as int?,
      maxPricePkr: identical(maxPricePkr, _unset)
          ? this.maxPricePkr
          : maxPricePkr as int?,
      age: age ?? this.age,
      sort: sort ?? this.sort,
      carePayment: carePayment ?? this.carePayment,
      careStart: identical(careStart, _unset)
          ? this.careStart
          : careStart as DateTime?,
      careEnd: identical(careEnd, _unset) ? this.careEnd : careEnd as DateTime?,
    );
  }

  ListingFilter clearFilters() =>
      ListingFilter(search: search, sort: sort);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ListingFilter &&
            other.search == search &&
            other.species == species &&
            other.city == city &&
            other.minPricePkr == minPricePkr &&
            other.maxPricePkr == maxPricePkr &&
            other.age == age &&
            other.sort == sort &&
            other.carePayment == carePayment &&
            other.careStart == careStart &&
            other.careEnd == careEnd;
  }

  @override
  int get hashCode => Object.hash(
    search,
    species,
    city,
    minPricePkr,
    maxPricePkr,
    age,
    sort,
    carePayment,
    careStart,
    careEnd,
  );
}

/// Values offered by the filter sheet. Taken from real listings so the UI
/// never suggests an empty result.
@immutable
class ListingFilterOptions {
  const ListingFilterOptions({required this.species, required this.cities});

  final List<String> species;
  final List<String> cities;
}
