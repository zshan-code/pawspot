import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/core/theme/app_theme.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:pawspot/features/auth/presentation/controllers/auth_session_controller.dart';
import 'package:pawspot/features/chat/data/chat_repository_impl.dart';
import 'package:pawspot/features/chat/domain/chat.dart';
import 'package:pawspot/features/chat/domain/chat_auto_reply.dart';
import 'package:pawspot/features/chat/presentation/controllers/chat_providers.dart';
import 'package:pawspot/features/chat/presentation/screens/chats_screen.dart';
import 'package:pawspot/features/chat/presentation/widgets/chat_view.dart';

import '../../helpers/fake_auth_repository.dart';

AuthUser _authUser(User row) {
  return AuthUser(
    id: row.id,
    name: row.name,
    email: row.email,
    phone: row.phone,
    createdAt: row.createdAt,
    avatarPath: row.avatarPath,
  );
}

/// Never completes during the widget test, so the typing spinner does not keep
/// animating while assertions run.
class _NeverScheduler implements AutoReplyScheduler {
  @override
  Future<void> wait(Duration duration) => Completer<void>().future;
}

void main() {
  late AppDatabase database;
  late ChatRepositoryImpl repository;
  late User amaraRow;
  late User usmanRow;

  void sizePhone(WidgetTester tester) {
    tester.view.physicalSize = const Size(1200, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    final service = DemoDataService(
      database: database,
      hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
    );
    await service.seedIfNeeded();
    repository = ChatRepositoryImpl(database: database);
    amaraRow = (await database.authDao.userByEmail('amara@pawspot.pk'))!;
    usmanRow = (await database.authDao.userByEmail('usman@pawspot.pk'))!;
  });

  tearDown(() async {
    await database.close();
  });

  Widget chatApp({
    required ChatConversation conversation,
    required List<ChatMessage> messages,
    double scale = 1,
  }) {
    final amara = _authUser(amaraRow);
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        initialAuthUserProvider.overrideWithValue(amara),
        autoReplySchedulerProvider.overrideWithValue(_NeverScheduler()),
        chatConversationsProvider.overrideWith(
          (ref) => Stream.value([conversation]),
        ),
        chatConversationProvider(conversation.id)
            .overrideWith((ref) => Stream.value(conversation)),
        chatMessagesProvider(conversation.id)
            .overrideWith((ref) => Stream.value(messages)),
      ],
      child: MaterialApp(
        theme: AppTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: const ChatsScreen(),
      ),
    );
  }

  testWidgets('chat view sends a message and clears the unread badge', (
    tester,
  ) async {
    sizePhone(tester);

    // Real database work runs through runAsync so it is not trapped by the
    // widget test's fake clock.
    final setup = await tester.runAsync(() async {
      final listing =
          await (database.select(database.listings)..where(
                (row) => row.title.equals('German shepherd, fully vaccinated'),
              ))
              .getSingle();
      final id = await repository.openConversation(
        listingId: listing.id,
        userId: amaraRow.id,
      );
      final message = await repository.sendMessage(
        conversationId: id,
        senderId: usmanRow.id,
        body: 'Hello, is he still available?',
      );
      final conversation = (await repository.conversationById(
        conversationId: id,
        userId: amaraRow.id,
      ))!;
      return (id: id, conversation: conversation, message: message);
    });
    final conversationId = setup!.id;
    final conversation = setup.conversation;

    final messages = StreamController<List<ChatMessage>>();
    addTearDown(messages.close);

    final amara = _authUser(amaraRow);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          initialAuthUserProvider.overrideWithValue(amara),
          autoReplySchedulerProvider.overrideWithValue(_NeverScheduler()),
          chatConversationProvider(conversationId)
              .overrideWith((ref) => Stream.value(conversation)),
          chatMessagesProvider(conversationId)
              .overrideWith((ref) => messages.stream),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(body: ChatView(conversationId: conversationId)),
        ),
      ),
    );
    await tester.pump();

    messages.add([setup.message]);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.text('Hello, is he still available?'), findsOneWidget);

    // The open thread marks the incoming message read and clears the badge.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 80)),
    );
    final afterOpen = await tester.runAsync(
      () => repository.watchConversations(amaraRow.id).first,
    );
    final openChat = afterOpen!.firstWhere((chat) => chat.id == conversationId);
    expect(openChat.unreadCount, 0);

    final input = find.byKey(const Key('chat-input'));
    await tester.enterText(input, 'Yes, what is the price?');
    await tester.pump();

    await tester.tap(find.byKey(const Key('chat-send')));
    await tester.pump();

    final field = tester.widget<TextField>(input);
    expect(field.controller?.text, isEmpty);

    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 120)),
    );
    await tester.pump();

    final stored = await tester.runAsync(
      () => repository
          .watchMessages(conversationId: conversationId, userId: amaraRow.id)
          .first,
    );
    expect(
      stored!.map((message) => message.body),
      contains('Yes, what is the price?'),
    );

    // Show the sent bubble and the honest typing indicator.
    messages.add([
      setup.message,
      ChatMessage(
        id: 99,
        conversationId: conversationId,
        senderId: amaraRow.id,
        body: 'Yes, what is the price?',
        createdAt: DateTime.now(),
      ),
    ]);
    await tester.pump();
    expect(find.text('Yes, what is the price?'), findsOneWidget);
    expect(find.textContaining('is typing'), findsOneWidget);
  });

  testWidgets('chat layout fits a 320dp phone at 1.5x text', (tester) async {
    final conversation = await tester.runAsync(() async {
      final listing =
          await (database.select(database.listings)..where(
                (row) => row.title.equals('German shepherd, fully vaccinated'),
              ))
              .getSingle();
      final id = await repository.openConversation(
        listingId: listing.id,
        userId: amaraRow.id,
      );
      return (await repository.conversationById(
        conversationId: id,
        userId: amaraRow.id,
      ))!;
    });

    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final message = ChatMessage(
      id: 1,
      conversationId: conversation!.id,
      senderId: usmanRow.id,
      body: 'Hello there, is the puppy still available?',
      createdAt: DateTime.now(),
    );

    await tester.pumpWidget(
      chatApp(conversation: conversation, messages: [message], scale: 1.5),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));

    expect(tester.takeException(), isNull);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Sending as Amara Khan'), findsOneWidget);
  });

  testWidgets('wide chat uses a master-detail layout', (tester) async {
    final conversation = await tester.runAsync(() async {
      final listing =
          await (database.select(database.listings)..where(
                (row) => row.title.equals('German shepherd, fully vaccinated'),
              ))
              .getSingle();
      final id = await repository.openConversation(
        listingId: listing.id,
        userId: amaraRow.id,
      );
      return (await repository.conversationById(
        conversationId: id,
        userId: amaraRow.id,
      ))!;
    });

    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final message = ChatMessage(
      id: 1,
      conversationId: conversation!.id,
      senderId: usmanRow.id,
      body: 'Hello there, is the puppy still available?',
      createdAt: DateTime.now(),
    );

    await tester.pumpWidget(
      chatApp(conversation: conversation, messages: [message]),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));

    expect(tester.takeException(), isNull);
    expect(find.byType(ChatView), findsOneWidget);
    expect(find.text('Sending as Amara Khan'), findsOneWidget);
    expect(
      find.text('Hello there, is the puppy still available?'),
      findsOneWidget,
    );
  });

  test('switching accounts refreshes the chat list and unread badge', () async {
    final amara = _authUser(amaraRow);
    final bilalRow = (await database.authDao.userByEmail('bilal@pawspot.pk'))!;
    final bilal = _authUser(bilalRow);

    final container = ProviderContainer.test(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(users: [amara, bilal], currentUserId: amara.id),
        ),
        initialAuthUserProvider.overrideWithValue(amara),
      ],
    );
    addTearDown(container.dispose);

    // Keep the stream provider alive across the account switch. Riverpod 3
    // disposes unlistened providers, which would cancel a loading stream.
    final subscription = container.listen(
      chatConversationsProvider,
      (_, _) {},
      fireImmediately: true,
    );
    addTearDown(subscription.close);

    final before = await container.read(chatConversationsProvider.future);
    expect(before, isNotEmpty);
    expect(before.every((chat) => chat.viewerId == amara.id), isTrue);
    expect(container.read(chatUnreadCountProvider), 1);

    await container
        .read(sessionControllerProvider.notifier)
        .switchAccount(bilal.id);

    expect(container.read(sessionEpochProvider), 1);
    final after = await container.read(chatConversationsProvider.future);
    expect(after, isNotEmpty);
    expect(after.every((chat) => chat.viewerId == bilal.id), isTrue);
    expect(
      after.map((chat) => chat.otherUserName),
      isNot(equals(before.map((chat) => chat.otherUserName))),
    );
    expect(container.read(chatUnreadCountProvider), 2);
  });
}
