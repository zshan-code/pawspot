import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../../chat/presentation/controllers/chat_providers.dart';
import '../../domain/listing.dart';
import '../../domain/listings_repository.dart';
import '../controllers/listing_providers.dart';
import '../widgets/care_offer_sheet.dart';
import '../widgets/favorite_button.dart';
import '../widgets/listing_card.dart';
import '../widgets/listing_photo_gallery.dart';
import '../widgets/listing_video_player.dart';

class ListingDetailScreen extends ConsumerWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final int listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(listingDetailProvider(listingId));
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    final listing = async.value;
    final isOwner = listing != null && listing.ownerId == user?.id;

    return Scaffold(
      body: async.when(
        loading: () => const _DetailState(
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, _) => _DetailState(
          child: AppErrorState(
            message: 'This listing could not be read from the local database.',
            onRetry: () => ref.invalidate(listingDetailProvider(listingId)),
          ),
        ),
        data: (listing) {
          if (listing == null) {
            return _DetailState(
              child: AppEmptyState(
                icon: LucideIcons.tag,
                title: 'This listing is gone',
                message: 'It may have been removed by its owner. The rest of the neighbourhood is still here.',
                action: OutlinedButton.icon(
                  onPressed: () => context.go(AppRoutes.home),
                  icon: const Icon(LucideIcons.house, size: 18),
                  label: const Text('Back to Home'),
                ),
              ),
            );
          }
          return _DetailBody(
            listing: listing,
            isOwner: isOwner,
            userId: user?.id,
          );
        },
      ),
      bottomNavigationBar: listing == null
          ? null
          : _DetailActions(
              listing: listing,
              isOwner: isOwner,
              userId: user?.id,
            ),
    );
  }
}

class _DetailState extends StatelessWidget {
  const _DetailState({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: IconButton(
                tooltip: 'Back',
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.home);
                  }
                },
                icon: const Icon(LucideIcons.arrowLeft, size: 21),
              ),
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _DetailBody extends ConsumerStatefulWidget {
  const _DetailBody({
    required this.listing,
    required this.isOwner,
    this.userId,
  });

  final Listing listing;
  final bool isOwner;
  final int? userId;

  @override
  ConsumerState<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends ConsumerState<_DetailBody> {
  final GlobalKey<ListingVideoPlayerState> _videoKey = GlobalKey();

  void _checkVideoVisibility() {
    final videoContext = _videoKey.currentContext;
    if (videoContext == null) return;
    final box = videoContext.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final bottom = top + box.size.height;
    final viewport = MediaQuery.sizeOf(context).height;
    if (bottom < 0 || top > viewport) {
      _videoKey.currentState?.pause();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final listing = widget.listing;
    final isOwner = widget.isOwner;
    return NotificationListener<ScrollNotification>(
      onNotification: (_) {
        _checkVideoVisibility();
        return false;
      },
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 340,
            backgroundColor: theme.colorScheme.surface,
            leading: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: _RoundIconButton(
                tooltip: 'Back',
                icon: LucideIcons.arrowLeft,
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.home);
                  }
                },
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.lg),
                child: ListingFavoriteButton(listingId: listing.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ListingPhotoGallery(
                listingId: listing.id,
                paths: listing.photoPaths,
                coverPath: listing.coverPath,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.xl,
                    AppSpacing.xl,
                    AppSpacing.huge + AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ListingKindBadge(kind: listing.kind),
                          if (listing.isSold || listing.isCare) ...[
                            const SizedBox(width: AppSpacing.sm),
                            ListingStatusBadge(listing: listing),
                          ],
                          const Spacer(),
                          Text(
                            listing.priceLabel,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(listing.title, style: theme.textTheme.displaySmall),
                      const SizedBox(height: AppSpacing.md),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          _Fact(
                            icon: LucideIcons.pawPrint,
                            label: listing.breed.isEmpty
                                ? listing.species
                                : '${listing.species} · ${listing.breed}',
                          ),
                          _Fact(
                            icon: LucideIcons.calendarDays,
                            label: listing.ageLabel,
                          ),
                          _Fact(
                            icon: LucideIcons.venusAndMars,
                            label: listing.genderLabel,
                          ),
                          _Fact(icon: LucideIcons.mapPin, label: listing.city),
                          if (listing.isCare) ...[
                            _Fact(
                              icon: LucideIcons.calendarRange,
                              label: listing.careDurationLabel,
                            ),
                            _Fact(
                              icon: LucideIcons.wallet,
                              label: listing.carePaymentLabel,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      _OwnerCard(listing: listing, isOwner: isOwner),
                      if (listing.video case final video?) ...[
                        const SizedBox(height: AppSpacing.xl),
                        const AppEyebrow('Video'),
                        const SizedBox(height: AppSpacing.sm),
                        ListingVideoPlayer(key: _videoKey, video: video),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      const AppEyebrow('About'),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        listing.description,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      if (listing.isCare) ...[
                        const SizedBox(height: AppSpacing.xl),
                        _CareCard(listing: listing, isOwner: isOwner),
                        const SizedBox(height: AppSpacing.xl),
                        _CareOffersSection(
                          listing: listing,
                          isOwner: isOwner,
                          userId: widget.userId,
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        _postedLabel(listing.createdAt),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _postedLabel(DateTime createdAt) {
    final days = DateTime.now().difference(createdAt).inDays;
    if (days <= 0) return 'Posted today';
    if (days == 1) return 'Posted yesterday';
    return 'Posted ${DateFormat('d MMM').format(createdAt)}';
  }
}

class _OwnerCard extends StatelessWidget {
  const _OwnerCard({required this.listing, required this.isOwner});

  final Listing listing;
  final bool isOwner;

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
      child: Row(
        children: [
          AppAvatar(initials: _initials(listing.ownerName), size: 46),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(listing.ownerName, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  isOwner ? 'This is your listing' : 'Posted by a neighbour',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (isOwner)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: AppRadius.pillBorder,
              ),
              child: Text(
                'Yours',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  static String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}

class _CareCard extends ConsumerWidget {
  const _CareCard({required this.listing, required this.isOwner});

  final Listing listing;
  final bool isOwner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    final offers = ref.watch(careOffersProvider(listing.id)).value ?? const [];
    CareOffer? accepted;
    for (final offer in offers) {
      if (offer.isAccepted) {
        accepted = offer;
        break;
      }
    }
    final canSeeContact =
        isOwner || (accepted != null && accepted.caretakerId == user?.id);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.45),
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Care details', style: theme.textTheme.titleSmall),
              ),
              _PaymentPill(listing: listing),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _CareLine(
            icon: LucideIcons.calendarRange,
            label: '${listing.careDateLabel} · ${listing.careDurationLabel}',
          ),
          const SizedBox(height: AppSpacing.sm),
          _CareLine(
            icon: LucideIcons.userRound,
            label: isOwner ? 'Your request' : 'Owner: ${listing.ownerName}',
          ),
          if ((listing.careRoutine ?? '').isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            _CareNote(
              icon: LucideIcons.utensils,
              title: 'Feeding & routine',
              body: listing.careRoutine!,
            ),
          ],
          if ((listing.medicationNotes ?? '').isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _CareNote(
              icon: LucideIcons.pill,
              title: 'Medication & health',
              body: listing.medicationNotes!,
            ),
          ],
          if ((listing.behaviourNotes ?? '').isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _CareNote(
              icon: LucideIcons.brain,
              title: 'Behaviour',
              body: listing.behaviourNotes!,
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          Divider(color: theme.colorScheme.outlineVariant),
          const SizedBox(height: AppSpacing.sm),
          if (canSeeContact) ...[
            _CareLine(
              icon: LucideIcons.phone,
              label: 'Emergency contact · ${listing.ownerPhone}',
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              isOwner
                  ? 'Shared only with the caretaker whose offer you accept.'
                  : 'Keep this number handy for the care dates.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ] else
            Row(
              children: [
                Icon(
                  LucideIcons.lock,
                  size: 16,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Emergency contact is shared with the accepted caretaker.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _PaymentPill extends StatelessWidget {
  const _PaymentPill({required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final free = listing.isFree;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs + 1,
      ),
      decoration: BoxDecoration(
        color: free
            ? theme.colorScheme.secondaryContainer
            : theme.colorScheme.primaryContainer,
        borderRadius: AppRadius.pillBorder,
      ),
      child: Text(
        listing.carePaymentLabel,
        style: theme.textTheme.labelSmall?.copyWith(
          color: free
              ? theme.colorScheme.onSecondaryContainer
              : theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CareNote extends StatelessWidget {
  const _CareNote({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            icon,
            size: 16,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.labelMedium),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                body,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CareOffersSection extends ConsumerStatefulWidget {
  const _CareOffersSection({
    required this.listing,
    required this.isOwner,
    required this.userId,
  });

  final Listing listing;
  final bool isOwner;
  final int? userId;

  @override
  ConsumerState<_CareOffersSection> createState() => _CareOffersSectionState();
}

class _CareOffersSectionState extends ConsumerState<_CareOffersSection> {
  final Set<int> _busy = {};

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
      if (!mounted) return;
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  Future<void> _offer() async {
    final user = widget.userId;
    if (user == null) return;
    final input = await showCareOfferSheet(context);
    if (input == null || !mounted) return;
    await _run(
      () => ref
          .read(listingsRepositoryProvider)
          .submitOffer(
            listingId: widget.listing.id,
            caretakerId: user,
            input: input,
          ),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Offer sent.')));
  }

  Future<void> _accept(CareOffer offer) async {
    final user = widget.userId;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Accept this offer?'),
        content: Text(
          '${offer.caretakerName} will be assigned to this request and every '
          'other pending offer will be declined.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not yet'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Accept'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy.add(offer.id));
    await _run(
      () => ref
          .read(listingsRepositoryProvider)
          .acceptOffer(ownerId: user, offerId: offer.id),
    );
    if (!mounted) return;
    setState(() => _busy.remove(offer.id));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Offer accepted.')));
  }

  Future<void> _decline(CareOffer offer) async {
    final user = widget.userId;
    if (user == null) return;
    setState(() => _busy.add(offer.id));
    await _run(
      () => ref
          .read(listingsRepositoryProvider)
          .declineOffer(ownerId: user, offerId: offer.id),
    );
    if (!mounted) return;
    setState(() => _busy.remove(offer.id));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Offer declined.')));
  }

  Future<void> _openChat(CareOffer offer) async {
    final user = widget.userId;
    if (user == null) return;
    try {
      final conversationId = await ref
          .read(chatRepositoryProvider)
          .openConversation(
            listingId: widget.listing.id,
            userId: user,
            otherUserId: widget.isOwner ? offer.caretakerId : null,
          );
      if (!mounted) return;
      context.push(AppRoutes.chat(conversationId));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final listing = widget.listing;
    final async = ref.watch(careOffersProvider(listing.id));
    final user = widget.userId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.isOwner ? 'Offers' : 'Your offer',
                style: theme.textTheme.titleMedium,
              ),
            ),
            if (widget.isOwner && async.hasValue)
              Text(
                '${async.value!.length}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        if (!widget.isOwner) ...[
          if (async.isLoading)
            const SkeletonList(rows: 2)
          else if (async.value case final offers?) ...[
            if (offers.isEmpty)
              _CaretakerOfferCta(
                listing: listing,
                onOffer: listing.isCareOpen && user != null ? _offer : null,
              )
            else
              for (final offer in offers)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _OfferTile(
                    offer: offer,
                    isOwner: false,
                    onAccept: null,
                    onDecline: null,
                    onMessage: offer.isAccepted ? () => _openChat(offer) : null,
                  ),
                ),
          ] else
            _OffersError(
              onRetry: () => ref.invalidate(careOffersProvider(listing.id)),
            ),
        ] else if (async.isLoading)
          const SkeletonList(rows: 2)
        else if (async.value case final offers?) ...[
          if (offers.isEmpty)
            AppNote(
              icon: LucideIcons.handHeart,
              title: 'No offers yet',
              message: listing.isCareOpen
                  ? 'Caretakers nearby will see this request in the Care feed.'
                  : 'This request is no longer open for offers.',
            )
          else
            for (final offer in offers)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: _OfferTile(
                  offer: offer,
                  isOwner: true,
                  busy: _busy.contains(offer.id),
                  onAccept: offer.isPending && listing.isCareOpen
                      ? () => _accept(offer)
                      : null,
                  onDecline: offer.isPending && listing.isCareOpen
                      ? () => _decline(offer)
                      : null,
                  onMessage: offer.isAccepted ? () => _openChat(offer) : null,
                ),
              ),
        ] else
          _OffersError(
            onRetry: () => ref.invalidate(careOffersProvider(listing.id)),
          ),
      ],
    );
  }
}

class _CaretakerOfferCta extends StatelessWidget {
  const _CaretakerOfferCta({required this.listing, this.onOffer});

  final Listing listing;
  final VoidCallback? onOffer;

  @override
  Widget build(BuildContext context) {
    if (!listing.isCareOpen) {
      return const AppNote(
        icon: LucideIcons.lock,
        title: 'Offers closed',
        message: 'This request is no longer open for new offers.',
      );
    }
    return AppNote(
      icon: LucideIcons.handHeart,
      title: 'Can you help?',
      message:
          'Send a short offer with your experience and availability. The '
          'owner only sees your phone number if they accept.',
      trailing: onOffer == null
          ? null
          : FilledButton(
              key: const Key('care-offer-cta'),
              onPressed: onOffer,
              child: const Text('Offer'),
            ),
    );
  }
}

class _OffersError extends StatelessWidget {
  const _OffersError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(
          LucideIcons.circleAlert,
          size: 17,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            'Offers could not be read.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        TextButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    );
  }
}

class _OfferTile extends StatelessWidget {
  const _OfferTile({
    required this.offer,
    required this.isOwner,
    this.onAccept,
    this.onDecline,
    this.onMessage,
    this.busy = false,
  });

  final CareOffer offer;
  final bool isOwner;
  final VoidCallback? onAccept;
  final VoidCallback? onDecline;
  final VoidCallback? onMessage;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final created = DateFormat('d MMM, h:mm a').format(offer.createdAt);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _OfferAvatar(
                name: offer.caretakerName,
                path: offer.caretakerAvatarPath,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isOwner ? offer.caretakerName : 'You',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${offer.experience.label} · ${offer.availability}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _OfferStatusChip(status: offer.status),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(offer.message, style: theme.textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Icon(
                LucideIcons.wallet,
                size: 14,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                offer.priceLabel,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                created,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          if (onAccept != null || onDecline != null || onMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                if (onDecline != null)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: busy ? null : onDecline,
                      child: const Text('Decline'),
                    ),
                  ),
                if (onDecline != null && onAccept != null)
                  const SizedBox(width: AppSpacing.sm),
                if (onAccept != null)
                  Expanded(
                    child: FilledButton(
                      onPressed: busy ? null : onAccept,
                      child: busy
                          ? const SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Accept'),
                    ),
                  ),
                if (onMessage != null)
                  Expanded(
                    child: OutlinedButton.icon(
                      key: Key('offer-message-${offer.id}'),
                      onPressed: onMessage,
                      icon: const Icon(LucideIcons.messageCircle, size: 16),
                      label: Text(
                        isOwner ? 'Message caretaker' : 'Message owner',
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _OfferAvatar extends StatelessWidget {
  const _OfferAvatar({required this.name, this.path});

  final String name;
  final String? path;

  @override
  Widget build(BuildContext context) {
    return AppAvatar(initials: _initials(name), imagePath: path, size: 42);
  }

  static String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}

class _OfferStatusChip extends StatelessWidget {
  const _OfferStatusChip({required this.status});

  final CareOfferStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (background, foreground) = switch (status) {
      CareOfferStatus.pending => (
        theme.colorScheme.secondaryContainer,
        theme.colorScheme.onSecondaryContainer,
      ),
      CareOfferStatus.accepted => (
        theme.colorScheme.primaryContainer,
        theme.colorScheme.onPrimaryContainer,
      ),
      CareOfferStatus.declined => (
        theme.colorScheme.errorContainer,
        theme.colorScheme.onErrorContainer,
      ),
      CareOfferStatus.withdrawn => (
        theme.colorScheme.surfaceContainerHighest,
        theme.colorScheme.onSurfaceVariant,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 1,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillBorder,
      ),
      child: Text(
        status.label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CareLine extends StatelessWidget {
  const _CareLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.pillBorder,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: AppSpacing.xs + 2),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.92),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      icon: Icon(icon, size: 20),
    );
  }
}

class _DetailActions extends ConsumerWidget {
  const _DetailActions({
    required this.listing,
    required this.isOwner,
    this.userId,
  });

  final Listing listing;
  final bool isOwner;
  final int? userId;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final isCare = listing.isCare;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          isCare ? 'Cancel this care request?' : 'Delete this listing?',
        ),
        content: Text(
          isCare
              ? 'It leaves the Care feed and every offer on it is removed. '
                    'This cannot be undone.'
              : 'It disappears from the feed and from anyone who saved it. '
                    'This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(isCare ? 'Cancel request' : 'Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      await ref
          .read(listingsRepositoryProvider)
          .delete(ownerId: user.id, listingId: listing.id);
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Listing deleted.')));
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(AppRoutes.home);
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete the listing.')),
      );
    }
  }

  Future<void> _markSold(BuildContext context, WidgetRef ref) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mark as sold?'),
        content: const Text(
          'It leaves the Sell feed for everyone and keeps a Sold badge in My '
          'listings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not yet'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Mark sold'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await _runStatus(
      context,
      ref,
      () => ref
          .read(listingsRepositoryProvider)
          .markSold(ownerId: user.id, listingId: listing.id),
      success: 'Listing marked as sold.',
      failure: 'Could not update this listing.',
    );
  }

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    await _runStatus(
      context,
      ref,
      () => ref
          .read(listingsRepositoryProvider)
          .setCareStatus(
            ownerId: user.id,
            listingId: listing.id,
            status: CareStatus.completed,
          ),
      success: 'Care marked completed.',
      failure: 'Could not complete this request.',
    );
  }

  Future<void> _runStatus(
    BuildContext context,
    WidgetRef ref,
    Future<void> Function() action, {
    required String success,
    required String failure,
  }) async {
    try {
      await action();
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(success)));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(error is ListingFailure ? error.message : failure),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  Future<void> _offer(BuildContext context, WidgetRef ref) async {
    final user = userId;
    if (user == null) return;
    final input = await showCareOfferSheet(context);
    if (input == null || !context.mounted) return;
    try {
      await ref
          .read(listingsRepositoryProvider)
          .submitOffer(listingId: listing.id, caretakerId: user, input: input);
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Offer sent.')));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$error'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _openChat(BuildContext context, WidgetRef ref) async {
    final user = userId;
    if (user == null) return;
    try {
      final conversationId = await ref
          .read(chatRepositoryProvider)
          .openConversation(listingId: listing.id, userId: user);
      if (!context.mounted) return;
      context.push(AppRoutes.chat(conversationId));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final offers = listing.isCare
        ? ref.watch(careOffersProvider(listing.id)).value
        : null;
    final hasOwnOffer =
        offers?.any((offer) => offer.caretakerId == userId) ?? false;

    _OwnerPrimary? primary;
    if (isOwner) {
      if (listing.isSell && !listing.isSold) {
        primary = _OwnerPrimary(
          label: 'Mark as sold',
          icon: LucideIcons.badgeCheck,
          onPressed: () => _markSold(context, ref),
        );
      } else if (listing.isCareAssigned) {
        primary = _OwnerPrimary(
          label: 'Mark completed',
          icon: LucideIcons.circleCheck,
          onPressed: () => _complete(context, ref),
        );
      }
    }

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        child: Row(
          children: isOwner
              ? [
                  SizedBox(
                    height: 52,
                    width: 52,
                    child: IconButton.outlined(
                      tooltip: listing.isCare
                          ? 'Cancel request'
                          : 'Delete listing',
                      onPressed: () => _delete(context, ref),
                      icon: Icon(
                        listing.isCare ? LucideIcons.x : LucideIcons.trash2,
                        size: 19,
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push(
                        '${AppRoutes.createListing}?edit=${listing.id}',
                      ),
                      icon: const Icon(LucideIcons.pencil, size: 18),
                      label: const Text('Edit'),
                    ),
                  ),
                  if (primary != null) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: primary.onPressed,
                        icon: Icon(primary.icon, size: 18),
                        label: Text(primary.label),
                      ),
                    ),
                  ],
                ]
              : [
                  ListingFavoriteAction(listingId: listing.id),
                  const SizedBox(width: AppSpacing.sm),
                  if (listing.isCare &&
                      listing.isCareOpen &&
                      !hasOwnOffer &&
                      userId != null)
                    Expanded(
                      child: FilledButton.icon(
                        key: const Key('care-offer-action'),
                        onPressed: () => _offer(context, ref),
                        icon: const Icon(LucideIcons.handHeart, size: 18),
                        label: const Text('Offer to help'),
                      ),
                    )
                  else
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _openChat(context, ref),
                        icon: const Icon(LucideIcons.messageCircle, size: 18),
                        label: const Text('Message owner'),
                      ),
                    ),
                ],
        ),
      ),
    );
  }
}

class _OwnerPrimary {
  const _OwnerPrimary({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
}
