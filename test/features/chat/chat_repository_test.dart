import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/features/chat/data/chat_repository_impl.dart';
import 'package:pawspot/features/chat/domain/chat.dart';
import 'package:pawspot/features/chat/domain/chat_repository.dart';

void main() {
  late AppDatabase database;
  late ChatRepository repository;
  late User amara;
  late User sana;
  late User usman;
  late int germanShepherdId;

  Future<User> user(String email) async {
    final row = (await database.authDao.userByEmail(email))!;
    return row;
  }

  Future<int> listingId(String title) async {
    final row = await (database.select(
      database.listings,
    )..where((listing) => listing.title.equals(title))).getSingle();
    return row.id;
  }

  Future<ChatConversation?> find(int viewerId, int conversationId) async {
    final list = await repository.watchConversations(viewerId).first;
    for (final chat in list) {
      if (chat.id == conversationId) return chat;
    }
    return null;
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    final service = DemoDataService(
      database: database,
      hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
    );
    await service.seedIfNeeded();
    repository = ChatRepositoryImpl(database: database);
    amara = await user('amara@pawspot.pk');
    sana = await user('sana@pawspot.pk');
    usman = await user('usman@pawspot.pk');
    // Usman's listing has no seeded demo thread, so these tests start clean.
    germanShepherdId = await listingId('German shepherd, fully vaccinated');
  });

  tearDown(() async {
    await database.close();
  });

  test(
    'opens one conversation per listing and pair, then reopens it',
    () async {
      final first = await repository.openConversation(
        listingId: germanShepherdId,
        userId: amara.id,
      );
      final again = await repository.openConversation(
        listingId: germanShepherdId,
        userId: amara.id,
      );
      expect(again, first);

      // The seller opening the same pair lands on the same thread.
      final asSeller = await repository.openConversation(
        listingId: germanShepherdId,
        userId: usman.id,
        otherUserId: amara.id,
      );
      expect(asSeller, first);
    },
  );

  test('rejects messaging yourself', () async {
    // Amara owns Biscuit, so opening it without the other person is invalid.
    final biscuitId = await listingId('Biscuit, a gentle golden retriever pup');
    await expectLater(
      repository.openConversation(listingId: biscuitId, userId: amara.id),
      throwsA(isA<ChatFailure>()),
    );
    await expectLater(
      repository.openConversation(
        listingId: biscuitId,
        userId: amara.id,
        otherUserId: amara.id,
      ),
      throwsA(isA<ChatFailure>()),
    );
  });

  test('sends messages and tracks unread counts per side', () async {
    final conversationId = await repository.openConversation(
      listingId: germanShepherdId,
      userId: amara.id,
    );

    await repository.sendMessage(
      conversationId: conversationId,
      senderId: amara.id,
      body: '  Hello, is he still available?  ',
    );

    var mine = await find(amara.id, conversationId);
    expect(mine, isNotNull);
    expect(mine!.unreadCount, 0);
    expect(mine.lastMessageBody, 'Hello, is he still available?');
    expect(mine.lastMessageSenderId, amara.id);

    final theirSide = await find(usman.id, conversationId);
    expect(theirSide?.unreadCount, 1);

    await repository.sendMessage(
      conversationId: conversationId,
      senderId: usman.id,
      body: 'Yes, he is. When would you like to visit?',
    );

    mine = await find(amara.id, conversationId);
    expect(mine?.unreadCount, 1);
    expect(mine?.lastMessageBody, contains('When would you like'));

    final messages = await repository
        .watchMessages(conversationId: conversationId, userId: amara.id)
        .first;
    expect(messages.map((message) => message.body), [
      'Hello, is he still available?',
      'Yes, he is. When would you like to visit?',
    ]);
  });

  test('markRead clears my unread count and stamps their messages', () async {
    final conversationId = await repository.openConversation(
      listingId: germanShepherdId,
      userId: amara.id,
    );
    await repository.sendMessage(
      conversationId: conversationId,
      senderId: usman.id,
      body: 'Hello from the seller.',
    );

    var mine = await find(amara.id, conversationId);
    expect(mine?.unreadCount, 1);

    await repository.markRead(conversationId: conversationId, userId: amara.id);

    mine = await find(amara.id, conversationId);
    expect(mine?.unreadCount, 0);

    final messages = await repository
        .watchMessages(conversationId: conversationId, userId: amara.id)
        .first;
    expect(messages.single.readAt, isNotNull);
  });

  test('deleteForMe hides the thread only for the person who deleted it', () async {
    final conversationId = await repository.openConversation(
      listingId: germanShepherdId,
      userId: amara.id,
    );
    await repository.sendMessage(
      conversationId: conversationId,
      senderId: amara.id,
      body: 'Interested, please share a time.',
    );

    await repository.deleteForMe(
      conversationId: conversationId,
      userId: amara.id,
    );

    expect(await find(amara.id, conversationId), isNull);
    expect(await find(usman.id, conversationId), isNotNull);

    // A new message from the other side brings the thread back for the reader.
    await repository.sendMessage(
      conversationId: conversationId,
      senderId: usman.id,
      body: 'Sure, come by tomorrow evening.',
    );
    expect(await find(amara.id, conversationId), isNotNull);
  });

  test('blocking makes the conversation read-only until unblocked', () async {
    final conversationId = await repository.openConversation(
      listingId: germanShepherdId,
      userId: amara.id,
    );

    await repository.blockConversation(
      conversationId: conversationId,
      userId: amara.id,
    );
    var conversation = await repository.conversationById(
      conversationId: conversationId,
      userId: amara.id,
    );
    expect(conversation?.isBlocked, isTrue);
    expect(conversation?.blockedByMe, isTrue);

    await expectLater(
      repository.sendMessage(
        conversationId: conversationId,
        senderId: amara.id,
        body: 'Are you there?',
      ),
      throwsA(isA<ChatFailure>()),
    );

    await repository.unblockConversation(
      conversationId: conversationId,
      userId: amara.id,
    );
    conversation = await repository.conversationById(
      conversationId: conversationId,
      userId: amara.id,
    );
    expect(conversation?.isBlocked, isFalse);
  });

  test('reporting writes a local report row', () async {
    final conversationId = await repository.openConversation(
      listingId: germanShepherdId,
      userId: amara.id,
    );

    await repository.reportConversation(
      conversationId: conversationId,
      reporterId: amara.id,
      reason: 'Spam or a scam',
    );

    final reports = await database.select(database.reports).get();
    expect(reports, hasLength(1));
    expect(reports.single.reason, 'Spam or a scam');
    expect(reports.single.reporterId, amara.id);
  });

  test('demo data seeds conversations for the demo accounts', () async {
    final amaraChats = await repository.watchConversations(amara.id).first;
    expect(amaraChats.length, greaterThanOrEqualTo(2));
    expect(amaraChats.map((chat) => chat.listingTitle), isNotEmpty);

    final sanaChats = await repository.watchConversations(sana.id).first;
    expect(sanaChats, isNotEmpty);
  });
}
