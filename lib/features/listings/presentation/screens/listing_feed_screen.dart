import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../auth/domain/auth_user.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../domain/listing.dart';
import '../controllers/listing_providers.dart';
import '../widgets/favorite_button.dart';
import '../widgets/listing_card.dart';
import '../widgets/listing_filter_sheet.dart';

enum ListingFeedMode { home, sell, care }

extension ListingFeedModeX on ListingFeedMode {
  ListingKind? get kind => switch (this) {
    ListingFeedMode.home => null,
    ListingFeedMode.sell => ListingKind.sell,
    ListingFeedMode.care => ListingKind.care,
  };

  String get title => switch (this) {
    ListingFeedMode.home => 'Home',
    ListingFeedMode.sell => 'For sale',
    ListingFeedMode.care => 'Care',
  };

  String get subtitle => switch (this) {
    ListingFeedMode.home => 'Animals, cared for nearby',
    ListingFeedMode.sell => 'Animals looking for a home',
    ListingFeedMode.care => 'Help someone nearby',
  };

  String get heroTitle => switch (this) {
    ListingFeedMode.home => 'Find your next companion.',
    ListingFeedMode.sell => 'A good home starts here.',
    ListingFeedMode.care => 'Lend a hand, close to home.',
  };

  String get heroBody => switch (this) {
    ListingFeedMode.home =>
      'Browse animals for sale and care requests from people in your city.',
    ListingFeedMode.sell =>
      'Every animal here is posted by someone nearby. Filter by species, city, age or price.',
    ListingFeedMode.care =>
      'Feeding, walks and medicine. See who needs help and how long for.',
  };

  IconData get emptyIcon => switch (this) {
    ListingFeedMode.home => LucideIcons.house,
    ListingFeedMode.sell => LucideIcons.tag,
    ListingFeedMode.care => LucideIcons.heartHandshake,
  };

  String get emptyTitle => switch (this) {
    ListingFeedMode.home => 'The neighbourhood is quiet',
    ListingFeedMode.sell => 'No animals for sale yet',
    ListingFeedMode.care => 'No care requests yet',
  };

  String get emptyMessage => switch (this) {
    ListingFeedMode.home =>
      'Sale and care listings will show up here as people post them.',
    ListingFeedMode.sell =>
      'Be the first to post an animal, or check back after a new listing is added.',
    ListingFeedMode.care =>
      'When someone needs a sitter or a walk, their request will appear here.',
  };

  String? get postLabel => switch (this) {
    ListingFeedMode.home => null,
    ListingFeedMode.sell => 'Post a listing',
    ListingFeedMode.care => 'Ask for care',
  };

  String? get postRoute => switch (this) {
    ListingFeedMode.home => null,
    ListingFeedMode.sell =>
      '${AppRoutes.createListing}?kind=${ListingKind.sell.dbValue}',
    ListingFeedMode.care =>
      '${AppRoutes.createListing}?kind=${ListingKind.care.dbValue}',
  };

  bool get isHome => this == ListingFeedMode.home;
}

class ListingFeedScreen extends ConsumerStatefulWidget {
  const ListingFeedScreen({super.key, required this.mode});

  final ListingFeedMode mode;

  @override
  ConsumerState<ListingFeedScreen> createState() => _ListingFeedScreenState();
}

class _ListingFeedScreenState extends ConsumerState<ListingFeedScreen> {
  final TextEditingController _search = TextEditingController();
  final ScrollController _scroll = ScrollController();
  Timer? _debounce;
  ListingFilter _filter = const ListingFilter();

  ListingKind? get _kind => widget.mode.kind;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients || _scroll.position.extentAfter > 520) return;
    final data = ref.read(feedProvider(_kind)).value;
    if (data == null || !data.hasMore || data.loadingMore) return;
    unawaited(
      ref
          .read(feedProvider(_kind).notifier)
          .loadMore()
          .catchError((Object _) {
            if (mounted) _showMessage('Could not load more listings.');
          }),
    );
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      _applyFilter(_filter.copyWith(search: _search.text.trim()));
    });
  }

  void _applyFilter(ListingFilter filter) {
    if (filter == _filter) return;
    setState(() => _filter = filter);
    unawaited(ref.read(feedProvider(_kind).notifier).setFilter(filter));
  }

  Future<void> _openFilters() async {
    final options =
        ref.read(listingFilterOptionsProvider).value ??
        const ListingFilterOptions(
          species: ['Dog', 'Cat', 'Rabbit', 'Bird'],
          cities: ['Lahore', 'Karachi', 'Islamabad', 'Rawalpindi'],
        );
    final result = await showModalBottomSheet<ListingFilter>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => ListingFilterSheet(
        initial: _filter,
        options: options,
        kind: _kind,
      ),
    );
    if (result == null || !mounted) return;
    _applyFilter(result);
  }

  Future<void> _refresh() => ref.read(feedProvider(_kind).notifier).refresh();

  void _clearFilters() {
    _applyFilter(_filter.clearFilters());
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final asyncFeed = ref.watch(feedProvider(_kind));
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    final theme = Theme.of(context);

    return Scaffold(
      appBar: _buildAppBar(context, user),
      floatingActionButton: widget.mode.postRoute == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push(widget.mode.postRoute!),
              icon: Icon(
                widget.mode == ListingFeedMode.sell
                    ? LucideIcons.tag
                    : LucideIcons.heartHandshake,
                size: 18,
              ),
              label: Text(widget.mode.postLabel!),
            ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final contentWidth = math.min(constraints.maxWidth, 1240.0);
            final side =
                (constraints.maxWidth - contentWidth) / 2 + AppSpacing.xl;
            final innerWidth = constraints.maxWidth - side * 2;
            final columns = _columnsFor(innerWidth);
            final cardWidth =
                (innerWidth - (columns - 1) * AppSpacing.lg) / columns;
            final scale = MediaQuery.textScalerOf(
              context,
            ).scale(1).clamp(1.0, 2.0);
            final cardExtent =
                cardWidth * 0.75 + 92 * scale + AppSpacing.xxl;

            return RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                controller: _scroll,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      side,
                      AppSpacing.md,
                      side,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _FeedHeader(
                        mode: widget.mode,
                        firstName: user?.firstName,
                        filter: _filter,
                        searchController: _search,
                        onSearchChanged: _onSearchChanged,
                        onOpenFilters: _openFilters,
                        onClearFilters: _clearFilters,
                        onFilterChanged: _applyFilter,
                        onSortChanged: (sort) =>
                            _applyFilter(_filter.copyWith(sort: sort)),
                        resultCount: asyncFeed.value?.items.length,
                      ),
                    ),
                  ),
                  if (asyncFeed.hasError && asyncFeed.hasValue)
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        side,
                        AppSpacing.lg,
                        side,
                        0,
                      ),
                      sliver: const SliverToBoxAdapter(
                        child: FormErrorBanner(
                          message:
                              'Could not refresh. The last results are still here.',
                        ),
                      ),
                    ),
                  ..._feedSlivers(
                    context: context,
                    asyncFeed: asyncFeed,
                    side: side,
                    columns: columns,
                    cardExtent: cardExtent,
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: theme.textTheme.bodySmall?.fontSize ?? 12,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AuthUser? user) {
    final theme = Theme.of(context);
    final avatar = Padding(
      padding: const EdgeInsets.only(right: AppSpacing.lg),
      child: GestureDetector(
        onTap: () => context.go(AppRoutes.profile),
        child: AppAvatar(
          initials: user?.initials ?? '?',
          imagePath: user?.avatarPath,
          size: 36,
        ),
      ),
    );

    if (widget.mode.isHome) {
      return AppBar(
        title: const AppLogo(size: 36),
        actions: [avatar],
      );
    }

    return AppBar(
      toolbarHeight: 72,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.mode.title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            widget.mode.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [avatar],
    );
  }

  List<Widget> _feedSlivers({
    required BuildContext context,
    required AsyncValue<FeedState> asyncFeed,
    required double side,
    required int columns,
    required double cardExtent,
  }) {
    if (!asyncFeed.hasValue) {
      if (asyncFeed.hasError) {
        return [
          SliverFillRemaining(
            hasScrollBody: false,
            child: AppErrorState(
              message:
                  'The local listings could not be read. Nothing left this device.',
              onRetry: () => ref.invalidate(feedProvider(_kind)),
            ),
          ),
        ];
      }
      return [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            side,
            AppSpacing.lg,
            side,
            AppSpacing.xxl,
          ),
          sliver: SliverGrid.builder(
            itemCount: 6,
            gridDelegate: _gridDelegate(columns, cardExtent),
            itemBuilder: (_, _) => const ListingCardSkeleton(),
          ),
        ),
      ];
    }

    final data = asyncFeed.value!;
    if (data.items.isEmpty) {
      final filtered =
          _filter.hasActiveFilters || _filter.search.isNotEmpty;
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppEmptyState(
            icon: widget.mode.emptyIcon,
            title: filtered ? 'No matches nearby' : widget.mode.emptyTitle,
            message: filtered
                ? 'Try a different species, city, price or age range.'
                : widget.mode.emptyMessage,
            action: filtered
                ? OutlinedButton.icon(
                    onPressed: _clearFilters,
                    icon: const Icon(LucideIcons.rotateCcw, size: 18),
                    label: const Text('Clear filters'),
                  )
                : widget.mode.postRoute == null
                ? null
                : FilledButton.icon(
                    onPressed: () => context.push(widget.mode.postRoute!),
                    icon: const Icon(LucideIcons.plus, size: 18),
                    label: Text(widget.mode.postLabel!),
                  ),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: EdgeInsets.fromLTRB(side, AppSpacing.lg, side, 0),
        sliver: SliverGrid.builder(
          itemCount: data.items.length,
          gridDelegate: _gridDelegate(columns, cardExtent),
          itemBuilder: (context, index) {
            final listing = data.items[index];
            return ListingCard(
              key: ValueKey('listing-card-${listing.id}'),
              listing: listing,
              onTap: () => context.push(AppRoutes.listing(listing.id)),
              favoriteButton: ListingFavoriteButton(
                listingId: listing.id,
              ),
            );
          },
        ),
      ),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.xl,
            AppSpacing.xl,
            AppSpacing.xxl,
          ),
          child: Center(
            child: data.loadingMore
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    data.hasMore
                        ? 'Scroll for more nearby'
                        : 'You have seen everything nearby.',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
          ),
        ),
      ),
    ];
  }

  static int _columnsFor(double width) {
    if (width >= 1080) return 4;
    if (width >= 820) return 3;
    if (width >= 560) return 2;
    return 1;
  }

  static SliverGridDelegate _gridDelegate(int columns, double extent) {
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      mainAxisSpacing: AppSpacing.lg,
      crossAxisSpacing: AppSpacing.lg,
      mainAxisExtent: extent,
    );
  }
}

class _FeedHeader extends StatelessWidget {
  const _FeedHeader({
    required this.mode,
    required this.firstName,
    required this.filter,
    required this.searchController,
    required this.onSearchChanged,
    required this.onOpenFilters,
    required this.onClearFilters,
    required this.onFilterChanged,
    required this.onSortChanged,
    required this.resultCount,
  });

  final ListingFeedMode mode;
  final String? firstName;
  final ListingFilter filter;
  final TextEditingController searchController;
  final VoidCallback onSearchChanged;
  final VoidCallback onOpenFilters;
  final VoidCallback onClearFilters;
  final ValueChanged<ListingFilter> onFilterChanged;
  final ValueChanged<ListingSort> onSortChanged;
  final int? resultCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final greeting = firstName == null ? 'Hello.' : 'Hello, $firstName.';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppEyebrow(mode.isHome ? 'Nearby · ${AppConstants.country}' : mode.title),
        const SizedBox(height: AppSpacing.sm),
        Text(
          mode.isHome ? greeting : mode.heroTitle,
          style: theme.textTheme.displaySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          mode.heroBody,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('listing-search'),
                controller: searchController,
                onChanged: (_) => onSearchChanged(),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search animals, breeds or cities',
                  prefixIcon: const Icon(LucideIcons.search, size: 19),
                  suffixIcon: searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            searchController.clear();
                            onSearchChanged();
                          },
                          icon: const Icon(LucideIcons.x, size: 17),
                        ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Badge(
              isLabelVisible: filter.hasActiveFilters,
              label: Text('${filter.activeFilterCount}'),
              child: IconButton.outlined(
                key: const Key('listing-filters'),
                tooltip: 'Filters',
                onPressed: onOpenFilters,
                icon: const Icon(LucideIcons.slidersHorizontal, size: 19),
              ),
            ),
          ],
        ),
        if (filter.hasActiveFilters) ...[
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              if (filter.species != null)
                InputChip(
                  label: Text(filter.species!),
                  onDeleted: () =>
                      onFilterChanged(filter.copyWith(species: null)),
                ),
              if (filter.city != null)
                InputChip(
                  label: Text(filter.city!),
                  onDeleted: () => onFilterChanged(filter.copyWith(city: null)),
                ),
              if (filter.hasPriceRange)
                InputChip(
                  label: Text(_priceLabel(filter)),
                  onDeleted: () => onFilterChanged(
                    filter.copyWith(minPricePkr: null, maxPricePkr: null),
                  ),
                ),
              if (filter.age != ListingAgeBand.any)
                InputChip(
                  label: Text(filter.age.label),
                  onDeleted: () => onFilterChanged(
                    filter.copyWith(age: ListingAgeBand.any),
                  ),
                ),
              if (filter.carePayment != CarePaymentFilter.any)
                InputChip(
                  label: Text(filter.carePayment.label),
                  onDeleted: () => onFilterChanged(
                    filter.copyWith(carePayment: CarePaymentFilter.any),
                  ),
                ),
              if (filter.hasCareDates)
                InputChip(
                  label: Text(_careDateLabel(filter)),
                  onDeleted: () => onFilterChanged(
                    filter.copyWith(careStart: null, careEnd: null),
                  ),
                ),
              TextButton(
                onPressed: onClearFilters,
                child: const Text('Clear all'),
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            if (resultCount != null)
              Text(
                'Showing $resultCount',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            const Spacer(),
            PopupMenuButton<ListingSort>(
              tooltip: 'Sort listings',
              initialValue: filter.sort,
              onSelected: onSortChanged,
              itemBuilder: (context) => [
                for (final sort in ListingSort.values)
                  PopupMenuItem(value: sort, child: Text(sort.label)),
              ],
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.arrowUpDown,
                      size: 15,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs + 2),
                    Text(
                      filter.sort.label,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Icon(
                      LucideIcons.chevronDown,
                      size: 14,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  static String _priceLabel(ListingFilter filter) {
    final min = filter.minPricePkr;
    final max = filter.maxPricePkr;
    if (min != null && max != null) return 'PKR $min–$max';
    if (min != null) return 'From PKR $min';
    return 'Up to PKR $max';
  }

  static String _careDateLabel(ListingFilter filter) {
    final from = filter.careStart;
    final to = filter.careEnd;
    if (from != null && to != null) {
      return '${DateFormat('d MMM').format(from)} – '
          '${DateFormat('d MMM').format(to)}';
    }
    if (from != null) return 'From ${DateFormat('d MMM').format(from)}';
    return 'Until ${DateFormat('d MMM').format(to!)}';
  }
}
