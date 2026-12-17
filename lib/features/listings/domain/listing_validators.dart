import '../../../core/media/media_service.dart';
import 'listing.dart';

/// Field rules for listings. Pure functions, shared by the form and the
/// repository so a direct call cannot bypass validation.
abstract final class ListingValidators {
  static String? title(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Give the listing a title.';
    if (v.length < 3) return 'That title is a little short.';
    if (v.length > 100) return 'Please keep the title under 100 characters.';
    return null;
  }

  static String? species(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Which animal is this?';
    if (v.length < 2) return 'Add a little more detail.';
    if (v.length > 40) return 'Please keep the species under 40 characters.';
    return null;
  }

  static String? breed(String? value) {
    final v = value?.trim() ?? '';
    if (v.length > 60) return 'Please keep the breed under 60 characters.';
    return null;
  }

  static String? city(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Where is the animal?';
    if (v.length < 2) return 'Add a city or neighbourhood.';
    if (v.length > 60) return 'Please keep the city under 60 characters.';
    return null;
  }

  static String? description(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Tell people a little about the animal.';
    if (v.length < 10) return 'A few more words will help.';
    if (v.length > 2000) return 'Please keep it under 2000 characters.';
    return null;
  }

  static String? ageMonths(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    final months = int.tryParse(v);
    if (months == null) return 'Use a whole number of months.';
    if (months < 0) return 'Age cannot be negative.';
    if (months > 480) return 'That age looks too high.';
    return null;
  }

  static String? price(String? value, {required bool required}) {
    final v = (value ?? '').replaceAll(RegExp(r'[^0-9]'), '');
    if (v.isEmpty) {
      return required ? 'Add a price in PKR.' : null;
    }
    final amount = int.tryParse(v);
    if (amount == null) return 'Use a whole number of rupees.';
    if (amount < 0) return 'Price cannot be negative.';
    if (amount > 10000000) return 'Please keep the price under 10,000,000.';
    return null;
  }

  static String? careDates(DateTime? from, DateTime? to) {
    if (from == null || to == null) return 'Choose the days you need care.';
    if (!to.isAfter(from)) return 'The end date must be after the start date.';
    return null;
  }

  static String? careRoutine(String? value) {
    final v = value?.trim() ?? '';
    if (v.length > 500) return 'Please keep the routine under 500 characters.';
    return null;
  }

  static String? medicationNotes(String? value) {
    final v = value?.trim() ?? '';
    if (v.length > 500) {
      return 'Please keep medication notes under 500 characters.';
    }
    return null;
  }

  static String? behaviourNotes(String? value) {
    final v = value?.trim() ?? '';
    if (v.length > 500) {
      return 'Please keep behaviour notes under 500 characters.';
    }
    return null;
  }

  static String? offerMessage(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Add a short message for the owner.';
    if (v.length < 10) return 'A few more words will help the owner decide.';
    if (v.length > 1000) return 'Please keep your message under 1000 characters.';
    return null;
  }

  static String? offerAvailability(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Add when you are available.';
    if (v.length > 200) return 'Please keep availability under 200 characters.';
    return null;
  }

  static String? priceOptional(String? value) {
    final v = (value ?? '').replaceAll(RegExp(r'[^0-9]'), '');
    if (v.isEmpty) return null;
    return price(v, required: false);
  }

  /// Validates a caretaker's offer and returns the first problem, or null.
  static String? offer(CareOfferInput input) {
    return offerMessage(input.message) ??
        offerAvailability(input.availability) ??
        priceOptional(input.proposedPricePkr?.toString());
  }

  /// Care requests only move forward: an open request is assigned by accepting
  /// an offer, and an assigned request is completed. Expiry is automatic.
  static String? careStatusChange({
    required CareStatus from,
    required CareStatus to,
  }) {
    if (from == to) return 'That status is already set.';
    if (to == CareStatus.expired) return 'Expired requests update automatically.';
    if (from == CareStatus.expired) {
      return 'An expired request can no longer change.';
    }
    if (from == CareStatus.completed) {
      return 'This request is already completed.';
    }
    if (from == CareStatus.open && to != CareStatus.assigned) {
      return 'Accept an offer to assign this request.';
    }
    if (from == CareStatus.assigned && to != CareStatus.completed) {
      return 'Only completion is available now.';
    }
    return null;
  }

  static String? photoCount(int count) => MediaValidators.photoCount(count);

  static String? video(ListingVideo? video) {
    if (video == null) return null;
    if (video.duration > Duration.zero) {
      final duration = MediaValidators.videoDuration(video.duration);
      if (duration != null) return duration;
    }
    return MediaValidators.videoSize(video.sizeBytes);
  }

  /// Validates a complete candidate and returns the first human-readable
  /// problem, or `null` when it is safe to persist.
  static String? input(ListingInput input) {
    return title(input.title) ??
        species(input.species) ??
        breed(input.breed) ??
        city(input.city) ??
        description(input.description) ??
        _age(input.ageMonths) ??
        _kindSpecific(input) ??
        photoCount(input.photoPaths.length) ??
        medicationNotes(input.medicationNotes) ??
        behaviourNotes(input.behaviourNotes) ??
        video(input.video);
  }

  static String? _age(int? months) {
    if (months == null) return null;
    return ageMonths(months.toString());
  }

  static String? _kindSpecific(ListingInput input) {
    if (input.kind == ListingKind.sell) {
      return price(input.pricePkr?.toString(), required: true);
    }
    final dates = careDates(input.careFrom, input.careTo);
    if (dates != null) return dates;
    if (!input.isFree) {
      final payment = price(
        input.paymentOfferedPkr?.toString(),
        required: true,
      );
      if (payment != null) return payment;
    }
    return careRoutine(input.careRoutine);
  }
}
