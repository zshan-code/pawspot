# Pawspot

A calm, local-only marketplace and community for animals. Built with Flutter for Android and iOS, designed for Pakistan.

> **Status: Milestones 1-5 complete.** Scaffold, design system, local database, onboarding, authentication and the account switcher are implemented, followed by the listing domain, create wizard, Home/Sell/Care feeds, search, filters, sort, detail pages, favourites and seeded demo listings. Media is real: camera and gallery photos are compressed on-device, each listing can carry one short video, and detail pages have a swipeable, zoomable gallery and a custom player. Milestone 4 adds the full care workflow: request lifecycle, offers, owner review, caretaker offer tracking and Sold listings. Milestone 5 adds local one-to-one chat: conversation list, message threads, unread badges, master-detail on wide screens, read receipts, mock block/report, and scripted demo replies. See [Roadmap](#8-roadmap).

---

## 1. Plan

### Product areas

| Area | What it does |
| --- | --- |
| Sell / Buy | Post and browse animals for sale with photos and an optional short video |
| Care | Ask for a caretaker for specific dates, with routine notes and optional payment |
| Chat | One-to-one conversations started from a listing, tied to that listing |
| Account | Email/password sign-up, persistent session, up to three accounts per device, instant switching |

### Architecture

Feature-first clean architecture. No business logic in widgets, no direct database access from screens.

```
lib/
├── main.dart                     # Composition root: bootstrap + ProviderScope overrides
├── app.dart                      # MaterialApp.router, themes, theme mode
├── bootstrap.dart                # Open DB, seed data, restore session, prepare media
├── core/
│   ├── constants/                # App constants, route names, media limits
│   ├── db/
│   │   ├── app_database.dart     # Drift database (all tables, reset helper)
│   │   ├── connection/           # Native SQLite on mobile, WASM on web
│   │   ├── tables.dart           # Full schema for all milestones
│   │   └── demo_data_service.dart# First-launch demo users, listings and reset
│   ├── media/                    # Media seam, native/web implementations, paths
│   ├── providers/                # DB, secure store, hasher, media, repositories
│   ├── routing/                  # go_router + auth redirect guard
│   ├── security/                 # PBKDF2 password hashing (isolate, inline on web)
│   ├── storage/                  # SecureStore seam, SharedPreferences notifier
│   ├── theme/                    # Colour scheme, spacing, radii, TextTheme
│   ├── utils/                    # Validators
│   └── widgets/                  # Logo, avatar, inputs, empty/error states, skeleton
├── features/
│   ├── auth/
│   │   ├── data/                 # AuthDao, AuthRepositoryImpl
│   │   ├── domain/               # AuthUser, SavedAccount, AuthRepository
│   │   └── presentation/         # Session controller, login, signup, social sheet
│   ├── onboarding/presentation/  # Splash, three-slide onboarding
│   ├── listings/
│   │   ├── data/                 # ListingsDao, ListingsRepositoryImpl
│   │   ├── domain/               # Listing models, filters, validators
│   │   └── presentation/         # Feed, detail, gallery, player, create wizard
│   ├── home/presentation/        # Home tab wrapper around the combined feed
│   ├── chat/
│   │   ├── data/                 # ChatDao, ChatRepositoryImpl
│   │   ├── domain/               # Chat models, repository interface, auto-reply rules
│   │   └── presentation/         # Chat list, thread view, controllers
│   ├── profile/presentation/     # Profile, account switcher, settings
│   └── shell/presentation/       # Responsive 5-tab shell with live chat badge
├── assets/demo/                  # Bundled sample photos and one short demo video
└── test/
    ├── core/                     # Password hashing, validators, demo data
    ├── features/auth/            # Repository, login widget, account-switch reset
    ├── features/chat/            # Chat repository, auto-reply rules, chat widgets
    ├── features/listings/        # Repository, filters, media, gallery, wizard
    └── helpers/                  # In-memory auth repository and fake media service

web/                              # Preview only
├── sqlite3.wasm                  # drift 2.35.4 WebAssembly SQLite
├── drift_worker.js               # matching drift worker
└── index.html, manifest.json, icons
```

Milestone 5 adds `features/chat/` using the same `data/domain/presentation` split, with the chat tables extended in place. Care requests share the listing tables and feed; there is no separate care table. Media is a core capability used by listings, so it lives in `core/media/` and the listing feature owns the gallery and player widgets.
### Dependencies

| Package | Version | Why |
| --- | --- | --- |
| `flutter` / `material_ui` | 3.50.1 / 1.13.0 | Material 3 widgets (Flutter 3.50 packages Material separately) |
| `flutter_riverpod` | 3.5.0 | Notifier-based state, async values, scoped invalidation |
| `go_router` | 18.2.0 | Declarative routing, shell branches, auth redirect |
| `drift` + `drift_flutter` | 2.35.4 / 0.3.1 | Typed SQLite, migrations, reactive queries |
| `flutter_secure_storage` | 11.2.0 | Per-account session tokens in Keystore/Keychain |
| `shared_preferences` | 2.5.6 | Theme mode and onboarding flag only |
| `cryptography` | 2.9.0 | PBKDF2-HMAC-SHA256 with random per-user salt |
| `lucide_icons_flutter` | 4.0.5 | One consistent rounded icon set (includes paw mark) |
| `intl` | 0.20.3 | Dates and PKR formatting |
| `path` / `path_provider` | 1.9.1 / 2.1.6 | App documents directory for copied media |
| `collection` | 1.19.1 | Small collection helpers |
| `image_picker` | 1.2.4 | Gallery and camera photo/video picking |
| `flutter_image_compress` | 2.5.1 | 1280 px / quality 80 photo compression |
| `video_compress` | 3.1.4 | 720p medium video compression and thumbnail |
| `video_player` | 2.14.1 | Custom local video playback |
| `drift_dev` / `build_runner` | 2.35.3 / 2.12.0 | Drift code generation |
| `flutter_lints` | 6.0.0 | Lint baseline |
| `flutter_launcher_icons` / `flutter_native_splash` | 0.14.4 / 2.4.7 | Native icon and splash *(final milestone)* |
| `integration_test` | SDK | End-to-end happy path *(final milestone)* |

Fonts are bundled at build time — **no runtime downloads**:

- **Fraunces** (headings) — `assets/fonts/Fraunces-Variable.ttf`
- **Inter** (body) — `assets/fonts/Inter-Variable.ttf`
- OFL licences in `assets/fonts/OFL/`

### Design system

- Warm paper `#FAF8F5`, ink `#1C1B1A`, **one accent: muted terracotta `#A9502F`**, warm grey 1 px borders.
- Full dark palette (`#141311` canvas, `#E19A79` accent), no gradients, glass or neon.
- All type and colour come from `ThemeData`; widgets never hard-code text styles.
- 4/8 spacing scale (`AppSpacing`), 12 px cards, pill chips, 16 px sheets.
- Fraunces/Inter `TextTheme` from display to label, tuned line-height.
- 320 dp → 1.5× text scale checked in widget tests. Reports no overflow.
- Compact: bottom navigation. ≥900 dp: `NavigationRail`. Later: 2/3/4-column grids and master-detail chat.

### Database schema (Drift / SQLite)

```
users                              sessions
┌─────────────────────────┐        ┌──────────────────────────┐
│ id PK                   │◄──────┐│ token PK                 │
│ name, email UNIQUE      │       ││ user_id FK → users.id    │
│ phone                   │       ││ created_at, last_used_at │
│ password_hash           │       │└──────────────────────────┘
│ password_salt           │       │
│ password_iterations     │       │saved_accounts
│ avatar_path             │       │┌──────────────────────────┐
│ created_at, last_active │       └│ user_id UNIQUE FK        │
└─────────────────────────┘        │ last_used_at             │
         │                          └──────────────────────────┘
         │ 1
         │ n
   listings ────────────────┐
   ┌──────────────────────┐ │   listing_photos
   │ id PK                │ │   ┌───────────────────────────┐
   │ owner_id FK          │ └──►│ listing_id FK, path        │
   │ kind (sell|care)     │     │ position                   │
   │ title, species,      │     └───────────────────────────┘
   │ breed, age_months,   │
   │ gender, city,        │     listing_videos (one per listing)
   │ description          │     ┌───────────────────────────┐
   │ price_pkr            │────►│ listing_id FK UNIQUE       │
   │ care_from/care_to    │     │ path, thumbnail_path       │
   │ care_routine         │     │ duration_ms, size_bytes    │
   │ medication_notes     │     └───────────────────────────┘
   │ behaviour_notes      │
   │ payment_offered_pkr  │     care_offers
   │ is_free              │     ┌───────────────────────────┐
   │ cover_photo_path     │     │ id PK                     │
   │ photo_count, status  │     │ listing_id FK             │
   │ created_at, updated  │     │ caretaker_id FK → users   │
   └──────────────────────┘     │ message, experience       │
        │ 1                     │ availability, price_pkr   │
        │ n                     │ status, created/updated   │
        ▼                       └───────────────────────────┘
   favorites                    [unique: listing + caretaker]
   ┌───────────────────────────┐
   │ user_id + listing_id PK    │
   │ created_at                 │
   └───────────────────────────┘
   ┌──────────────────────────────┐       messages
   │ id PK                        │       ┌────────────────────────────┐
   │ listing_id FK                │──────►│ conversation_id FK         │
   │ buyer_id FK → users.id       │       │ sender_id FK               │
   │ seller_id FK → users.id      │       │ body                       │
   │ created_at, last_message_at  │       │ created_at, read_at        │
   └──────────────────────────────┘       └────────────────────────────┘
   [unique: listing + buyer + seller]

   reports
   ┌──────────────────────────────┐
   │ listing_id, reporter_id      │
   │ reason, note, created_at     │
   └──────────────────────────────┘
```

Indexes: `listings(kind, created_at)`, `listings(species)`, `listings(city)`, `listings(price_pkr)`, `care_offers(listing_id, status)`, `care_offers(caretaker_id)`, `conversations(last_message_at)`, `messages(conversation_id, created_at)`.

Schema version 3 extends `conversations` in place with denormalised `last_message_body`, `last_message_sender_id`, `buyer_unread`, `seller_unread`, `buyer_deleted_at` and `seller_deleted_at`, plus a `blocked_by_id`. The upgrade adds the columns without touching existing accounts, listings, offers or messages.

Media paths are stored **relative** to the app documents directory (`media/photos/...`, `media/videos/...`). Demo listings reference bundled asset paths instead. `MediaService` resolves both and deletes only files it owns; assets and browser object URLs are left alone.

---

## 2. Milestone 1 — what is built

### Authentication

- Sign up: name, email, phone, password + confirmation, validated with warm, specific messages.
- Password storage: PBKDF2-HMAC-SHA256, **120,000 iterations**, 16-byte random salt, 32-byte key, base64 in SQLite. Hashing runs on a background isolate. Constant-time comparison. The plain password is never stored anywhere.
- Login errors are deliberately generic (“Email or password is incorrect.”).
- Persistent session: the active token lives in the platform keystore; the `sessions` table maps it to a user. Cold start restores the session before the first frame.
- Logout clears the active token but keeps the account available in the device switcher. Removing an account invalidates its token and session.
- Social buttons for Google, Apple and Facebook open an honest “not connected yet” sheet. No SDKs, no network calls.

### Account switcher

- Profile → **Switch account** opens a bottom sheet with up to 3 recently used accounts (avatar, name, email, current badge, last-used order).
- Switching uses the per-account token from secure storage, lands on **Chats**, and never asks for a password.
- **Add another account** opens the login form in “add” mode while keeping the current session. The auth guard permits this explicitly.
- **Remove from this device** confirms, deletes the token/session and row. Removing the active account signs you out.
- On every account change, `sessionEpochProvider` increments. All account-scoped providers watch that epoch; saved accounts, and later chats, badges, my listings and favourites, refresh without an app restart. A unit test asserts the epoch bump, rebuild and refreshed saved-account list.
- Header of the Chats tab shows the active user’s avatar and “Sending as …”.

### First launch and demo data

- 4 demo users are seeded on first launch, each with a salted hash:
  - `amara@pawspot.pk`, `bilal@pawspot.pk`, `sana@pawspot.pk`, `usman@pawspot.pk`
  - Password for all: **`Pawspot123`**
- The login screen has a **Use** shortcut that fills the first demo account.
- **Settings → Reset demo data** wipes SQLite and secure storage, re-seeds the demo users and listings, and returns to login. Theme and onboarding preferences survive.
- Ten demo listings (six for sale, four care requests) are seeded across the four demo users with bundled images. See [Milestone 2](#3-milestone-2--listings--home).

### Onboarding and shell

- Splash → three-slide onboarding (skippable, shown once) → login.
- Responsive shell: bottom `NavigationBar` under 900 dp, `NavigationRail` above. Portrait and landscape safe areas handled.
- Profile, Settings (theme system/light/dark, reset, about), and empty states for Home/Sell/Care/Chats.

### Verification

```text
flutter analyze   → 0 issues
flutter test      → 29 tests passed
```

Tests cover: PBKDF2 hashing and salts, field validation, repository sign-up/login/session/duplicate/switch/prune/remove, demo seeding and reset, login widget validation and errors, account-switch epoch invalidation, a 320 dp/1.5× layout check, and an end-to-end splash → home → profile → account switch → Chats smoke test.

### Environment note

This development machine has Flutter and Chrome but **no Android SDK and no JDK**, so `flutter build apk --release` and `flutter run` on a device cannot be executed here. Android/iOS project files are present; the release build command is ready to run on a machine with the SDK:

```bash
flutter build apk --release
```

The release Android manifest has **no INTERNET permission**. Flutter's debug tooling adds it only in debug builds.

---

## 3. Milestone 2 — Listings & Home

### Data and rules

- **One listing table, two kinds.** `sell` listings store a price; `care` listings store a date range, an optional routine and either a payment or `free`. The feed can ask for either kind or both.
- `ListingsDao` owns every listing/photo/favourite query and joins the owner name in one query. `ListingsRepositoryImpl` validates before writing, so a direct call cannot bypass the form rules.
- Price filtering uses the *effective* price: sale price, `0` for free care, or the care payment. Care listings without a payment sort to the end for price sorts.
- Listing status is `active`; only active listings appear in feeds. Favourites are local rows keyed by `(user_id, listing_id)`, cascade-deleted with the listing.
- Writes are transactional: a listing and its photo rows are inserted/updated together. Only the owner can edit or delete.

### Create and edit wizard

- Four steps: **Details → Photos → Video → Review**.
- Details switch between sale and care fields. Validation covers title, species, city, description, age, price/payment, care dates and the 1–5 photo rule, with warm field-level messages.
- Milestone 3 replaced the bundled sample-photo picker with the real camera and gallery flow described below.
- Review shows a live card preview plus a summary before publishing.
- Editing reuses the same wizard, prefilled from the listing, and saves in place. Owners can also delete from the detail page or from My listings.

### Home, Sell and Care

- **Home** shows both kinds; **Sell** and **Care** are filtered feeds with their own hero copy and post action.
- Debounced search (350 ms) over title, species, breed, city and description.
- Filter sheet: species, city, minimum/maximum PKR, age band and sort. Species/city options come from real listings, so the sheet never suggests an empty result. Active filters appear as removable chips.
- Sort: newest, price low → high, price high → low. Feeds page 20 rows at a time and load more as you scroll; pull-to-refresh re-runs the current query.
- Responsive grid: 1 column under 560 dp, 2 at 560+, 3 at 820+, 4 at 1080+, capped at 1240 dp content width.
- Every feed has a skeleton grid while loading, a distinct empty state for “nothing posted” versus “no matches”, an inline error banner when a refresh fails but old results remain, and a full retry state when the first read fails.

### Detail, favourites and profile

- Detail page: swipeable photo gallery with a page indicator, pinch-to-zoom full-screen viewer, hero cover, kind badge, price, quick facts, owner card, optional video player, description, care arrangements and relative posted date.
- The heart is optimistic — it flips immediately and rolls back if the local write fails. Owners see **Edit** and **Delete**; other people see **Save** and **Message owner**, which opens the local conversation for that listing.
- **Profile → My listings** lists every post with edit/delete actions. **Profile → Favourites** lists saved listings. Both use the same responsive cards and empty/error states.

### Demo data

`DemoDataService` seeds four accounts and ten listings on first launch. An install from Milestone 1 gets listings added on its next start without losing its accounts. Images live in `assets/demo/` (800×600 JPEG, ~28–30 KB each) and are declared in `pubspec.yaml`, so the feed works in airplane mode.

### Verification

```text
flutter analyze          → 0 issues
flutter test             → 45 tests passed
flutter build web        → succeeded
```

The listing tests cover seeding counts, search, species/city/price/age filters, pagination without repeats, price sorting, create/update/delete ownership, invalid input, favourites toggling and filter options. Widget tests cover empty-form validation, the full sale wizard to the review step, and the care-date requirement.

---

## 4. Milestone 3 — Media

### Photos

- **Real picks.** The Photos step offers **Camera** and **Gallery**. The gallery supports multi-select; the camera returns one shot at a time. A listing must have **1–5 photos**; the picker asks for only the remaining slots and validation blocks Continue when none are chosen.
- **On-device compression.** Each pick is capped at **1280 px on the long side** and re-encoded as JPEG at **quality 80** by `flutter_image_compress`, which does the work off the Flutter UI thread. Nothing is uploaded and no network permission is needed.
- **Local storage.** Compressed files are copied into the app documents directory under `media/photos/`, and SQLite stores only the relative path (for example `media/photos/photo_…jpg`). The original camera/gallery file is never referenced after the copy.
- **Order, cover and removal.** Photos can be dragged to reorder, starred to become the cover, removed individually, or cleared. The first photo is the cover shown in the feed. Removing a photo deletes its stored file when the person abandons the wizard; replacing or deleting published listings removes files that are no longer referenced.

### Gallery and zoom

- The detail header is a `PageView` gallery with dots and a `1 / N` counter. Thumbnails in cards use `cacheWidth`, so long feeds decode small images instead of full-size files.
- Tapping the gallery opens a full-screen, pinch-to-zoom viewer (`InteractiveViewer`, up to 4×) with a close button.
- The card cover and the first gallery page share a `Hero` tag, so the image flows between feed and detail.

### Video

- One optional clip per listing, capped at **20 seconds** and about **25 MB**. The picker can record with `maxDuration: 20 s` or choose an existing file; both duration and size are checked before compression with friendly, specific messages.
- `video_compress` re-encodes to **720p medium quality** and produces a thumbnail at 500 ms. Files live under `media/videos/`; the relative video and thumbnail paths plus duration and size are stored in `listing_videos`.
- The detail player uses `video_player` with app-themed controls: a thumbnail with a play button until the first frame, a scrubber, mute and time labels. It never autoplays with sound. It pauses when scrolled out of view or when the app is backgrounded, and disposes with the route.
- Feed cards show a small play badge with the clip duration. A video can be replaced or removed before publishing, and the old files are deleted.

### Permissions

- Android: `CAMERA`, `RECORD_AUDIO`, `READ_MEDIA_IMAGES`, `READ_MEDIA_VIDEO`, plus legacy `READ_EXTERNAL_STORAGE` capped at API 32.
- iOS: `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription` and `NSMicrophoneUsageDescription` with plain-language reasons that state media stays on the device.
- The release manifest still has **no INTERNET permission**.

### Web preview

- `dart:io`, `path_provider`, compression and native video code are behind conditional exports, so `flutter build web` never compiles them.
- In Chrome, the media seam picks browser files and shows them through object URLs. Compression and duration checks are skipped (`supportsVideoProcessing == false`), and the UI explains that the browser is a preview. Mobile remains the primary target.

### Demo media

- The Holland lop rabbit demo listing includes `assets/demo/sample-video-rabbit.mp4` (≈10 s, 788 KB) and its thumbnail, both bundled, so playback works in airplane mode.
- **Attribution:** `sample-video-rabbit.mp4` is a short excerpt from *Big Buck Bunny*, © 2008 Blender Foundation, licensed under [Creative Commons Attribution 3.0](https://creativecommons.org/licenses/by/3.0/).

### Verification

```text
flutter analyze          → 0 issues
flutter test             → 61 tests passed
flutter build web        → succeeded
```

New tests cover photo-count and video duration/size rules, video persistence, removal and orphan cleanup in the repository, the photo/video wizard flow with a fake media service, and gallery paging plus the zoom viewer. Device-only camera, compression and playback behaviour still needs a final pass on Android/iOS hardware.

---

## 5. Milestone 4 — Care workflow

Care is now a complete local workflow on top of the Milestone 2 care listings. Existing installs keep every account, listing and photo; schema version 2 adds the new columns and `care_offers` table in place.

- **Lifecycle.** A request moves `Open → Assigned → Completed`, with an automatic `Expired` state when its end date passes. Only Open requests appear in the public Care feed. Detail pages and owner cards show the current status badge.
- **Offers.** Caretakers send one offer per request with a short message, experience level, availability and an optional proposed price. Self-offers and duplicates are rejected in the repository, not just the UI.
- **Owner review.** The detail page lists every offer with avatar, name, message, price and time. Accepting one assigns the request and declines all other pending offers in a single transaction; each offer can also be declined.
- **Caretaker profile.** Profile → **My care requests** lists owner requests with statuses and pending offer counts. Profile → **My offers** groups offers into Pending, Accepted and Declined, and pending offers can be withdrawn.
- **Richer detail.** Care requests show duration, feeding/routine, medication, behaviour, payment (Free or Paid + PKR) and a quick-facts row. The owner's phone is shown only to the owner and the accepted caretaker.
- **Care filters.** Species, city, date-overlap range, Free/Paid, maximum budget, and sort by newest or soonest start. The existing filter sheet and chips now carry the care options.
- **Sold listings.** A sell listing can be marked Sold from My listings or its detail page. It leaves every feed and keeps a Sold badge in My listings.
- **Messages.** "Message owner" and "Message caretaker" open or reopen the single local conversation for that listing and pair. Milestone 5 wires the full chat experience; there are no placeholder buttons left.

Demo data now includes five offers across Pending, Accepted and Declined, plus care requests in Open, Assigned, Completed and Expired states. `resetDemoData` recreates them. Installations from Milestones 1-3 are backfilled with offers and care notes on the next launch.

### Verification

```bash
flutter analyze           → 0 issues
flutter test              → 68 tests passed
flutter build web --release → succeeded
```

New tests cover duplicate and self offers, accept-then-auto-decline, the lifecycle guard, automatic expiry, pending offer counts, date-overlap/payment/budget filters, selling a listing, the offer form and the owner accept flow.

---

## 6. Milestone 5 — Chat

Chat is entirely local and tied to a listing. There is one conversation per `(listing, buyer, owner)` pair; opening any message entry point again reopens the same thread. No network, Firebase, REST call or runtime download is involved.

### Architecture

- `ChatRepository` (domain) is the only chat contract: reactive `watchConversations`, `watchConversation` and `watchMessages`, plus `openConversation`, `sendMessage`, `markRead`, `deleteForMe`, `blockConversation`, `unblockConversation` and `reportConversation`.
- `ChatRepositoryImpl` and `ChatDao` implement it on drift. Queries are streams, so the list, the open thread and the badge update on every write. A real backend (Firebase, Supabase or a websocket service) would replace the implementation and the provider value only — **no chat screen or widget would change**. This is stated in the interface comment.
- The conversation row is denormalised (`lastMessageBody`, `lastMessageSenderId`, `buyerUnread`, `sellerUnread`, `buyerDeletedAt`, `sellerDeletedAt`, `blockedById`), so the chat list is one reactive query.
- Deleting is per person: one side hides the thread and the other keeps it. A new message resurfaces it for the reader.
- Unread counts are per side and cleared by `markRead` when a thread is opened. Each message carries `readAt` for the sent/read receipt. A demo partner marks your message read when they reply.

### Chat list and thread

- **List:** avatar, other person's name, listing title and thumbnail, last-message preview (`You:` prefix where relevant), Today/Yesterday/weekday/date label, unread badge, newest activity first. Skeleton, empty and error states. Swipe or long-press to delete for me after a confirmation.
- **Thread:** mine/theirs bubbles, date separators, timestamps, sent/read status on my latest message, auto-scroll on new messages, multiline input that grows to five lines and stays above the keyboard, send disabled while empty or sending, a 1000-character limit enforced in the UI and the repository, a pinned listing chip that opens the listing, and mark-as-read on open.
- **Responsive:** at 900 dp and wider the screen is master-detail (list left, open thread right). Below that, the list and thread are separate screens with back navigation.
- The Chats destination shows a live unread total on the `NavigationBar` and `NavigationRail`. Switching accounts bumps `sessionEpochProvider`, so the list, badge and open thread reload without a restart. The Chats header and thread header show the active user's name and avatar.

### Demo replies

- Only the four seeded demo users auto-reply; an account created on the device never is. The other person shows a typing indicator for 1.5–3 seconds, then sends a keyword-aware reply (price, availability, location, care dates, thanks, greeting) or a polite fallback. The delivery delay is injectable, so tests never wait.
- Demo data seeds three conversations (Amara ↔ Sana, Bilal ↔ Amara, Usman ↔ Bilal) with a few messages and unread states. The seeder is idempotent and runs on every launch, so installs from Milestones 1-4 gain demo threads without losing accounts, listings, offers or media.

### Safety mocks

- **Block user** marks the conversation read-only; the composer is replaced by a read-only bar with an Unblock action. **Report conversation** writes a local report row only. Nothing leaves the device.

### Verification

```bash
flutter analyze             → 0 issues
flutter test                → 87 tests passed
flutter build web --release → succeeded
```

Tests cover create-or-reopen, no self-chat, send with trimming, per-side unread counts, mark read, delete-for-me, block/unblock, local reports, the auto-reply rules and delivery with a gated scheduler, the chat widget send plus unread clear, a 320 dp/1.5× layout check, the wide master-detail layout, and an account-switch refresh of the list and badge.

### Same-device demo flow

1. Sign in as Amara and open the German shepherd listing → **Message owner**, or open Chats directly.
2. Send a message. Usman (the owner) is a demo account, so a typing indicator appears and a scripted reply follows.
3. Open Profile → Switch account, add or select Usman/Bilal/Sana, and answer from the other side. The badge and list change immediately.
4. **Settings → Reset demo data** restores the seeded threads.

Real chat between two phones needs a backend. The local drift store is the seam described in `lib/features/chat/domain/chat_repository.dart`.

---

## 7. How to run

```bash
flutter pub get
dart run build_runner build          # regenerate Drift code after schema changes
flutter run
```

Requirements: Flutter 3.50+ (Dart 3.14), Android SDK 24+ / Xcode 15+.

```bash
flutter analyze
flutter test
flutter build apk --release
```

### Web preview (Chrome only)

Android and iOS remain the primary targets. The web build exists **only to preview the UI in Chrome**; mobile storage, security and behaviour are unchanged.

```bash
flutter run -d chrome
```

What the preview uses:

- **Database:** drift's WebAssembly build. `web/sqlite3.wasm` and `web/drift_worker.js` come from the matching `drift-2.35.4` release. A conditional export (`lib/core/db/connection/`) keeps native SQLite on Android/iOS and only loads `DriftWebOptions` in the browser.
- **Session storage:** `flutter_secure_storage` works in Chrome on `localhost` through WebCrypto. Every call is guarded; if a browser refuses it, a memory mirror keeps the preview usable (a refresh may sign you out).
- **Preferences:** `shared_preferences` uses browser storage natively.
- **Files:** avatar and media paths resolve through a conditional import, so `dart:io` is never compiled for web. Picked photos and videos use browser object URLs; a reload loses them, which is fine for a UI preview.
- **Password hashing:** PBKDF2 runs on the main thread on web because browsers have no isolates. Mobile still hashes in a background isolate.
- **Media compression:** the `flutter_image_compress` and `video_compress` plugins import `dart:io`, so they are only compiled on mobile. Web selects files as-is, skips duration metadata, and the video step explains that these checks run in the mobile app.

Browser data lives in IndexedDB/OPFS. **Chrome DevTools → Application → Clear site data** resets the preview, including demo accounts. Note that each `flutter run -d chrome` uses a temporary Chrome profile, so a debug session starts clean; a deployed `flutter build web` keeps browser storage between visits. For the fastest persistence mode, launch with drift's security headers:

```bash
flutter run -d chrome --web-header=Cross-Origin-Opener-Policy=same-origin --web-header=Cross-Origin-Embedder-Policy=require-corp
```

### Demo credentials

| Account | Email | Password |
| --- | --- | --- |
| Amara Khan | amara@pawspot.pk | Pawspot123 |
| Bilal Ahmed | bilal@pawspot.pk | Pawspot123 |
| Sana Malik | sana@pawspot.pk | Pawspot123 |
| Usman Raza | usman@pawspot.pk | Pawspot123 |

Sign in as Amara, open Profile → Switch account, add Bilal or Sana, then switch back to see the instant account flow.

---

## 8. Roadmap

- **M3 — Media: complete.** Photos, optional video, compression, local storage, gallery, zoom, player, permissions and demo clip. See [Milestone 3](#4-milestone-3--media).
- **M4 — Care workflow: complete.** Request lifecycle, offers, owner review, caretaker tracking, care filters, richer detail, Sold listings and demo/backfill data. See [Milestone 4](#5-milestone-4--care-workflow).
- **M5 — Chat: complete.** Domain repository + drift streams, chat list, bubbles, date separators, listing chip, read receipts, unread badges, master-detail, mock block/report, scripted demo replies and backfill. See [Milestone 5](#6-milestone-5--chat).
- **M6 — Polish**: dark/light audit, skeleton/loading states, responsive grids/master-detail, icon, native splash, README final pass, integration test, release APK.

## 9. Known limitations (by design)

- Chat works between accounts **on the same device**, using the account switcher to reply. There is no backend and no cross-device sync; real two-phone chat would need a networked `ChatRepository` implementation behind the same interface.
- Demo partners reply with fixed scripted text, not a language model. Only the seeded demo accounts reply.
- Social sign-in is a clearly labelled placeholder.
- “Report listing” and “Report conversation” are local-only mocks. Blocking is local and reversible.
- Demo accounts are seeded with a known password so the project can be reviewed without setup. This is not a production identity model.
- Removing the app removes all data; there is no cloud backup.

## 10. Fonts and licences

Fraunces and Inter are bundled under the SIL Open Font License. Licence files are included in `assets/fonts/OFL/`. The demo video is **Big Buck Bunny**, © 2008 Blender Foundation, licensed under [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/). All other package licences are available in-app via **Settings → About → Open source licences**.
