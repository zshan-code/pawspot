import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/features/chat/data/chat_repository_impl.dart';
import 'package:pawspot/features/chat/domain/chat_auto_reply.dart';
import 'package:pawspot/features/chat/domain/chat_repository.dart';
import 'package:pawspot/features/chat/presentation/controllers/chat_providers.dart';

/// A scheduler that records the wait call and lets the test release it. No real
/// time passes, so the suite never sleeps for 1.5–3 seconds.
class _GatedScheduler implements AutoReplyScheduler {
  final Completer<void> called = Completer<void>();
  final Completer<void> released = Completer<void>();
  Duration? requested;

  @override
  Future<void> wait(Duration duration) {
    requested = duration;
    if (!called.isCompleted) called.complete();
    return released.future;
  }
}

void main() {
  group('ChatAutoReply rules', () {
    test('answers price questions with the price reply', () {
      expect(
        ChatAutoReply.replyFor('What is the price?'),
        contains('open to a fair offer'),
      );
      expect(
        ChatAutoReply.replyFor('Can we negotiate the cost in PKR?'),
        contains('fair offer'),
      );
    });

    test('answers availability, location, care, thanks and greetings', () {
      expect(
        ChatAutoReply.replyFor('Are you available this weekend?'),
        contains('evening after 6pm'),
      );
      expect(ChatAutoReply.replyFor('Where can we meet?'), contains('nearby'));
      expect(
        ChatAutoReply.replyFor('I need care for three days'),
        contains('Those dates should work'),
      );
      expect(
        ChatAutoReply.replyFor('Thank you so much'),
        contains('very welcome'),
      );
      expect(
        ChatAutoReply.replyFor('Hello there'),
        contains('Thanks for reaching out'),
      );
    });

    test('falls back politely for everything else', () {
      expect(ChatAutoReply.replyFor('Hmm'), ChatAutoReply.fallback);
      expect(ChatAutoReply.replyFor('   '), ChatAutoReply.fallback);
    });

    test('stays inside the 1.5 to 3 second window', () {
      for (final message in [
        'price',
        'where',
        'thanks',
        'a much longer message about availability and care dates',
      ]) {
        final delay = ChatAutoReply.delayFor(message);
        expect(delay, greaterThanOrEqualTo(ChatAutoReply.minDelay));
        expect(delay, lessThanOrEqualTo(ChatAutoReply.maxDelay));
      }
    });
  });

  group('demo auto reply delivery', () {
    late AppDatabase database;
    late ChatRepository repository;
    late User amara;
    late _GatedScheduler scheduler;
    late ProviderContainer container;

    setUp(() async {
      database = AppDatabase(NativeDatabase.memory());
      final service = DemoDataService(
        database: database,
        hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
      );
      await service.seedIfNeeded();
      repository = ChatRepositoryImpl(database: database);
      amara = (await database.authDao.userByEmail('amara@pawspot.pk'))!;
      scheduler = _GatedScheduler();
      container = ProviderContainer.test(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          autoReplySchedulerProvider.overrideWithValue(scheduler),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await database.close();
    });

    test('a demo partner types, replies and reads my message', () async {
      final listing =
          await (database.select(database.listings)..where(
                (row) => row.title.equals('German shepherd, fully vaccinated'),
              ))
              .getSingle();
      final conversationId = await repository.openConversation(
        listingId: listing.id,
        userId: amara.id,
      );
      final conversation = (await repository.conversationById(
        conversationId: conversationId,
        userId: amara.id,
      ))!;

      await container
          .read(chatActionsProvider)
          .send(
            conversation: conversation,
            senderId: amara.id,
            body: 'What is the price?',
          );

      // The real message is stored immediately; the reply waits separately.
      var messages = await repository
          .watchMessages(conversationId: conversationId, userId: amara.id)
          .first;
      expect(messages, hasLength(1));
      expect(container.read(chatTypingProvider(conversationId)), isTrue);
      expect(scheduler.called.isCompleted, isTrue);
      expect(scheduler.requested, isNotNull);

      scheduler.released.complete();
      await pumpEventQueue();

      messages = await repository
          .watchMessages(conversationId: conversationId, userId: amara.id)
          .first;
      expect(messages, hasLength(2));
      expect(messages.last.senderId, conversation.otherUserId);
      expect(messages.last.body, contains('fair offer'));
      expect(messages.first.readAt, isNotNull);
      expect(container.read(chatTypingProvider(conversationId)), isFalse);
    });

    test('an account I created never replies', () async {
      final strangerId = await database
          .into(database.users)
          .insert(
            UsersCompanion.insert(
              name: 'New Person',
              email: 'newperson@example.com',
              phone: '03009999999',
              passwordHash: 'hash',
              passwordSalt: 'salt',
              passwordIterations: 1,
              createdAt: DateTime(2026),
            ),
          );
      final now = DateTime.now();
      final listingId = await database
          .into(database.listings)
          .insert(
            ListingsCompanion.insert(
              ownerId: strangerId,
              kind: 'sell',
              title: 'A new listing from a real account',
              species: 'Cat',
              gender: 'Male',
              city: 'Lahore',
              description: 'A listing created outside the demo seed for tests.',
              createdAt: now,
              updatedAt: now,
            ),
          );

      final conversationId = await repository.openConversation(
        listingId: listingId,
        userId: amara.id,
      );
      final conversation = (await repository.conversationById(
        conversationId: conversationId,
        userId: amara.id,
      ))!;

      await container
          .read(chatActionsProvider)
          .send(
            conversation: conversation,
            senderId: amara.id,
            body: 'What is the price?',
          );
      await pumpEventQueue();

      expect(scheduler.called.isCompleted, isFalse);
      final messages = await repository
          .watchMessages(conversationId: conversationId, userId: amara.id)
          .first;
      expect(messages, hasLength(1));
    });
  });

  test('DemoDataService identifies only seeded demo emails', () {
    expect(DemoDataService.isDemoEmail('amara@pawspot.pk'), isTrue);
    expect(DemoDataService.isDemoEmail(' AMARA@pawspot.pk '), isTrue);
    expect(DemoDataService.isDemoEmail('newperson@example.com'), isFalse);
  });
}
