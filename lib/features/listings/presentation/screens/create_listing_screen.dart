import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/media/media_service.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/media_image.dart';
import '../../../auth/domain/auth_user.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../domain/listing.dart';
import '../../domain/listing_validators.dart';
import '../../domain/listings_repository.dart';
import '../controllers/listing_providers.dart';
import '../widgets/listing_card.dart';

/// Details → Photos → Video → Review. Video is present but intentionally
/// inactive until the media milestone; photos use bundled samples until the
/// camera/gallery picker lands.
class CreateListingScreen extends ConsumerStatefulWidget {
  const CreateListingScreen({
    super.key,
    this.kind = ListingKind.sell,
    this.listingId,
  });

  final ListingKind kind;
  final int? listingId;

  bool get isEditing => listingId != null;

  @override
  ConsumerState<CreateListingScreen> createState() =>
      _CreateListingScreenState();
}

class _CreateListingScreenState extends ConsumerState<CreateListingScreen> {
  static const _stepLabels = ['Details', 'Photos', 'Video', 'Review'];

  final _detailsKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _species = TextEditingController();
  final _breed = TextEditingController();
  final _age = TextEditingController();
  final _city = TextEditingController();
  final _description = TextEditingController();
  final _price = TextEditingController();
  final _routine = TextEditingController();
  final _medication = TextEditingController();
  final _behaviour = TextEditingController();
  final _payment = TextEditingController();

  late ListingKind _kind;
  ListingGender _gender = ListingGender.unknown;
  DateTime? _careFrom;
  DateTime? _careTo;
  bool _isFree = false;
  List<String> _photos = [];
  ListingVideo? _video;
  bool _mediaBusy = false;
  String? _mediaStatus;
  final Set<String> _addedFiles = {};
  late final MediaService _mediaService;
  bool _published = false;
  String? _dateError;
  String? _error;
  int _step = 0;
  bool _saving = false;
  bool _prefilled = false;
  bool _prefillScheduled = false;

  @override
  void initState() {
    super.initState();
    _kind = widget.kind;
    _mediaService = ref.read(mediaServiceProvider);
  }

  @override
  void dispose() {
    if (!_published && _addedFiles.isNotEmpty) {
      unawaited(_mediaService.deleteFiles(List.of(_addedFiles)));
    }
    _title.dispose();
    _species.dispose();
    _breed.dispose();
    _age.dispose();
    _city.dispose();
    _description.dispose();
    _price.dispose();
    _routine.dispose();
    _medication.dispose();
    _behaviour.dispose();
    _payment.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _prefill(Listing listing) {
    _kind = listing.kind;
    _title.text = listing.title;
    _species.text = listing.species;
    _breed.text = listing.breed;
    _age.text = listing.ageMonths?.toString() ?? '';
    _city.text = listing.city;
    _description.text = listing.description;
    _price.text = listing.pricePkr?.toString() ?? '';
    _routine.text = listing.careRoutine ?? '';
    _medication.text = listing.medicationNotes ?? '';
    _behaviour.text = listing.behaviourNotes ?? '';
    _payment.text = listing.paymentOfferedPkr?.toString() ?? '';
    _gender = listing.gender;
    _careFrom = listing.careFrom;
    _careTo = listing.careTo;
    _isFree = listing.isFree;
    _photos = listing.photoPaths.isNotEmpty
        ? List.of(listing.photoPaths)
        : [
            if ((listing.coverPhotoPath ?? '').isNotEmpty)
              listing.coverPhotoPath!,
          ];
    _video = listing.video;
    _prefilled = true;
  }

  void _schedulePrefill(Listing listing) {
    if (_prefilled || _prefillScheduled) return;
    _prefillScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _prefilled = true;
        _prefillScheduled = false;
        _prefill(listing);
      });
    });
  }

  int? _parseInt(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.isEmpty ? null : int.tryParse(digits);
  }

  ListingInput _buildInput() {
    return ListingInput(
      kind: _kind,
      title: _title.text,
      species: _species.text,
      breed: _breed.text,
      ageMonths: _parseInt(_age.text),
      gender: _gender,
      city: _city.text,
      description: _description.text,
      pricePkr: _kind == ListingKind.sell ? _parseInt(_price.text) : null,
      careFrom: _kind == ListingKind.care ? _careFrom : null,
      careTo: _kind == ListingKind.care ? _careTo : null,
      careRoutine: _kind == ListingKind.care ? _routine.text : null,
      medicationNotes: _kind == ListingKind.care ? _medication.text : null,
      behaviourNotes: _kind == ListingKind.care ? _behaviour.text : null,
      paymentOfferedPkr: _kind == ListingKind.care && !_isFree
          ? _parseInt(_payment.text)
          : null,
      isFree: _kind == ListingKind.care && _isFree,
      photoPaths: _photos,
      video: _video,
    );
  }

  Listing _preview(AuthUser user) {
    final now = DateTime.now();
    return Listing(
      id: 0,
      ownerId: user.id,
      ownerName: user.name,
      kind: _kind,
      title: _title.text.trim().isEmpty
          ? 'Your listing title'
          : _title.text.trim(),
      species: _species.text.trim().isEmpty ? 'Animal' : _species.text.trim(),
      breed: _breed.text.trim(),
      ageMonths: _parseInt(_age.text),
      gender: _gender,
      city: _city.text.trim().isEmpty ? 'Your city' : _city.text.trim(),
      description: _description.text.trim(),
      pricePkr: _kind == ListingKind.sell ? _parseInt(_price.text) : null,
      careFrom: _kind == ListingKind.care ? _careFrom : null,
      careTo: _kind == ListingKind.care ? _careTo : null,
      careRoutine: _kind == ListingKind.care ? _routine.text : null,
      medicationNotes: _kind == ListingKind.care ? _medication.text : null,
      behaviourNotes: _kind == ListingKind.care ? _behaviour.text : null,
      paymentOfferedPkr: _kind == ListingKind.care && !_isFree
          ? _parseInt(_payment.text)
          : null,
      isFree: _kind == ListingKind.care && _isFree,
      coverPhotoPath: _photos.isEmpty ? null : _photos.first,
      photoCount: _photos.length,
      status: _kind == ListingKind.care ? 'open' : 'active',
      createdAt: now,
      updatedAt: now,
      photoPaths: List.of(_photos),
      video: _video,
    );
  }

  void _back() {
    if (_step > 0) {
      setState(() => _step -= 1);
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }

  Future<void> _continue() async {
    switch (_step) {
      case 0:
        final formOk = _detailsKey.currentState?.validate() ?? false;
        final careOk = _validateCare();
        if (!formOk || !careOk) return;
        setState(() => _step = 1);
      case 1:
        final photosProblem = MediaValidators.photoCount(_photos.length);
        if (photosProblem != null) {
          _showMessage(photosProblem);
          return;
        }
        setState(() => _step = 2);
      case 2:
        setState(() => _step = 3);
      case 3:
        await _publish();
    }
  }

  bool _validateCare() {
    if (_kind != ListingKind.care) return true;
    final problem = ListingValidators.careDates(_careFrom, _careTo);
    setState(() => _dateError = problem);
    return problem == null;
  }

  Future<void> _publish() async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;

    final input = _buildInput();
    final problem = ListingValidators.input(input);
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final repository = ref.read(listingsRepositoryProvider);
      final saved = widget.isEditing
          ? await repository.update(
              ownerId: user.id,
              listingId: widget.listingId!,
              input: input,
            )
          : await repository.create(ownerId: user.id, input: input);

      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      _published = true;
      _addedFiles.clear();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditing ? 'Listing updated.' : 'Listing published.',
          ),
        ),
      );
      context.go(AppRoutes.listing(saved.id));
    } on ListingFailure catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Could not save the listing. Please try again.';
      });
    }
  }

  Future<void> _pickPhotos(MediaSource source) async {
    final remaining = AppConstants.maxPhotosPerListing - _photos.length;
    if (remaining <= 0) {
      _showMessage(
        'You already have ${AppConstants.maxPhotosPerListing} photos.',
      );
      return;
    }

    setState(() {
      _mediaBusy = true;
      _mediaStatus = source == MediaSource.camera
          ? 'Opening the camera…'
          : 'Preparing your photos…';
    });
    try {
      final service = _mediaService;
      final paths = await service.pickAndStorePhotos(
        source: source,
        limit: remaining,
      );
      if (!mounted) {
        unawaited(service.deleteFiles(paths));
        return;
      }
      if (paths.isEmpty) return;
      setState(() {
        for (final path in paths) {
          if (_photos.length >= AppConstants.maxPhotosPerListing) break;
          if (_photos.contains(path)) continue;
          _photos.add(path);
          _addedFiles.add(path);
        }
      });
    } on MediaFailure catch (error) {
      if (mounted) _showMessage(error.message);
    } catch (_) {
      if (mounted) {
        _showMessage('Could not add those photos. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _mediaBusy = false;
          _mediaStatus = null;
        });
      }
    }
  }

  Future<void> _pickVideo(MediaSource source) async {
    setState(() {
      _mediaBusy = true;
      _mediaStatus = source == MediaSource.camera
          ? 'Opening the camera…'
          : 'Preparing your clip…';
    });
    try {
      final service = _mediaService;
      final stored = await service.pickAndStoreVideo(source: source);
      if (stored == null) return;
      if (!mounted) {
        unawaited(
          service.deleteFiles([
            stored.path,
            if (stored.thumbnailPath.isNotEmpty) stored.thumbnailPath,
          ]),
        );
        return;
      }

      final previous = _video;
      if (previous != null && _addedFiles.contains(previous.path)) {
        _addedFiles.remove(previous.path);
        if (previous.thumbnailPath.isNotEmpty) {
          _addedFiles.remove(previous.thumbnailPath);
        }
        unawaited(
          service.deleteFiles([
            previous.path,
            if (previous.thumbnailPath.isNotEmpty) previous.thumbnailPath,
          ]),
        );
      }

      setState(() {
        _video = ListingVideo(
          path: stored.path,
          thumbnailPath: stored.thumbnailPath,
          duration: stored.duration,
          sizeBytes: stored.sizeBytes,
        );
        _addedFiles.add(stored.path);
        if (stored.thumbnailPath.isNotEmpty) {
          _addedFiles.add(stored.thumbnailPath);
        }
      });
    } on MediaFailure catch (error) {
      if (mounted) _showMessage(error.message);
    } catch (_) {
      if (mounted) _showMessage('Could not add that video. Please try again.');
    } finally {
      if (mounted) {
        setState(() {
          _mediaBusy = false;
          _mediaStatus = null;
        });
      }
    }
  }

  void _removePhoto(String path) {
    if (!_photos.contains(path)) return;
    setState(() => _photos.remove(path));
    if (_addedFiles.remove(path)) {
      unawaited(_mediaService.deleteFiles([path]));
    }
  }

  void _removeAllPhotos() {
    final removed = _photos.where((path) => _addedFiles.remove(path)).toList();
    setState(_photos.clear);
    if (removed.isNotEmpty) {
      unawaited(_mediaService.deleteFiles(removed));
    }
  }

  void _makeCover(int index) {
    if (index <= 0 || index >= _photos.length) return;
    setState(() {
      final path = _photos.removeAt(index);
      _photos.insert(0, path);
    });
  }

  void _reorderPhotos(int oldIndex, int newIndex) {
    setState(() {
      final path = _photos.removeAt(oldIndex);
      _photos.insert(newIndex, path);
    });
  }

  void _removeVideo() {
    final video = _video;
    if (video == null) return;
    final removed = <String>[
      if (_addedFiles.remove(video.path)) video.path,
      if (video.thumbnailPath.isNotEmpty &&
          _addedFiles.remove(video.thumbnailPath))
        video.thumbnailPath,
    ];
    setState(() => _video = null);
    if (removed.isNotEmpty) {
      unawaited(_mediaService.deleteFiles(removed));
    }
  }

  String _videoSummary() {
    final video = _video;
    if (video == null) return 'No video';
    final parts = [
      if (video.durationLabel != 'Video') video.durationLabel,
      if (video.sizeLabel.isNotEmpty) video.sizeLabel,
    ];
    return parts.isEmpty ? 'Clip added' : parts.join(' · ');
  }

  Future<void> _pickDate({required bool start}) async {
    final now = DateTime.now();
    final initial =
        (start ? _careFrom : _careTo) ?? now.add(Duration(days: start ? 3 : 7));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 1),
      lastDate: now.add(const Duration(days: 730)),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (start) {
        _careFrom = picked;
      } else {
        _careTo = picked;
      }
      _dateError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    Listing? editing;
    if (widget.isEditing) {
      final async = ref.watch(listingDetailProvider(widget.listingId!));
      if (async.hasValue) {
        editing = async.value;
        if (editing == null) {
          return _editorScaffold(
            body: AppEmptyState(
              icon: LucideIcons.tag,
              title: 'This listing is gone',
              message: 'It may have been deleted before you finished editing.',
              action: OutlinedButton(
                onPressed: _back,
                child: const Text('Go back'),
              ),
            ),
          );
        }
        if (!_prefilled) {
          _schedulePrefill(editing);
          return _editorScaffold(
            body: const Center(child: CircularProgressIndicator()),
          );
        }
      } else if (async.hasError) {
        return _editorScaffold(
          body: AppErrorState(
            message: 'Could not open this listing for editing.',
            onRetry: () =>
                ref.invalidate(listingDetailProvider(widget.listingId!)),
          ),
        );
      } else {
        return _editorScaffold(
          body: const Center(child: CircularProgressIndicator()),
        );
      }
    }

    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    if (user == null) return const SizedBox.shrink();

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) {
          setState(() => _step -= 1);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Back',
            onPressed: _back,
            icon: const Icon(LucideIcons.arrowLeft, size: 21),
          ),
          title: Text(widget.isEditing ? 'Edit listing' : 'Post a listing'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.lg),
              child: Center(
                child: Text(
                  'Step ${_step + 1} of ${_stepLabels.length}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              _StepBar(step: _step, labels: _stepLabels),
              Expanded(child: _stepBody(user)),
              _BottomBar(
                step: _step,
                saving: _saving,
                editing: widget.isEditing,
                onBack: _step == 0 ? null : _back,
                onContinue: _saving ? null : _continue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _editorScaffold({required Widget body}) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: _back,
          icon: const Icon(LucideIcons.arrowLeft, size: 21),
        ),
        title: Text(widget.isEditing ? 'Edit listing' : 'Post a listing'),
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _stepBody(AuthUser user) {
    return switch (_step) {
      0 => _detailsStep(),
      1 => _photosStep(),
      2 => _videoStep(),
      _ => _reviewStep(user),
    };
  }

  Widget _detailsStep() {
    final theme = Theme.of(context);
    return Form(
      key: _detailsKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.lg,
          AppSpacing.xl,
          AppSpacing.xxxl,
        ),
        children: [
          if (!widget.isEditing) ...[
            SegmentedButton<ListingKind>(
              segments: const [
                ButtonSegment(
                  value: ListingKind.sell,
                  label: Text('For sale'),
                  icon: Icon(LucideIcons.tag, size: 16),
                ),
                ButtonSegment(
                  value: ListingKind.care,
                  label: Text('Care request'),
                  icon: Icon(LucideIcons.heartHandshake, size: 16),
                ),
              ],
              selected: {_kind},
              onSelectionChanged: (selection) =>
                  setState(() => _kind = selection.first),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
          Text(
            _kind == ListingKind.sell
                ? 'Tell people about the animal'
                : 'Tell people what help you need',
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            _kind == ListingKind.sell
                ? 'A clear title and a few honest details go a long way.'
                : 'Dates, routine and payment are what a caretaker needs first.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          AppTextField(
            controller: _title,
            label: 'Title',
            hint: _kind == ListingKind.sell
                ? 'Biscuit, a gentle golden retriever pup'
                : 'Daily walks for Sheru',
            validator: ListingValidators.title,
            textCapitalization: TextCapitalization.sentences,
            fieldKey: const Key('listing-title'),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _species,
            label: 'Species',
            hint: 'Dog, cat, rabbit, bird…',
            validator: ListingValidators.species,
            textCapitalization: TextCapitalization.words,
            fieldKey: const Key('listing-species'),
          ),
          const SizedBox(height: AppSpacing.sm),
          _QuickPicks(
            values: const ['Dog', 'Cat', 'Rabbit', 'Bird'],
            onPick: (value) => setState(() => _species.text = value),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _breed,
            label: 'Breed',
            hint: 'Optional, e.g. Golden Retriever',
            validator: ListingValidators.breed,
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _age,
            label: 'Age in months',
            hint: 'Optional, e.g. 8',
            keyboardType: TextInputType.number,
            validator: ListingValidators.ageMonths,
            helperText: 'Leave blank if you are not sure.',
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Gender',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final gender in ListingGender.values)
                ChoiceChip(
                  label: Text(gender.label),
                  selected: _gender == gender,
                  onSelected: (_) => setState(() => _gender = gender),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _city,
            label: 'City',
            hint: 'Lahore',
            validator: ListingValidators.city,
            textCapitalization: TextCapitalization.words,
            fieldKey: const Key('listing-city'),
          ),
          const SizedBox(height: AppSpacing.sm),
          _QuickPicks(
            values: const ['Lahore', 'Karachi', 'Islamabad', 'Rawalpindi'],
            onPick: (value) => setState(() => _city.text = value),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _description,
            label: 'Description',
            hint: _kind == ListingKind.sell
                ? 'Temperament, health, what is included…'
                : 'What the animal needs, and what you will provide…',
            validator: ListingValidators.description,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 5,
            fieldKey: const Key('listing-description'),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (_kind == ListingKind.sell)
            AppTextField(
              controller: _price,
              label: 'Price',
              hint: '45000',
              prefixText: 'PKR ',
              keyboardType: TextInputType.number,
              validator: (value) =>
                  ListingValidators.price(value, required: true),
              fieldKey: const Key('listing-price'),
            )
          else
            ..._careFields(theme),
        ],
      ),
    );
  }

  List<Widget> _careFields(ThemeData theme) {
    return [
      const AppRule(label: 'Care arrangements'),
      const SizedBox(height: AppSpacing.lg),
      Text(
        'Dates',
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _pickDate(start: true),
              icon: const Icon(LucideIcons.calendarDays, size: 17),
              label: Text(
                _careFrom == null
                    ? 'Start date'
                    : DateFormat('d MMM yyyy').format(_careFrom!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 50)),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _pickDate(start: false),
              icon: const Icon(LucideIcons.calendarCheck, size: 17),
              label: Text(
                _careTo == null
                    ? 'End date'
                    : DateFormat('d MMM yyyy').format(_careTo!),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 50)),
            ),
          ),
        ],
      ),
      if (_dateError != null) ...[
        const SizedBox(height: AppSpacing.sm),
        FormErrorBanner(message: _dateError!),
      ],
      const SizedBox(height: AppSpacing.lg),
      AppTextField(
        controller: _routine,
        label: 'Feeding & routine',
        hint: 'Feeding times, walks, sleep…',
        validator: ListingValidators.careRoutine,
        textCapitalization: TextCapitalization.sentences,
        maxLines: 4,
      ),
      const SizedBox(height: AppSpacing.lg),
      AppTextField(
        controller: _medication,
        label: 'Medication & health',
        hint: 'Any medicine, allergies or vet notes (optional)',
        validator: ListingValidators.medicationNotes,
        textCapitalization: TextCapitalization.sentences,
        maxLines: 3,
      ),
      const SizedBox(height: AppSpacing.lg),
      AppTextField(
        controller: _behaviour,
        label: 'Behaviour notes',
        hint: 'Temperament, fears, how they meet new people (optional)',
        validator: ListingValidators.behaviourNotes,
        textCapitalization: TextCapitalization.sentences,
        maxLines: 3,
      ),
      const SizedBox(height: AppSpacing.lg),
      SwitchListTile(
        value: _isFree,
        onChanged: (value) => setState(() => _isFree = value),
        contentPadding: EdgeInsets.zero,
        title: const Text('Offer care for free'),
        subtitle: const Text('Turn this on if no payment is expected.'),
      ),
      if (!_isFree) ...[
        const SizedBox(height: AppSpacing.sm),
        AppTextField(
          controller: _payment,
          label: 'Payment offered',
          hint: '4000',
          prefixText: 'PKR ',
          keyboardType: TextInputType.number,
          validator: (value) => ListingValidators.price(value, required: true),
        ),
      ],
    ];
  }

  Widget _photosStep() {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxxl,
      ),
      children: [
        const AppNote(
          icon: LucideIcons.camera,
          title: 'Add 1–5 real photos',
          message:
              'Take a new photo or choose from your gallery. Pawspot resizes '
              'and compresses each one on this device — nothing is uploaded.',
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                key: const Key('photo-camera'),
                onPressed: _mediaBusy
                    ? null
                    : () => _pickPhotos(MediaSource.camera),
                icon: const Icon(LucideIcons.camera, size: 18),
                label: const Text('Camera'),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                key: const Key('photo-gallery'),
                onPressed: _mediaBusy
                    ? null
                    : () => _pickPhotos(MediaSource.gallery),
                icon: const Icon(LucideIcons.images, size: 18),
                label: const Text('Gallery'),
              ),
            ),
          ],
        ),
        if (_mediaBusy) ...[
          const SizedBox(height: AppSpacing.md),
          LinearProgressIndicator(
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          if (_mediaStatus != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              _mediaStatus!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Text(
              '${_photos.length} of ${AppConstants.maxPhotosPerListing} photos',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Spacer(),
            if (_photos.isNotEmpty)
              TextButton(
                onPressed: _mediaBusy ? null : _removeAllPhotos,
                child: const Text('Remove all'),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (_photos.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: AppRadius.card,
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Column(
              children: [
                Icon(
                  LucideIcons.imagePlus,
                  size: 30,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text('No photos yet', style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Add at least one clear photo of the animal.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: _photos.length,
            onReorderItem: _reorderPhotos,
            itemBuilder: (context, index) => _photoTile(index, _photos[index]),
          ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'The first photo is the cover. Drag the handle to reorder, or tap the '
          'star to make a photo the cover.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _photoTile(int index, String path) {
    final theme = Theme.of(context);
    final isCover = index == 0;
    return Container(
      key: ValueKey(path),
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: isCover
              ? theme.colorScheme.primary
              : theme.colorScheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          AppImage(
            path: path,
            width: 72,
            height: 72,
            cacheWidth: 220,
            fallbackSize: 20,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCover ? 'Cover photo' : 'Photo ${index + 1}',
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  isCover ? 'Shown first in the feed' : 'Drag to reorder',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (!isCover)
            IconButton(
              tooltip: 'Make cover photo',
              onPressed: _mediaBusy ? null : () => _makeCover(index),
              icon: const Icon(LucideIcons.star, size: 18),
            ),
          IconButton(
            tooltip: 'Remove photo',
            onPressed: _mediaBusy ? null : () => _removePhoto(path),
            icon: const Icon(LucideIcons.trash2, size: 18),
          ),
          ReorderableDragStartListener(
            index: index,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Icon(LucideIcons.gripVertical, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _videoStep() {
    final theme = Theme.of(context);
    final video = _video;
    final supportsProcessing = _mediaService.supportsVideoProcessing;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxxl,
      ),
      children: [
        const AppNote(
          icon: LucideIcons.video,
          title: 'A short clip, if you like',
          message:
              'One video per listing, up to 20 seconds and about 25 MB. It is '
              'compressed to 720p on this device. Listings work without one.',
        ),
        const SizedBox(height: AppSpacing.lg),
        if (video == null)
          Container(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: AppRadius.card,
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.surface,
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                  ),
                  child: Icon(
                    LucideIcons.video,
                    size: 26,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('No video yet', style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Record a short clip or choose one from your gallery.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('video-camera'),
                        onPressed: _mediaBusy
                            ? null
                            : () => _pickVideo(MediaSource.camera),
                        icon: const Icon(LucideIcons.video, size: 18),
                        label: const Text('Record'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('video-gallery'),
                        onPressed: _mediaBusy
                            ? null
                            : () => _pickVideo(MediaSource.gallery),
                        icon: const Icon(LucideIcons.images, size: 18),
                        label: const Text('Gallery'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: AppRadius.card,
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    AppImage(
                      path: video.hasThumbnail ? video.thumbnailPath : null,
                      width: 96,
                      height: 96,
                      cacheWidth: 280,
                      fallbackIcon: LucideIcons.video,
                      fallbackSize: 24,
                    ),
                    if (video.duration > Duration.zero)
                      Positioned(
                        right: AppSpacing.xs,
                        bottom: AppSpacing.xs,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs + 2,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.72),
                            borderRadius: AppRadius.pillBorder,
                          ),
                          child: Text(
                            video.durationLabel,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Clip added', style: theme.textTheme.titleSmall),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        _videoSummary(),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'You can replace or remove it before publishing.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: const Key('video-remove'),
                  tooltip: 'Remove video',
                  onPressed: _mediaBusy ? null : _removeVideo,
                  icon: const Icon(LucideIcons.trash2, size: 18),
                ),
              ],
            ),
          ),
        if (_mediaBusy) ...[
          const SizedBox(height: AppSpacing.md),
          LinearProgressIndicator(
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          if (_mediaStatus != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              _mediaStatus!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
        if (!supportsProcessing) ...[
          const SizedBox(height: AppSpacing.lg),
          const AppNote(
            icon: LucideIcons.monitorPlay,
            title: 'Browser preview',
            message:
                'Compression and duration checks run in the mobile app. In the '
                'Chrome preview a clip is added as-is so the flow stays usable.',
          ),
        ],
      ],
    );
  }

  Widget _reviewStep(AuthUser user) {
    final theme = Theme.of(context);
    final input = _buildInput();
    final preview = _preview(user);
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxxl,
      ),
      children: [
        Text('One last look', style: theme.textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.xs),
        Text(
          widget.isEditing
              ? 'Save changes when everything reads right.'
              : 'This is what people nearby will see.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: SizedBox(
            width: 320,
            child: ListingCard(listing: preview, showOwner: false, onTap: null),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _ReviewCard(
          children: [
            _ReviewRow(label: 'Type', value: _kind.label),
            _ReviewRow(
              label: 'Animal',
              value: [
                input.species.trim(),
                if (input.breed.trim().isNotEmpty) input.breed.trim(),
              ].join(' · '),
            ),
            _ReviewRow(label: 'Age', value: preview.ageLabel),
            _ReviewRow(label: 'Gender', value: _gender.label),
            _ReviewRow(label: 'City', value: input.city.trim()),
            if (_kind == ListingKind.sell)
              _ReviewRow(label: 'Price', value: preview.priceLabel)
            else ...[
              _ReviewRow(label: 'Dates', value: preview.careDateLabel),
              _ReviewRow(
                label: 'Payment',
                value: _isFree ? 'Free' : preview.priceLabel,
              ),
            ],
            _ReviewRow(
              label: 'Photos',
              value: _photos.isEmpty
                  ? 'No photos'
                  : '${_photos.length} selected',
            ),
            _ReviewRow(label: 'Video', value: _videoSummary()),
          ],
        ),
        if ((input.description).trim().isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text('Description', style: theme.textTheme.labelMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            input.description.trim(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.lg),
          FormErrorBanner(message: _error!),
        ],
      ],
    );
  }
}

class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.labels});

  final int step;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.xs,
        AppSpacing.xl,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                labels[step],
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${step + 1}/${labels.length}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: (step + 1) / labels.length,
              minHeight: 4,
              backgroundColor: theme.colorScheme.surfaceContainerHigh,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.step,
    required this.saving,
    required this.editing,
    required this.onBack,
    required this.onContinue,
  });

  final int step;
  final bool saving;
  final bool editing;
  final VoidCallback? onBack;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = step == 3
        ? saving
              ? 'Saving…'
              : editing
              ? 'Save changes'
              : 'Publish listing'
        : 'Continue';
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          if (onBack != null) ...[
            Expanded(
              child: OutlinedButton(
                onPressed: saving ? null : onBack,
                child: const Text('Back'),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            flex: 2,
            child: FilledButton(
              key: const Key('listing-continue'),
              onPressed: onContinue,
              child: Text(label),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(children: children),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs + 1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickPicks extends StatelessWidget {
  const _QuickPicks({required this.values, required this.onPick});

  final List<String> values;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        for (final value in values)
          ActionChip(label: Text(value), onPressed: () => onPick(value)),
      ],
    );
  }
}
