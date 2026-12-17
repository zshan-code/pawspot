// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 190,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 6,
      maxTextLength: 24,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordSaltMeta = const VerificationMeta(
    'passwordSalt',
  );
  @override
  late final GeneratedColumn<String> passwordSalt = GeneratedColumn<String>(
    'password_salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordIterationsMeta =
      const VerificationMeta('passwordIterations');
  @override
  late final GeneratedColumn<int> passwordIterations = GeneratedColumn<int>(
    'password_iterations',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarPathMeta = const VerificationMeta(
    'avatarPath',
  );
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
    'avatar_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastActiveAtMeta = const VerificationMeta(
    'lastActiveAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastActiveAt = GeneratedColumn<DateTime>(
    'last_active_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    email,
    phone,
    passwordHash,
    passwordSalt,
    passwordIterations,
    avatarPath,
    createdAt,
    lastActiveAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('password_salt')) {
      context.handle(
        _passwordSaltMeta,
        passwordSalt.isAcceptableOrUnknown(
          data['password_salt']!,
          _passwordSaltMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordSaltMeta);
    }
    if (data.containsKey('password_iterations')) {
      context.handle(
        _passwordIterationsMeta,
        passwordIterations.isAcceptableOrUnknown(
          data['password_iterations']!,
          _passwordIterationsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordIterationsMeta);
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
        _avatarPathMeta,
        avatarPath.isAcceptableOrUnknown(data['avatar_path']!, _avatarPathMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_active_at')) {
      context.handle(
        _lastActiveAtMeta,
        lastActiveAt.isAcceptableOrUnknown(
          data['last_active_at']!,
          _lastActiveAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      passwordSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_salt'],
      )!,
      passwordIterations: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}password_iterations'],
      )!,
      avatarPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastActiveAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_active_at'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String passwordHash;
  final String passwordSalt;
  final int passwordIterations;
  final String? avatarPath;
  final DateTime createdAt;
  final DateTime? lastActiveAt;
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.passwordHash,
    required this.passwordSalt,
    required this.passwordIterations,
    this.avatarPath,
    required this.createdAt,
    this.lastActiveAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['password_hash'] = Variable<String>(passwordHash);
    map['password_salt'] = Variable<String>(passwordSalt);
    map['password_iterations'] = Variable<int>(passwordIterations);
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastActiveAt != null) {
      map['last_active_at'] = Variable<DateTime>(lastActiveAt);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      name: Value(name),
      email: Value(email),
      phone: Value(phone),
      passwordHash: Value(passwordHash),
      passwordSalt: Value(passwordSalt),
      passwordIterations: Value(passwordIterations),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
      createdAt: Value(createdAt),
      lastActiveAt: lastActiveAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveAt),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      passwordSalt: serializer.fromJson<String>(json['passwordSalt']),
      passwordIterations: serializer.fromJson<int>(json['passwordIterations']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastActiveAt: serializer.fromJson<DateTime?>(json['lastActiveAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'passwordSalt': serializer.toJson<String>(passwordSalt),
      'passwordIterations': serializer.toJson<int>(passwordIterations),
      'avatarPath': serializer.toJson<String?>(avatarPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastActiveAt': serializer.toJson<DateTime?>(lastActiveAt),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? passwordHash,
    String? passwordSalt,
    int? passwordIterations,
    Value<String?> avatarPath = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> lastActiveAt = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    passwordHash: passwordHash ?? this.passwordHash,
    passwordSalt: passwordSalt ?? this.passwordSalt,
    passwordIterations: passwordIterations ?? this.passwordIterations,
    avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
    createdAt: createdAt ?? this.createdAt,
    lastActiveAt: lastActiveAt.present ? lastActiveAt.value : this.lastActiveAt,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      passwordSalt: data.passwordSalt.present
          ? data.passwordSalt.value
          : this.passwordSalt,
      passwordIterations: data.passwordIterations.present
          ? data.passwordIterations.value
          : this.passwordIterations,
      avatarPath: data.avatarPath.present
          ? data.avatarPath.value
          : this.avatarPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastActiveAt: data.lastActiveAt.present
          ? data.lastActiveAt.value
          : this.lastActiveAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('passwordSalt: $passwordSalt, ')
          ..write('passwordIterations: $passwordIterations, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastActiveAt: $lastActiveAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    email,
    phone,
    passwordHash,
    passwordSalt,
    passwordIterations,
    avatarPath,
    createdAt,
    lastActiveAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.name == this.name &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.passwordHash == this.passwordHash &&
          other.passwordSalt == this.passwordSalt &&
          other.passwordIterations == this.passwordIterations &&
          other.avatarPath == this.avatarPath &&
          other.createdAt == this.createdAt &&
          other.lastActiveAt == this.lastActiveAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> email;
  final Value<String> phone;
  final Value<String> passwordHash;
  final Value<String> passwordSalt;
  final Value<int> passwordIterations;
  final Value<String?> avatarPath;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lastActiveAt;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.passwordSalt = const Value.absent(),
    this.passwordIterations = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastActiveAt = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String email,
    required String phone,
    required String passwordHash,
    required String passwordSalt,
    required int passwordIterations,
    this.avatarPath = const Value.absent(),
    required DateTime createdAt,
    this.lastActiveAt = const Value.absent(),
  }) : name = Value(name),
       email = Value(email),
       phone = Value(phone),
       passwordHash = Value(passwordHash),
       passwordSalt = Value(passwordSalt),
       passwordIterations = Value(passwordIterations),
       createdAt = Value(createdAt);
  static Insertable<User> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? passwordHash,
    Expression<String>? passwordSalt,
    Expression<int>? passwordIterations,
    Expression<String>? avatarPath,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastActiveAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (passwordSalt != null) 'password_salt': passwordSalt,
      if (passwordIterations != null) 'password_iterations': passwordIterations,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (createdAt != null) 'created_at': createdAt,
      if (lastActiveAt != null) 'last_active_at': lastActiveAt,
    });
  }

  UsersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? email,
    Value<String>? phone,
    Value<String>? passwordHash,
    Value<String>? passwordSalt,
    Value<int>? passwordIterations,
    Value<String?>? avatarPath,
    Value<DateTime>? createdAt,
    Value<DateTime?>? lastActiveAt,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      passwordHash: passwordHash ?? this.passwordHash,
      passwordSalt: passwordSalt ?? this.passwordSalt,
      passwordIterations: passwordIterations ?? this.passwordIterations,
      avatarPath: avatarPath ?? this.avatarPath,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (passwordSalt.present) {
      map['password_salt'] = Variable<String>(passwordSalt.value);
    }
    if (passwordIterations.present) {
      map['password_iterations'] = Variable<int>(passwordIterations.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastActiveAt.present) {
      map['last_active_at'] = Variable<DateTime>(lastActiveAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('passwordSalt: $passwordSalt, ')
          ..write('passwordIterations: $passwordIterations, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastActiveAt: $lastActiveAt')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [token, userId, createdAt, lastUsedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUsedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {token};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String token;
  final int userId;
  final DateTime createdAt;
  final DateTime lastUsedAt;
  const Session({
    required this.token,
    required this.userId,
    required this.createdAt,
    required this.lastUsedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['token'] = Variable<String>(token);
    map['user_id'] = Variable<int>(userId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      token: Value(token),
      userId: Value(userId),
      createdAt: Value(createdAt),
      lastUsedAt: Value(lastUsedAt),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      token: serializer.fromJson<String>(json['token']),
      userId: serializer.fromJson<int>(json['userId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastUsedAt: serializer.fromJson<DateTime>(json['lastUsedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'token': serializer.toJson<String>(token),
      'userId': serializer.toJson<int>(userId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastUsedAt': serializer.toJson<DateTime>(lastUsedAt),
    };
  }

  Session copyWith({
    String? token,
    int? userId,
    DateTime? createdAt,
    DateTime? lastUsedAt,
  }) => Session(
    token: token ?? this.token,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
    lastUsedAt: lastUsedAt ?? this.lastUsedAt,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      token: data.token.present ? data.token.value : this.token,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('token: $token, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(token, userId, createdAt, lastUsedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.token == this.token &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.lastUsedAt == this.lastUsedAt);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> token;
  final Value<int> userId;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastUsedAt;
  final Value<int> rowid;
  const SessionsCompanion({
    this.token = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String token,
    required int userId,
    required DateTime createdAt,
    required DateTime lastUsedAt,
    this.rowid = const Value.absent(),
  }) : token = Value(token),
       userId = Value(userId),
       createdAt = Value(createdAt),
       lastUsedAt = Value(lastUsedAt);
  static Insertable<Session> custom({
    Expression<String>? token,
    Expression<int>? userId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastUsedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (token != null) 'token': token,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? token,
    Value<int>? userId,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastUsedAt,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      token: token ?? this.token,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('token: $token, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastUsedAt: $lastUsedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedDevicesTable extends SavedDevices
    with TableInfo<$SavedDevicesTable, SavedDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _lastUsedAtMeta = const VerificationMeta(
    'lastUsedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastUsedAt = GeneratedColumn<DateTime>(
    'last_used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, userId, lastUsedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('last_used_at')) {
      context.handle(
        _lastUsedAtMeta,
        lastUsedAt.isAcceptableOrUnknown(
          data['last_used_at']!,
          _lastUsedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUsedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedDevice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      lastUsedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_used_at'],
      )!,
    );
  }

  @override
  $SavedDevicesTable createAlias(String alias) {
    return $SavedDevicesTable(attachedDatabase, alias);
  }
}

class SavedDevice extends DataClass implements Insertable<SavedDevice> {
  final int id;
  final int userId;
  final DateTime lastUsedAt;
  const SavedDevice({
    required this.id,
    required this.userId,
    required this.lastUsedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    map['last_used_at'] = Variable<DateTime>(lastUsedAt);
    return map;
  }

  SavedDevicesCompanion toCompanion(bool nullToAbsent) {
    return SavedDevicesCompanion(
      id: Value(id),
      userId: Value(userId),
      lastUsedAt: Value(lastUsedAt),
    );
  }

  factory SavedDevice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedDevice(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['userId']),
      lastUsedAt: serializer.fromJson<DateTime>(json['lastUsedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<int>(userId),
      'lastUsedAt': serializer.toJson<DateTime>(lastUsedAt),
    };
  }

  SavedDevice copyWith({int? id, int? userId, DateTime? lastUsedAt}) =>
      SavedDevice(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      );
  SavedDevice copyWithCompanion(SavedDevicesCompanion data) {
    return SavedDevice(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      lastUsedAt: data.lastUsedAt.present
          ? data.lastUsedAt.value
          : this.lastUsedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedDevice(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('lastUsedAt: $lastUsedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, lastUsedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedDevice &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.lastUsedAt == this.lastUsedAt);
}

class SavedDevicesCompanion extends UpdateCompanion<SavedDevice> {
  final Value<int> id;
  final Value<int> userId;
  final Value<DateTime> lastUsedAt;
  const SavedDevicesCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.lastUsedAt = const Value.absent(),
  });
  SavedDevicesCompanion.insert({
    this.id = const Value.absent(),
    required int userId,
    required DateTime lastUsedAt,
  }) : userId = Value(userId),
       lastUsedAt = Value(lastUsedAt);
  static Insertable<SavedDevice> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<DateTime>? lastUsedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (lastUsedAt != null) 'last_used_at': lastUsedAt,
    });
  }

  SavedDevicesCompanion copyWith({
    Value<int>? id,
    Value<int>? userId,
    Value<DateTime>? lastUsedAt,
  }) {
    return SavedDevicesCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      lastUsedAt: lastUsedAt ?? this.lastUsedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (lastUsedAt.present) {
      map['last_used_at'] = Variable<DateTime>(lastUsedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedDevicesCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('lastUsedAt: $lastUsedAt')
          ..write(')'))
        .toString();
  }
}

class $ListingsTable extends Listings
    with TableInfo<$ListingsTable, ListingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<int> ownerId = GeneratedColumn<int>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 8,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speciesMeta = const VerificationMeta(
    'species',
  );
  @override
  late final GeneratedColumn<String> species = GeneratedColumn<String>(
    'species',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _breedMeta = const VerificationMeta('breed');
  @override
  late final GeneratedColumn<String> breed = GeneratedColumn<String>(
    'breed',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 60),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ageMonthsMeta = const VerificationMeta(
    'ageMonths',
  );
  @override
  late final GeneratedColumn<int> ageMonths = GeneratedColumn<int>(
    'age_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 2000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pricePkrMeta = const VerificationMeta(
    'pricePkr',
  );
  @override
  late final GeneratedColumn<int> pricePkr = GeneratedColumn<int>(
    'price_pkr',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _careFromMeta = const VerificationMeta(
    'careFrom',
  );
  @override
  late final GeneratedColumn<DateTime> careFrom = GeneratedColumn<DateTime>(
    'care_from',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _careToMeta = const VerificationMeta('careTo');
  @override
  late final GeneratedColumn<DateTime> careTo = GeneratedColumn<DateTime>(
    'care_to',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _careRoutineMeta = const VerificationMeta(
    'careRoutine',
  );
  @override
  late final GeneratedColumn<String> careRoutine = GeneratedColumn<String>(
    'care_routine',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _medicationNotesMeta = const VerificationMeta(
    'medicationNotes',
  );
  @override
  late final GeneratedColumn<String> medicationNotes = GeneratedColumn<String>(
    'medication_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _behaviourNotesMeta = const VerificationMeta(
    'behaviourNotes',
  );
  @override
  late final GeneratedColumn<String> behaviourNotes = GeneratedColumn<String>(
    'behaviour_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentOfferedPkrMeta = const VerificationMeta(
    'paymentOfferedPkr',
  );
  @override
  late final GeneratedColumn<int> paymentOfferedPkr = GeneratedColumn<int>(
    'payment_offered_pkr',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFreeMeta = const VerificationMeta('isFree');
  @override
  late final GeneratedColumn<bool> isFree = GeneratedColumn<bool>(
    'is_free',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_free" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _coverPhotoPathMeta = const VerificationMeta(
    'coverPhotoPath',
  );
  @override
  late final GeneratedColumn<String> coverPhotoPath = GeneratedColumn<String>(
    'cover_photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoCountMeta = const VerificationMeta(
    'photoCount',
  );
  @override
  late final GeneratedColumn<int> photoCount = GeneratedColumn<int>(
    'photo_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    kind,
    title,
    species,
    breed,
    ageMonths,
    gender,
    city,
    description,
    pricePkr,
    careFrom,
    careTo,
    careRoutine,
    medicationNotes,
    behaviourNotes,
    paymentOfferedPkr,
    isFree,
    coverPhotoPath,
    photoCount,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('species')) {
      context.handle(
        _speciesMeta,
        species.isAcceptableOrUnknown(data['species']!, _speciesMeta),
      );
    } else if (isInserting) {
      context.missing(_speciesMeta);
    }
    if (data.containsKey('breed')) {
      context.handle(
        _breedMeta,
        breed.isAcceptableOrUnknown(data['breed']!, _breedMeta),
      );
    }
    if (data.containsKey('age_months')) {
      context.handle(
        _ageMonthsMeta,
        ageMonths.isAcceptableOrUnknown(data['age_months']!, _ageMonthsMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    } else if (isInserting) {
      context.missing(_cityMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('price_pkr')) {
      context.handle(
        _pricePkrMeta,
        pricePkr.isAcceptableOrUnknown(data['price_pkr']!, _pricePkrMeta),
      );
    }
    if (data.containsKey('care_from')) {
      context.handle(
        _careFromMeta,
        careFrom.isAcceptableOrUnknown(data['care_from']!, _careFromMeta),
      );
    }
    if (data.containsKey('care_to')) {
      context.handle(
        _careToMeta,
        careTo.isAcceptableOrUnknown(data['care_to']!, _careToMeta),
      );
    }
    if (data.containsKey('care_routine')) {
      context.handle(
        _careRoutineMeta,
        careRoutine.isAcceptableOrUnknown(
          data['care_routine']!,
          _careRoutineMeta,
        ),
      );
    }
    if (data.containsKey('medication_notes')) {
      context.handle(
        _medicationNotesMeta,
        medicationNotes.isAcceptableOrUnknown(
          data['medication_notes']!,
          _medicationNotesMeta,
        ),
      );
    }
    if (data.containsKey('behaviour_notes')) {
      context.handle(
        _behaviourNotesMeta,
        behaviourNotes.isAcceptableOrUnknown(
          data['behaviour_notes']!,
          _behaviourNotesMeta,
        ),
      );
    }
    if (data.containsKey('payment_offered_pkr')) {
      context.handle(
        _paymentOfferedPkrMeta,
        paymentOfferedPkr.isAcceptableOrUnknown(
          data['payment_offered_pkr']!,
          _paymentOfferedPkrMeta,
        ),
      );
    }
    if (data.containsKey('is_free')) {
      context.handle(
        _isFreeMeta,
        isFree.isAcceptableOrUnknown(data['is_free']!, _isFreeMeta),
      );
    }
    if (data.containsKey('cover_photo_path')) {
      context.handle(
        _coverPhotoPathMeta,
        coverPhotoPath.isAcceptableOrUnknown(
          data['cover_photo_path']!,
          _coverPhotoPathMeta,
        ),
      );
    }
    if (data.containsKey('photo_count')) {
      context.handle(
        _photoCountMeta,
        photoCount.isAcceptableOrUnknown(data['photo_count']!, _photoCountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}owner_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      species: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species'],
      )!,
      breed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}breed'],
      )!,
      ageMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age_months'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      pricePkr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_pkr'],
      ),
      careFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}care_from'],
      ),
      careTo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}care_to'],
      ),
      careRoutine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}care_routine'],
      ),
      medicationNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_notes'],
      ),
      behaviourNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}behaviour_notes'],
      ),
      paymentOfferedPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payment_offered_pkr'],
      ),
      isFree: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_free'],
      )!,
      coverPhotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cover_photo_path'],
      ),
      photoCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ListingsTable createAlias(String alias) {
    return $ListingsTable(attachedDatabase, alias);
  }
}

class ListingRow extends DataClass implements Insertable<ListingRow> {
  final int id;
  final int ownerId;
  final String kind;
  final String title;
  final String species;
  final String breed;
  final int? ageMonths;
  final String gender;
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
  const ListingRow({
    required this.id,
    required this.ownerId,
    required this.kind,
    required this.title,
    required this.species,
    required this.breed,
    this.ageMonths,
    required this.gender,
    required this.city,
    required this.description,
    this.pricePkr,
    this.careFrom,
    this.careTo,
    this.careRoutine,
    this.medicationNotes,
    this.behaviourNotes,
    this.paymentOfferedPkr,
    required this.isFree,
    this.coverPhotoPath,
    required this.photoCount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_id'] = Variable<int>(ownerId);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['species'] = Variable<String>(species);
    map['breed'] = Variable<String>(breed);
    if (!nullToAbsent || ageMonths != null) {
      map['age_months'] = Variable<int>(ageMonths);
    }
    map['gender'] = Variable<String>(gender);
    map['city'] = Variable<String>(city);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || pricePkr != null) {
      map['price_pkr'] = Variable<int>(pricePkr);
    }
    if (!nullToAbsent || careFrom != null) {
      map['care_from'] = Variable<DateTime>(careFrom);
    }
    if (!nullToAbsent || careTo != null) {
      map['care_to'] = Variable<DateTime>(careTo);
    }
    if (!nullToAbsent || careRoutine != null) {
      map['care_routine'] = Variable<String>(careRoutine);
    }
    if (!nullToAbsent || medicationNotes != null) {
      map['medication_notes'] = Variable<String>(medicationNotes);
    }
    if (!nullToAbsent || behaviourNotes != null) {
      map['behaviour_notes'] = Variable<String>(behaviourNotes);
    }
    if (!nullToAbsent || paymentOfferedPkr != null) {
      map['payment_offered_pkr'] = Variable<int>(paymentOfferedPkr);
    }
    map['is_free'] = Variable<bool>(isFree);
    if (!nullToAbsent || coverPhotoPath != null) {
      map['cover_photo_path'] = Variable<String>(coverPhotoPath);
    }
    map['photo_count'] = Variable<int>(photoCount);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ListingsCompanion toCompanion(bool nullToAbsent) {
    return ListingsCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      kind: Value(kind),
      title: Value(title),
      species: Value(species),
      breed: Value(breed),
      ageMonths: ageMonths == null && nullToAbsent
          ? const Value.absent()
          : Value(ageMonths),
      gender: Value(gender),
      city: Value(city),
      description: Value(description),
      pricePkr: pricePkr == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePkr),
      careFrom: careFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(careFrom),
      careTo: careTo == null && nullToAbsent
          ? const Value.absent()
          : Value(careTo),
      careRoutine: careRoutine == null && nullToAbsent
          ? const Value.absent()
          : Value(careRoutine),
      medicationNotes: medicationNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(medicationNotes),
      behaviourNotes: behaviourNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(behaviourNotes),
      paymentOfferedPkr: paymentOfferedPkr == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentOfferedPkr),
      isFree: Value(isFree),
      coverPhotoPath: coverPhotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(coverPhotoPath),
      photoCount: Value(photoCount),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ListingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingRow(
      id: serializer.fromJson<int>(json['id']),
      ownerId: serializer.fromJson<int>(json['ownerId']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      species: serializer.fromJson<String>(json['species']),
      breed: serializer.fromJson<String>(json['breed']),
      ageMonths: serializer.fromJson<int?>(json['ageMonths']),
      gender: serializer.fromJson<String>(json['gender']),
      city: serializer.fromJson<String>(json['city']),
      description: serializer.fromJson<String>(json['description']),
      pricePkr: serializer.fromJson<int?>(json['pricePkr']),
      careFrom: serializer.fromJson<DateTime?>(json['careFrom']),
      careTo: serializer.fromJson<DateTime?>(json['careTo']),
      careRoutine: serializer.fromJson<String?>(json['careRoutine']),
      medicationNotes: serializer.fromJson<String?>(json['medicationNotes']),
      behaviourNotes: serializer.fromJson<String?>(json['behaviourNotes']),
      paymentOfferedPkr: serializer.fromJson<int?>(json['paymentOfferedPkr']),
      isFree: serializer.fromJson<bool>(json['isFree']),
      coverPhotoPath: serializer.fromJson<String?>(json['coverPhotoPath']),
      photoCount: serializer.fromJson<int>(json['photoCount']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerId': serializer.toJson<int>(ownerId),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'species': serializer.toJson<String>(species),
      'breed': serializer.toJson<String>(breed),
      'ageMonths': serializer.toJson<int?>(ageMonths),
      'gender': serializer.toJson<String>(gender),
      'city': serializer.toJson<String>(city),
      'description': serializer.toJson<String>(description),
      'pricePkr': serializer.toJson<int?>(pricePkr),
      'careFrom': serializer.toJson<DateTime?>(careFrom),
      'careTo': serializer.toJson<DateTime?>(careTo),
      'careRoutine': serializer.toJson<String?>(careRoutine),
      'medicationNotes': serializer.toJson<String?>(medicationNotes),
      'behaviourNotes': serializer.toJson<String?>(behaviourNotes),
      'paymentOfferedPkr': serializer.toJson<int?>(paymentOfferedPkr),
      'isFree': serializer.toJson<bool>(isFree),
      'coverPhotoPath': serializer.toJson<String?>(coverPhotoPath),
      'photoCount': serializer.toJson<int>(photoCount),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ListingRow copyWith({
    int? id,
    int? ownerId,
    String? kind,
    String? title,
    String? species,
    String? breed,
    Value<int?> ageMonths = const Value.absent(),
    String? gender,
    String? city,
    String? description,
    Value<int?> pricePkr = const Value.absent(),
    Value<DateTime?> careFrom = const Value.absent(),
    Value<DateTime?> careTo = const Value.absent(),
    Value<String?> careRoutine = const Value.absent(),
    Value<String?> medicationNotes = const Value.absent(),
    Value<String?> behaviourNotes = const Value.absent(),
    Value<int?> paymentOfferedPkr = const Value.absent(),
    bool? isFree,
    Value<String?> coverPhotoPath = const Value.absent(),
    int? photoCount,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ListingRow(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    species: species ?? this.species,
    breed: breed ?? this.breed,
    ageMonths: ageMonths.present ? ageMonths.value : this.ageMonths,
    gender: gender ?? this.gender,
    city: city ?? this.city,
    description: description ?? this.description,
    pricePkr: pricePkr.present ? pricePkr.value : this.pricePkr,
    careFrom: careFrom.present ? careFrom.value : this.careFrom,
    careTo: careTo.present ? careTo.value : this.careTo,
    careRoutine: careRoutine.present ? careRoutine.value : this.careRoutine,
    medicationNotes: medicationNotes.present
        ? medicationNotes.value
        : this.medicationNotes,
    behaviourNotes: behaviourNotes.present
        ? behaviourNotes.value
        : this.behaviourNotes,
    paymentOfferedPkr: paymentOfferedPkr.present
        ? paymentOfferedPkr.value
        : this.paymentOfferedPkr,
    isFree: isFree ?? this.isFree,
    coverPhotoPath: coverPhotoPath.present
        ? coverPhotoPath.value
        : this.coverPhotoPath,
    photoCount: photoCount ?? this.photoCount,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ListingRow copyWithCompanion(ListingsCompanion data) {
    return ListingRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      species: data.species.present ? data.species.value : this.species,
      breed: data.breed.present ? data.breed.value : this.breed,
      ageMonths: data.ageMonths.present ? data.ageMonths.value : this.ageMonths,
      gender: data.gender.present ? data.gender.value : this.gender,
      city: data.city.present ? data.city.value : this.city,
      description: data.description.present
          ? data.description.value
          : this.description,
      pricePkr: data.pricePkr.present ? data.pricePkr.value : this.pricePkr,
      careFrom: data.careFrom.present ? data.careFrom.value : this.careFrom,
      careTo: data.careTo.present ? data.careTo.value : this.careTo,
      careRoutine: data.careRoutine.present
          ? data.careRoutine.value
          : this.careRoutine,
      medicationNotes: data.medicationNotes.present
          ? data.medicationNotes.value
          : this.medicationNotes,
      behaviourNotes: data.behaviourNotes.present
          ? data.behaviourNotes.value
          : this.behaviourNotes,
      paymentOfferedPkr: data.paymentOfferedPkr.present
          ? data.paymentOfferedPkr.value
          : this.paymentOfferedPkr,
      isFree: data.isFree.present ? data.isFree.value : this.isFree,
      coverPhotoPath: data.coverPhotoPath.present
          ? data.coverPhotoPath.value
          : this.coverPhotoPath,
      photoCount: data.photoCount.present
          ? data.photoCount.value
          : this.photoCount,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('ageMonths: $ageMonths, ')
          ..write('gender: $gender, ')
          ..write('city: $city, ')
          ..write('description: $description, ')
          ..write('pricePkr: $pricePkr, ')
          ..write('careFrom: $careFrom, ')
          ..write('careTo: $careTo, ')
          ..write('careRoutine: $careRoutine, ')
          ..write('medicationNotes: $medicationNotes, ')
          ..write('behaviourNotes: $behaviourNotes, ')
          ..write('paymentOfferedPkr: $paymentOfferedPkr, ')
          ..write('isFree: $isFree, ')
          ..write('coverPhotoPath: $coverPhotoPath, ')
          ..write('photoCount: $photoCount, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    ownerId,
    kind,
    title,
    species,
    breed,
    ageMonths,
    gender,
    city,
    description,
    pricePkr,
    careFrom,
    careTo,
    careRoutine,
    medicationNotes,
    behaviourNotes,
    paymentOfferedPkr,
    isFree,
    coverPhotoPath,
    photoCount,
    status,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.species == this.species &&
          other.breed == this.breed &&
          other.ageMonths == this.ageMonths &&
          other.gender == this.gender &&
          other.city == this.city &&
          other.description == this.description &&
          other.pricePkr == this.pricePkr &&
          other.careFrom == this.careFrom &&
          other.careTo == this.careTo &&
          other.careRoutine == this.careRoutine &&
          other.medicationNotes == this.medicationNotes &&
          other.behaviourNotes == this.behaviourNotes &&
          other.paymentOfferedPkr == this.paymentOfferedPkr &&
          other.isFree == this.isFree &&
          other.coverPhotoPath == this.coverPhotoPath &&
          other.photoCount == this.photoCount &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ListingsCompanion extends UpdateCompanion<ListingRow> {
  final Value<int> id;
  final Value<int> ownerId;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> species;
  final Value<String> breed;
  final Value<int?> ageMonths;
  final Value<String> gender;
  final Value<String> city;
  final Value<String> description;
  final Value<int?> pricePkr;
  final Value<DateTime?> careFrom;
  final Value<DateTime?> careTo;
  final Value<String?> careRoutine;
  final Value<String?> medicationNotes;
  final Value<String?> behaviourNotes;
  final Value<int?> paymentOfferedPkr;
  final Value<bool> isFree;
  final Value<String?> coverPhotoPath;
  final Value<int> photoCount;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ListingsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.species = const Value.absent(),
    this.breed = const Value.absent(),
    this.ageMonths = const Value.absent(),
    this.gender = const Value.absent(),
    this.city = const Value.absent(),
    this.description = const Value.absent(),
    this.pricePkr = const Value.absent(),
    this.careFrom = const Value.absent(),
    this.careTo = const Value.absent(),
    this.careRoutine = const Value.absent(),
    this.medicationNotes = const Value.absent(),
    this.behaviourNotes = const Value.absent(),
    this.paymentOfferedPkr = const Value.absent(),
    this.isFree = const Value.absent(),
    this.coverPhotoPath = const Value.absent(),
    this.photoCount = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ListingsCompanion.insert({
    this.id = const Value.absent(),
    required int ownerId,
    required String kind,
    required String title,
    required String species,
    this.breed = const Value.absent(),
    this.ageMonths = const Value.absent(),
    required String gender,
    required String city,
    required String description,
    this.pricePkr = const Value.absent(),
    this.careFrom = const Value.absent(),
    this.careTo = const Value.absent(),
    this.careRoutine = const Value.absent(),
    this.medicationNotes = const Value.absent(),
    this.behaviourNotes = const Value.absent(),
    this.paymentOfferedPkr = const Value.absent(),
    this.isFree = const Value.absent(),
    this.coverPhotoPath = const Value.absent(),
    this.photoCount = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : ownerId = Value(ownerId),
       kind = Value(kind),
       title = Value(title),
       species = Value(species),
       gender = Value(gender),
       city = Value(city),
       description = Value(description),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ListingRow> custom({
    Expression<int>? id,
    Expression<int>? ownerId,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? species,
    Expression<String>? breed,
    Expression<int>? ageMonths,
    Expression<String>? gender,
    Expression<String>? city,
    Expression<String>? description,
    Expression<int>? pricePkr,
    Expression<DateTime>? careFrom,
    Expression<DateTime>? careTo,
    Expression<String>? careRoutine,
    Expression<String>? medicationNotes,
    Expression<String>? behaviourNotes,
    Expression<int>? paymentOfferedPkr,
    Expression<bool>? isFree,
    Expression<String>? coverPhotoPath,
    Expression<int>? photoCount,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (species != null) 'species': species,
      if (breed != null) 'breed': breed,
      if (ageMonths != null) 'age_months': ageMonths,
      if (gender != null) 'gender': gender,
      if (city != null) 'city': city,
      if (description != null) 'description': description,
      if (pricePkr != null) 'price_pkr': pricePkr,
      if (careFrom != null) 'care_from': careFrom,
      if (careTo != null) 'care_to': careTo,
      if (careRoutine != null) 'care_routine': careRoutine,
      if (medicationNotes != null) 'medication_notes': medicationNotes,
      if (behaviourNotes != null) 'behaviour_notes': behaviourNotes,
      if (paymentOfferedPkr != null) 'payment_offered_pkr': paymentOfferedPkr,
      if (isFree != null) 'is_free': isFree,
      if (coverPhotoPath != null) 'cover_photo_path': coverPhotoPath,
      if (photoCount != null) 'photo_count': photoCount,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ListingsCompanion copyWith({
    Value<int>? id,
    Value<int>? ownerId,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? species,
    Value<String>? breed,
    Value<int?>? ageMonths,
    Value<String>? gender,
    Value<String>? city,
    Value<String>? description,
    Value<int?>? pricePkr,
    Value<DateTime?>? careFrom,
    Value<DateTime?>? careTo,
    Value<String?>? careRoutine,
    Value<String?>? medicationNotes,
    Value<String?>? behaviourNotes,
    Value<int?>? paymentOfferedPkr,
    Value<bool>? isFree,
    Value<String?>? coverPhotoPath,
    Value<int>? photoCount,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ListingsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      ageMonths: ageMonths ?? this.ageMonths,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      description: description ?? this.description,
      pricePkr: pricePkr ?? this.pricePkr,
      careFrom: careFrom ?? this.careFrom,
      careTo: careTo ?? this.careTo,
      careRoutine: careRoutine ?? this.careRoutine,
      medicationNotes: medicationNotes ?? this.medicationNotes,
      behaviourNotes: behaviourNotes ?? this.behaviourNotes,
      paymentOfferedPkr: paymentOfferedPkr ?? this.paymentOfferedPkr,
      isFree: isFree ?? this.isFree,
      coverPhotoPath: coverPhotoPath ?? this.coverPhotoPath,
      photoCount: photoCount ?? this.photoCount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<int>(ownerId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (species.present) {
      map['species'] = Variable<String>(species.value);
    }
    if (breed.present) {
      map['breed'] = Variable<String>(breed.value);
    }
    if (ageMonths.present) {
      map['age_months'] = Variable<int>(ageMonths.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (pricePkr.present) {
      map['price_pkr'] = Variable<int>(pricePkr.value);
    }
    if (careFrom.present) {
      map['care_from'] = Variable<DateTime>(careFrom.value);
    }
    if (careTo.present) {
      map['care_to'] = Variable<DateTime>(careTo.value);
    }
    if (careRoutine.present) {
      map['care_routine'] = Variable<String>(careRoutine.value);
    }
    if (medicationNotes.present) {
      map['medication_notes'] = Variable<String>(medicationNotes.value);
    }
    if (behaviourNotes.present) {
      map['behaviour_notes'] = Variable<String>(behaviourNotes.value);
    }
    if (paymentOfferedPkr.present) {
      map['payment_offered_pkr'] = Variable<int>(paymentOfferedPkr.value);
    }
    if (isFree.present) {
      map['is_free'] = Variable<bool>(isFree.value);
    }
    if (coverPhotoPath.present) {
      map['cover_photo_path'] = Variable<String>(coverPhotoPath.value);
    }
    if (photoCount.present) {
      map['photo_count'] = Variable<int>(photoCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('species: $species, ')
          ..write('breed: $breed, ')
          ..write('ageMonths: $ageMonths, ')
          ..write('gender: $gender, ')
          ..write('city: $city, ')
          ..write('description: $description, ')
          ..write('pricePkr: $pricePkr, ')
          ..write('careFrom: $careFrom, ')
          ..write('careTo: $careTo, ')
          ..write('careRoutine: $careRoutine, ')
          ..write('medicationNotes: $medicationNotes, ')
          ..write('behaviourNotes: $behaviourNotes, ')
          ..write('paymentOfferedPkr: $paymentOfferedPkr, ')
          ..write('isFree: $isFree, ')
          ..write('coverPhotoPath: $coverPhotoPath, ')
          ..write('photoCount: $photoCount, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ListingPhotosTable extends ListingPhotos
    with TableInfo<$ListingPhotosTable, ListingPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, listingId, path, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $ListingPhotosTable createAlias(String alias) {
    return $ListingPhotosTable(attachedDatabase, alias);
  }
}

class ListingPhoto extends DataClass implements Insertable<ListingPhoto> {
  final int id;
  final int listingId;
  final String path;
  final int position;
  const ListingPhoto({
    required this.id,
    required this.listingId,
    required this.path,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['path'] = Variable<String>(path);
    map['position'] = Variable<int>(position);
    return map;
  }

  ListingPhotosCompanion toCompanion(bool nullToAbsent) {
    return ListingPhotosCompanion(
      id: Value(id),
      listingId: Value(listingId),
      path: Value(path),
      position: Value(position),
    );
  }

  factory ListingPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingPhoto(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      path: serializer.fromJson<String>(json['path']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'path': serializer.toJson<String>(path),
      'position': serializer.toJson<int>(position),
    };
  }

  ListingPhoto copyWith({
    int? id,
    int? listingId,
    String? path,
    int? position,
  }) => ListingPhoto(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    path: path ?? this.path,
    position: position ?? this.position,
  );
  ListingPhoto copyWithCompanion(ListingPhotosCompanion data) {
    return ListingPhoto(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      path: data.path.present ? data.path.value : this.path,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingPhoto(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('path: $path, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, listingId, path, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingPhoto &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.path == this.path &&
          other.position == this.position);
}

class ListingPhotosCompanion extends UpdateCompanion<ListingPhoto> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<String> path;
  final Value<int> position;
  const ListingPhotosCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.path = const Value.absent(),
    this.position = const Value.absent(),
  });
  ListingPhotosCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required String path,
    required int position,
  }) : listingId = Value(listingId),
       path = Value(path),
       position = Value(position);
  static Insertable<ListingPhoto> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<String>? path,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (path != null) 'path': path,
      if (position != null) 'position': position,
    });
  }

  ListingPhotosCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<String>? path,
    Value<int>? position,
  }) {
    return ListingPhotosCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      path: path ?? this.path,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingPhotosCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('path: $path, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $ListingVideosTable extends ListingVideos
    with TableInfo<$ListingVideosTable, ListingVideoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListingVideosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _thumbnailPathMeta = const VerificationMeta(
    'thumbnailPath',
  );
  @override
  late final GeneratedColumn<String> thumbnailPath = GeneratedColumn<String>(
    'thumbnail_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    path,
    thumbnailPath,
    durationMs,
    sizeBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listing_videos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListingVideoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('thumbnail_path')) {
      context.handle(
        _thumbnailPathMeta,
        thumbnailPath.isAcceptableOrUnknown(
          data['thumbnail_path']!,
          _thumbnailPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_thumbnailPathMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListingVideoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListingVideoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      thumbnailPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thumbnail_path'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
    );
  }

  @override
  $ListingVideosTable createAlias(String alias) {
    return $ListingVideosTable(attachedDatabase, alias);
  }
}

class ListingVideoRow extends DataClass implements Insertable<ListingVideoRow> {
  final int id;
  final int listingId;
  final String path;
  final String thumbnailPath;
  final int durationMs;
  final int sizeBytes;
  const ListingVideoRow({
    required this.id,
    required this.listingId,
    required this.path,
    required this.thumbnailPath,
    required this.durationMs,
    required this.sizeBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['path'] = Variable<String>(path);
    map['thumbnail_path'] = Variable<String>(thumbnailPath);
    map['duration_ms'] = Variable<int>(durationMs);
    map['size_bytes'] = Variable<int>(sizeBytes);
    return map;
  }

  ListingVideosCompanion toCompanion(bool nullToAbsent) {
    return ListingVideosCompanion(
      id: Value(id),
      listingId: Value(listingId),
      path: Value(path),
      thumbnailPath: Value(thumbnailPath),
      durationMs: Value(durationMs),
      sizeBytes: Value(sizeBytes),
    );
  }

  factory ListingVideoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListingVideoRow(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      path: serializer.fromJson<String>(json['path']),
      thumbnailPath: serializer.fromJson<String>(json['thumbnailPath']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'path': serializer.toJson<String>(path),
      'thumbnailPath': serializer.toJson<String>(thumbnailPath),
      'durationMs': serializer.toJson<int>(durationMs),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
    };
  }

  ListingVideoRow copyWith({
    int? id,
    int? listingId,
    String? path,
    String? thumbnailPath,
    int? durationMs,
    int? sizeBytes,
  }) => ListingVideoRow(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    path: path ?? this.path,
    thumbnailPath: thumbnailPath ?? this.thumbnailPath,
    durationMs: durationMs ?? this.durationMs,
    sizeBytes: sizeBytes ?? this.sizeBytes,
  );
  ListingVideoRow copyWithCompanion(ListingVideosCompanion data) {
    return ListingVideoRow(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      path: data.path.present ? data.path.value : this.path,
      thumbnailPath: data.thumbnailPath.present
          ? data.thumbnailPath.value
          : this.thumbnailPath,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListingVideoRow(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('path: $path, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, listingId, path, thumbnailPath, durationMs, sizeBytes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListingVideoRow &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.path == this.path &&
          other.thumbnailPath == this.thumbnailPath &&
          other.durationMs == this.durationMs &&
          other.sizeBytes == this.sizeBytes);
}

class ListingVideosCompanion extends UpdateCompanion<ListingVideoRow> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<String> path;
  final Value<String> thumbnailPath;
  final Value<int> durationMs;
  final Value<int> sizeBytes;
  const ListingVideosCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.path = const Value.absent(),
    this.thumbnailPath = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.sizeBytes = const Value.absent(),
  });
  ListingVideosCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required String path,
    required String thumbnailPath,
    required int durationMs,
    required int sizeBytes,
  }) : listingId = Value(listingId),
       path = Value(path),
       thumbnailPath = Value(thumbnailPath),
       durationMs = Value(durationMs),
       sizeBytes = Value(sizeBytes);
  static Insertable<ListingVideoRow> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<String>? path,
    Expression<String>? thumbnailPath,
    Expression<int>? durationMs,
    Expression<int>? sizeBytes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (path != null) 'path': path,
      if (thumbnailPath != null) 'thumbnail_path': thumbnailPath,
      if (durationMs != null) 'duration_ms': durationMs,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
    });
  }

  ListingVideosCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<String>? path,
    Value<String>? thumbnailPath,
    Value<int>? durationMs,
    Value<int>? sizeBytes,
  }) {
    return ListingVideosCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      path: path ?? this.path,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      durationMs: durationMs ?? this.durationMs,
      sizeBytes: sizeBytes ?? this.sizeBytes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (thumbnailPath.present) {
      map['thumbnail_path'] = Variable<String>(thumbnailPath.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListingVideosCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('path: $path, ')
          ..write('thumbnailPath: $thumbnailPath, ')
          ..write('durationMs: $durationMs, ')
          ..write('sizeBytes: $sizeBytes')
          ..write(')'))
        .toString();
  }
}

class $CareOffersTable extends CareOffers
    with TableInfo<$CareOffersTable, CareOfferRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareOffersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _caretakerIdMeta = const VerificationMeta(
    'caretakerId',
  );
  @override
  late final GeneratedColumn<int> caretakerId = GeneratedColumn<int>(
    'caretaker_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 1000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _experienceMeta = const VerificationMeta(
    'experience',
  );
  @override
  late final GeneratedColumn<String> experience = GeneratedColumn<String>(
    'experience',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 40),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _availabilityMeta = const VerificationMeta(
    'availability',
  );
  @override
  late final GeneratedColumn<String> availability = GeneratedColumn<String>(
    'availability',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proposedPricePkrMeta = const VerificationMeta(
    'proposedPricePkr',
  );
  @override
  late final GeneratedColumn<int> proposedPricePkr = GeneratedColumn<int>(
    'proposed_price_pkr',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    caretakerId,
    message,
    experience,
    availability,
    proposedPricePkr,
    status,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_offers';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareOfferRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('caretaker_id')) {
      context.handle(
        _caretakerIdMeta,
        caretakerId.isAcceptableOrUnknown(
          data['caretaker_id']!,
          _caretakerIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caretakerIdMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('experience')) {
      context.handle(
        _experienceMeta,
        experience.isAcceptableOrUnknown(data['experience']!, _experienceMeta),
      );
    } else if (isInserting) {
      context.missing(_experienceMeta);
    }
    if (data.containsKey('availability')) {
      context.handle(
        _availabilityMeta,
        availability.isAcceptableOrUnknown(
          data['availability']!,
          _availabilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_availabilityMeta);
    }
    if (data.containsKey('proposed_price_pkr')) {
      context.handle(
        _proposedPricePkrMeta,
        proposedPricePkr.isAcceptableOrUnknown(
          data['proposed_price_pkr']!,
          _proposedPricePkrMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {listingId, caretakerId},
  ];
  @override
  CareOfferRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareOfferRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      caretakerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}caretaker_id'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      experience: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}experience'],
      )!,
      availability: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}availability'],
      )!,
      proposedPricePkr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}proposed_price_pkr'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CareOffersTable createAlias(String alias) {
    return $CareOffersTable(attachedDatabase, alias);
  }
}

class CareOfferRow extends DataClass implements Insertable<CareOfferRow> {
  final int id;
  final int listingId;
  final int caretakerId;
  final String message;
  final String experience;
  final String availability;
  final int? proposedPricePkr;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CareOfferRow({
    required this.id,
    required this.listingId,
    required this.caretakerId,
    required this.message,
    required this.experience,
    required this.availability,
    this.proposedPricePkr,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['caretaker_id'] = Variable<int>(caretakerId);
    map['message'] = Variable<String>(message);
    map['experience'] = Variable<String>(experience);
    map['availability'] = Variable<String>(availability);
    if (!nullToAbsent || proposedPricePkr != null) {
      map['proposed_price_pkr'] = Variable<int>(proposedPricePkr);
    }
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CareOffersCompanion toCompanion(bool nullToAbsent) {
    return CareOffersCompanion(
      id: Value(id),
      listingId: Value(listingId),
      caretakerId: Value(caretakerId),
      message: Value(message),
      experience: Value(experience),
      availability: Value(availability),
      proposedPricePkr: proposedPricePkr == null && nullToAbsent
          ? const Value.absent()
          : Value(proposedPricePkr),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CareOfferRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareOfferRow(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      caretakerId: serializer.fromJson<int>(json['caretakerId']),
      message: serializer.fromJson<String>(json['message']),
      experience: serializer.fromJson<String>(json['experience']),
      availability: serializer.fromJson<String>(json['availability']),
      proposedPricePkr: serializer.fromJson<int?>(json['proposedPricePkr']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'caretakerId': serializer.toJson<int>(caretakerId),
      'message': serializer.toJson<String>(message),
      'experience': serializer.toJson<String>(experience),
      'availability': serializer.toJson<String>(availability),
      'proposedPricePkr': serializer.toJson<int?>(proposedPricePkr),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CareOfferRow copyWith({
    int? id,
    int? listingId,
    int? caretakerId,
    String? message,
    String? experience,
    String? availability,
    Value<int?> proposedPricePkr = const Value.absent(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CareOfferRow(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    caretakerId: caretakerId ?? this.caretakerId,
    message: message ?? this.message,
    experience: experience ?? this.experience,
    availability: availability ?? this.availability,
    proposedPricePkr: proposedPricePkr.present
        ? proposedPricePkr.value
        : this.proposedPricePkr,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CareOfferRow copyWithCompanion(CareOffersCompanion data) {
    return CareOfferRow(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      caretakerId: data.caretakerId.present
          ? data.caretakerId.value
          : this.caretakerId,
      message: data.message.present ? data.message.value : this.message,
      experience: data.experience.present
          ? data.experience.value
          : this.experience,
      availability: data.availability.present
          ? data.availability.value
          : this.availability,
      proposedPricePkr: data.proposedPricePkr.present
          ? data.proposedPricePkr.value
          : this.proposedPricePkr,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareOfferRow(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('caretakerId: $caretakerId, ')
          ..write('message: $message, ')
          ..write('experience: $experience, ')
          ..write('availability: $availability, ')
          ..write('proposedPricePkr: $proposedPricePkr, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    listingId,
    caretakerId,
    message,
    experience,
    availability,
    proposedPricePkr,
    status,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareOfferRow &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.caretakerId == this.caretakerId &&
          other.message == this.message &&
          other.experience == this.experience &&
          other.availability == this.availability &&
          other.proposedPricePkr == this.proposedPricePkr &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CareOffersCompanion extends UpdateCompanion<CareOfferRow> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> caretakerId;
  final Value<String> message;
  final Value<String> experience;
  final Value<String> availability;
  final Value<int?> proposedPricePkr;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CareOffersCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.caretakerId = const Value.absent(),
    this.message = const Value.absent(),
    this.experience = const Value.absent(),
    this.availability = const Value.absent(),
    this.proposedPricePkr = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CareOffersCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int caretakerId,
    required String message,
    required String experience,
    required String availability,
    this.proposedPricePkr = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : listingId = Value(listingId),
       caretakerId = Value(caretakerId),
       message = Value(message),
       experience = Value(experience),
       availability = Value(availability),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CareOfferRow> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? caretakerId,
    Expression<String>? message,
    Expression<String>? experience,
    Expression<String>? availability,
    Expression<int>? proposedPricePkr,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (caretakerId != null) 'caretaker_id': caretakerId,
      if (message != null) 'message': message,
      if (experience != null) 'experience': experience,
      if (availability != null) 'availability': availability,
      if (proposedPricePkr != null) 'proposed_price_pkr': proposedPricePkr,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CareOffersCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? caretakerId,
    Value<String>? message,
    Value<String>? experience,
    Value<String>? availability,
    Value<int?>? proposedPricePkr,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CareOffersCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      caretakerId: caretakerId ?? this.caretakerId,
      message: message ?? this.message,
      experience: experience ?? this.experience,
      availability: availability ?? this.availability,
      proposedPricePkr: proposedPricePkr ?? this.proposedPricePkr,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (caretakerId.present) {
      map['caretaker_id'] = Variable<int>(caretakerId.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (experience.present) {
      map['experience'] = Variable<String>(experience.value);
    }
    if (availability.present) {
      map['availability'] = Variable<String>(availability.value);
    }
    if (proposedPricePkr.present) {
      map['proposed_price_pkr'] = Variable<int>(proposedPricePkr.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareOffersCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('caretakerId: $caretakerId, ')
          ..write('message: $message, ')
          ..write('experience: $experience, ')
          ..write('availability: $availability, ')
          ..write('proposedPricePkr: $proposedPricePkr, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [userId, listingId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, listingId};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final int userId;
  final int listingId;
  final DateTime createdAt;
  const Favorite({
    required this.userId,
    required this.listingId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<int>(userId);
    map['listing_id'] = Variable<int>(listingId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      userId: Value(userId),
      listingId: Value(listingId),
      createdAt: Value(createdAt),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      userId: serializer.fromJson<int>(json['userId']),
      listingId: serializer.fromJson<int>(json['listingId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<int>(userId),
      'listingId': serializer.toJson<int>(listingId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Favorite copyWith({int? userId, int? listingId, DateTime? createdAt}) =>
      Favorite(
        userId: userId ?? this.userId,
        listingId: listingId ?? this.listingId,
        createdAt: createdAt ?? this.createdAt,
      );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      userId: data.userId.present ? data.userId.value : this.userId,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('userId: $userId, ')
          ..write('listingId: $listingId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(userId, listingId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.userId == this.userId &&
          other.listingId == this.listingId &&
          other.createdAt == this.createdAt);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<int> userId;
  final Value<int> listingId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FavoritesCompanion({
    this.userId = const Value.absent(),
    this.listingId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoritesCompanion.insert({
    required int userId,
    required int listingId,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       listingId = Value(listingId),
       createdAt = Value(createdAt);
  static Insertable<Favorite> custom({
    Expression<int>? userId,
    Expression<int>? listingId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (listingId != null) 'listing_id': listingId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoritesCompanion copyWith({
    Value<int>? userId,
    Value<int>? listingId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FavoritesCompanion(
      userId: userId ?? this.userId,
      listingId: listingId ?? this.listingId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('userId: $userId, ')
          ..write('listingId: $listingId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConversationsTable extends Conversations
    with TableInfo<$ConversationsTable, Conversation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConversationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _buyerIdMeta = const VerificationMeta(
    'buyerId',
  );
  @override
  late final GeneratedColumn<int> buyerId = GeneratedColumn<int>(
    'buyer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sellerIdMeta = const VerificationMeta(
    'sellerId',
  );
  @override
  late final GeneratedColumn<int> sellerId = GeneratedColumn<int>(
    'seller_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastMessageAtMeta = const VerificationMeta(
    'lastMessageAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastMessageAt =
      GeneratedColumn<DateTime>(
        'last_message_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _lastMessageBodyMeta = const VerificationMeta(
    'lastMessageBody',
  );
  @override
  late final GeneratedColumn<String> lastMessageBody = GeneratedColumn<String>(
    'last_message_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMessageSenderIdMeta =
      const VerificationMeta('lastMessageSenderId');
  @override
  late final GeneratedColumn<int> lastMessageSenderId = GeneratedColumn<int>(
    'last_message_sender_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buyerUnreadMeta = const VerificationMeta(
    'buyerUnread',
  );
  @override
  late final GeneratedColumn<int> buyerUnread = GeneratedColumn<int>(
    'buyer_unread',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sellerUnreadMeta = const VerificationMeta(
    'sellerUnread',
  );
  @override
  late final GeneratedColumn<int> sellerUnread = GeneratedColumn<int>(
    'seller_unread',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _buyerDeletedAtMeta = const VerificationMeta(
    'buyerDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> buyerDeletedAt =
      GeneratedColumn<DateTime>(
        'buyer_deleted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sellerDeletedAtMeta = const VerificationMeta(
    'sellerDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> sellerDeletedAt =
      GeneratedColumn<DateTime>(
        'seller_deleted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _blockedByIdMeta = const VerificationMeta(
    'blockedById',
  );
  @override
  late final GeneratedColumn<int> blockedById = GeneratedColumn<int>(
    'blocked_by_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    buyerId,
    sellerId,
    createdAt,
    lastMessageAt,
    lastMessageBody,
    lastMessageSenderId,
    buyerUnread,
    sellerUnread,
    buyerDeletedAt,
    sellerDeletedAt,
    blockedById,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Conversation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('buyer_id')) {
      context.handle(
        _buyerIdMeta,
        buyerId.isAcceptableOrUnknown(data['buyer_id']!, _buyerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_buyerIdMeta);
    }
    if (data.containsKey('seller_id')) {
      context.handle(
        _sellerIdMeta,
        sellerId.isAcceptableOrUnknown(data['seller_id']!, _sellerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sellerIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_message_at')) {
      context.handle(
        _lastMessageAtMeta,
        lastMessageAt.isAcceptableOrUnknown(
          data['last_message_at']!,
          _lastMessageAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastMessageAtMeta);
    }
    if (data.containsKey('last_message_body')) {
      context.handle(
        _lastMessageBodyMeta,
        lastMessageBody.isAcceptableOrUnknown(
          data['last_message_body']!,
          _lastMessageBodyMeta,
        ),
      );
    }
    if (data.containsKey('last_message_sender_id')) {
      context.handle(
        _lastMessageSenderIdMeta,
        lastMessageSenderId.isAcceptableOrUnknown(
          data['last_message_sender_id']!,
          _lastMessageSenderIdMeta,
        ),
      );
    }
    if (data.containsKey('buyer_unread')) {
      context.handle(
        _buyerUnreadMeta,
        buyerUnread.isAcceptableOrUnknown(
          data['buyer_unread']!,
          _buyerUnreadMeta,
        ),
      );
    }
    if (data.containsKey('seller_unread')) {
      context.handle(
        _sellerUnreadMeta,
        sellerUnread.isAcceptableOrUnknown(
          data['seller_unread']!,
          _sellerUnreadMeta,
        ),
      );
    }
    if (data.containsKey('buyer_deleted_at')) {
      context.handle(
        _buyerDeletedAtMeta,
        buyerDeletedAt.isAcceptableOrUnknown(
          data['buyer_deleted_at']!,
          _buyerDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('seller_deleted_at')) {
      context.handle(
        _sellerDeletedAtMeta,
        sellerDeletedAt.isAcceptableOrUnknown(
          data['seller_deleted_at']!,
          _sellerDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('blocked_by_id')) {
      context.handle(
        _blockedByIdMeta,
        blockedById.isAcceptableOrUnknown(
          data['blocked_by_id']!,
          _blockedByIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {listingId, buyerId, sellerId},
  ];
  @override
  Conversation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Conversation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      buyerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}buyer_id'],
      )!,
      sellerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seller_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastMessageAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_message_at'],
      )!,
      lastMessageBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_message_body'],
      ),
      lastMessageSenderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_message_sender_id'],
      ),
      buyerUnread: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}buyer_unread'],
      )!,
      sellerUnread: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seller_unread'],
      )!,
      buyerDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}buyer_deleted_at'],
      ),
      sellerDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}seller_deleted_at'],
      ),
      blockedById: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blocked_by_id'],
      ),
    );
  }

  @override
  $ConversationsTable createAlias(String alias) {
    return $ConversationsTable(attachedDatabase, alias);
  }
}

class Conversation extends DataClass implements Insertable<Conversation> {
  final int id;
  final int listingId;
  final int buyerId;
  final int sellerId;
  final DateTime createdAt;
  final DateTime lastMessageAt;
  final String? lastMessageBody;
  final int? lastMessageSenderId;
  final int buyerUnread;
  final int sellerUnread;
  final DateTime? buyerDeletedAt;
  final DateTime? sellerDeletedAt;
  final int? blockedById;
  const Conversation({
    required this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    required this.createdAt,
    required this.lastMessageAt,
    this.lastMessageBody,
    this.lastMessageSenderId,
    required this.buyerUnread,
    required this.sellerUnread,
    this.buyerDeletedAt,
    this.sellerDeletedAt,
    this.blockedById,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['buyer_id'] = Variable<int>(buyerId);
    map['seller_id'] = Variable<int>(sellerId);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['last_message_at'] = Variable<DateTime>(lastMessageAt);
    if (!nullToAbsent || lastMessageBody != null) {
      map['last_message_body'] = Variable<String>(lastMessageBody);
    }
    if (!nullToAbsent || lastMessageSenderId != null) {
      map['last_message_sender_id'] = Variable<int>(lastMessageSenderId);
    }
    map['buyer_unread'] = Variable<int>(buyerUnread);
    map['seller_unread'] = Variable<int>(sellerUnread);
    if (!nullToAbsent || buyerDeletedAt != null) {
      map['buyer_deleted_at'] = Variable<DateTime>(buyerDeletedAt);
    }
    if (!nullToAbsent || sellerDeletedAt != null) {
      map['seller_deleted_at'] = Variable<DateTime>(sellerDeletedAt);
    }
    if (!nullToAbsent || blockedById != null) {
      map['blocked_by_id'] = Variable<int>(blockedById);
    }
    return map;
  }

  ConversationsCompanion toCompanion(bool nullToAbsent) {
    return ConversationsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      buyerId: Value(buyerId),
      sellerId: Value(sellerId),
      createdAt: Value(createdAt),
      lastMessageAt: Value(lastMessageAt),
      lastMessageBody: lastMessageBody == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageBody),
      lastMessageSenderId: lastMessageSenderId == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageSenderId),
      buyerUnread: Value(buyerUnread),
      sellerUnread: Value(sellerUnread),
      buyerDeletedAt: buyerDeletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(buyerDeletedAt),
      sellerDeletedAt: sellerDeletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(sellerDeletedAt),
      blockedById: blockedById == null && nullToAbsent
          ? const Value.absent()
          : Value(blockedById),
    );
  }

  factory Conversation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Conversation(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      buyerId: serializer.fromJson<int>(json['buyerId']),
      sellerId: serializer.fromJson<int>(json['sellerId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastMessageAt: serializer.fromJson<DateTime>(json['lastMessageAt']),
      lastMessageBody: serializer.fromJson<String?>(json['lastMessageBody']),
      lastMessageSenderId: serializer.fromJson<int?>(
        json['lastMessageSenderId'],
      ),
      buyerUnread: serializer.fromJson<int>(json['buyerUnread']),
      sellerUnread: serializer.fromJson<int>(json['sellerUnread']),
      buyerDeletedAt: serializer.fromJson<DateTime?>(json['buyerDeletedAt']),
      sellerDeletedAt: serializer.fromJson<DateTime?>(json['sellerDeletedAt']),
      blockedById: serializer.fromJson<int?>(json['blockedById']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'buyerId': serializer.toJson<int>(buyerId),
      'sellerId': serializer.toJson<int>(sellerId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastMessageAt': serializer.toJson<DateTime>(lastMessageAt),
      'lastMessageBody': serializer.toJson<String?>(lastMessageBody),
      'lastMessageSenderId': serializer.toJson<int?>(lastMessageSenderId),
      'buyerUnread': serializer.toJson<int>(buyerUnread),
      'sellerUnread': serializer.toJson<int>(sellerUnread),
      'buyerDeletedAt': serializer.toJson<DateTime?>(buyerDeletedAt),
      'sellerDeletedAt': serializer.toJson<DateTime?>(sellerDeletedAt),
      'blockedById': serializer.toJson<int?>(blockedById),
    };
  }

  Conversation copyWith({
    int? id,
    int? listingId,
    int? buyerId,
    int? sellerId,
    DateTime? createdAt,
    DateTime? lastMessageAt,
    Value<String?> lastMessageBody = const Value.absent(),
    Value<int?> lastMessageSenderId = const Value.absent(),
    int? buyerUnread,
    int? sellerUnread,
    Value<DateTime?> buyerDeletedAt = const Value.absent(),
    Value<DateTime?> sellerDeletedAt = const Value.absent(),
    Value<int?> blockedById = const Value.absent(),
  }) => Conversation(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    buyerId: buyerId ?? this.buyerId,
    sellerId: sellerId ?? this.sellerId,
    createdAt: createdAt ?? this.createdAt,
    lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    lastMessageBody: lastMessageBody.present
        ? lastMessageBody.value
        : this.lastMessageBody,
    lastMessageSenderId: lastMessageSenderId.present
        ? lastMessageSenderId.value
        : this.lastMessageSenderId,
    buyerUnread: buyerUnread ?? this.buyerUnread,
    sellerUnread: sellerUnread ?? this.sellerUnread,
    buyerDeletedAt: buyerDeletedAt.present
        ? buyerDeletedAt.value
        : this.buyerDeletedAt,
    sellerDeletedAt: sellerDeletedAt.present
        ? sellerDeletedAt.value
        : this.sellerDeletedAt,
    blockedById: blockedById.present ? blockedById.value : this.blockedById,
  );
  Conversation copyWithCompanion(ConversationsCompanion data) {
    return Conversation(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      buyerId: data.buyerId.present ? data.buyerId.value : this.buyerId,
      sellerId: data.sellerId.present ? data.sellerId.value : this.sellerId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastMessageAt: data.lastMessageAt.present
          ? data.lastMessageAt.value
          : this.lastMessageAt,
      lastMessageBody: data.lastMessageBody.present
          ? data.lastMessageBody.value
          : this.lastMessageBody,
      lastMessageSenderId: data.lastMessageSenderId.present
          ? data.lastMessageSenderId.value
          : this.lastMessageSenderId,
      buyerUnread: data.buyerUnread.present
          ? data.buyerUnread.value
          : this.buyerUnread,
      sellerUnread: data.sellerUnread.present
          ? data.sellerUnread.value
          : this.sellerUnread,
      buyerDeletedAt: data.buyerDeletedAt.present
          ? data.buyerDeletedAt.value
          : this.buyerDeletedAt,
      sellerDeletedAt: data.sellerDeletedAt.present
          ? data.sellerDeletedAt.value
          : this.sellerDeletedAt,
      blockedById: data.blockedById.present
          ? data.blockedById.value
          : this.blockedById,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Conversation(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('buyerId: $buyerId, ')
          ..write('sellerId: $sellerId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('lastMessageBody: $lastMessageBody, ')
          ..write('lastMessageSenderId: $lastMessageSenderId, ')
          ..write('buyerUnread: $buyerUnread, ')
          ..write('sellerUnread: $sellerUnread, ')
          ..write('buyerDeletedAt: $buyerDeletedAt, ')
          ..write('sellerDeletedAt: $sellerDeletedAt, ')
          ..write('blockedById: $blockedById')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    listingId,
    buyerId,
    sellerId,
    createdAt,
    lastMessageAt,
    lastMessageBody,
    lastMessageSenderId,
    buyerUnread,
    sellerUnread,
    buyerDeletedAt,
    sellerDeletedAt,
    blockedById,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Conversation &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.buyerId == this.buyerId &&
          other.sellerId == this.sellerId &&
          other.createdAt == this.createdAt &&
          other.lastMessageAt == this.lastMessageAt &&
          other.lastMessageBody == this.lastMessageBody &&
          other.lastMessageSenderId == this.lastMessageSenderId &&
          other.buyerUnread == this.buyerUnread &&
          other.sellerUnread == this.sellerUnread &&
          other.buyerDeletedAt == this.buyerDeletedAt &&
          other.sellerDeletedAt == this.sellerDeletedAt &&
          other.blockedById == this.blockedById);
}

class ConversationsCompanion extends UpdateCompanion<Conversation> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> buyerId;
  final Value<int> sellerId;
  final Value<DateTime> createdAt;
  final Value<DateTime> lastMessageAt;
  final Value<String?> lastMessageBody;
  final Value<int?> lastMessageSenderId;
  final Value<int> buyerUnread;
  final Value<int> sellerUnread;
  final Value<DateTime?> buyerDeletedAt;
  final Value<DateTime?> sellerDeletedAt;
  final Value<int?> blockedById;
  const ConversationsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.buyerId = const Value.absent(),
    this.sellerId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastMessageAt = const Value.absent(),
    this.lastMessageBody = const Value.absent(),
    this.lastMessageSenderId = const Value.absent(),
    this.buyerUnread = const Value.absent(),
    this.sellerUnread = const Value.absent(),
    this.buyerDeletedAt = const Value.absent(),
    this.sellerDeletedAt = const Value.absent(),
    this.blockedById = const Value.absent(),
  });
  ConversationsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int buyerId,
    required int sellerId,
    required DateTime createdAt,
    required DateTime lastMessageAt,
    this.lastMessageBody = const Value.absent(),
    this.lastMessageSenderId = const Value.absent(),
    this.buyerUnread = const Value.absent(),
    this.sellerUnread = const Value.absent(),
    this.buyerDeletedAt = const Value.absent(),
    this.sellerDeletedAt = const Value.absent(),
    this.blockedById = const Value.absent(),
  }) : listingId = Value(listingId),
       buyerId = Value(buyerId),
       sellerId = Value(sellerId),
       createdAt = Value(createdAt),
       lastMessageAt = Value(lastMessageAt);
  static Insertable<Conversation> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? buyerId,
    Expression<int>? sellerId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastMessageAt,
    Expression<String>? lastMessageBody,
    Expression<int>? lastMessageSenderId,
    Expression<int>? buyerUnread,
    Expression<int>? sellerUnread,
    Expression<DateTime>? buyerDeletedAt,
    Expression<DateTime>? sellerDeletedAt,
    Expression<int>? blockedById,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (buyerId != null) 'buyer_id': buyerId,
      if (sellerId != null) 'seller_id': sellerId,
      if (createdAt != null) 'created_at': createdAt,
      if (lastMessageAt != null) 'last_message_at': lastMessageAt,
      if (lastMessageBody != null) 'last_message_body': lastMessageBody,
      if (lastMessageSenderId != null)
        'last_message_sender_id': lastMessageSenderId,
      if (buyerUnread != null) 'buyer_unread': buyerUnread,
      if (sellerUnread != null) 'seller_unread': sellerUnread,
      if (buyerDeletedAt != null) 'buyer_deleted_at': buyerDeletedAt,
      if (sellerDeletedAt != null) 'seller_deleted_at': sellerDeletedAt,
      if (blockedById != null) 'blocked_by_id': blockedById,
    });
  }

  ConversationsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? buyerId,
    Value<int>? sellerId,
    Value<DateTime>? createdAt,
    Value<DateTime>? lastMessageAt,
    Value<String?>? lastMessageBody,
    Value<int?>? lastMessageSenderId,
    Value<int>? buyerUnread,
    Value<int>? sellerUnread,
    Value<DateTime?>? buyerDeletedAt,
    Value<DateTime?>? sellerDeletedAt,
    Value<int?>? blockedById,
  }) {
    return ConversationsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      buyerId: buyerId ?? this.buyerId,
      sellerId: sellerId ?? this.sellerId,
      createdAt: createdAt ?? this.createdAt,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      lastMessageBody: lastMessageBody ?? this.lastMessageBody,
      lastMessageSenderId: lastMessageSenderId ?? this.lastMessageSenderId,
      buyerUnread: buyerUnread ?? this.buyerUnread,
      sellerUnread: sellerUnread ?? this.sellerUnread,
      buyerDeletedAt: buyerDeletedAt ?? this.buyerDeletedAt,
      sellerDeletedAt: sellerDeletedAt ?? this.sellerDeletedAt,
      blockedById: blockedById ?? this.blockedById,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (buyerId.present) {
      map['buyer_id'] = Variable<int>(buyerId.value);
    }
    if (sellerId.present) {
      map['seller_id'] = Variable<int>(sellerId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastMessageAt.present) {
      map['last_message_at'] = Variable<DateTime>(lastMessageAt.value);
    }
    if (lastMessageBody.present) {
      map['last_message_body'] = Variable<String>(lastMessageBody.value);
    }
    if (lastMessageSenderId.present) {
      map['last_message_sender_id'] = Variable<int>(lastMessageSenderId.value);
    }
    if (buyerUnread.present) {
      map['buyer_unread'] = Variable<int>(buyerUnread.value);
    }
    if (sellerUnread.present) {
      map['seller_unread'] = Variable<int>(sellerUnread.value);
    }
    if (buyerDeletedAt.present) {
      map['buyer_deleted_at'] = Variable<DateTime>(buyerDeletedAt.value);
    }
    if (sellerDeletedAt.present) {
      map['seller_deleted_at'] = Variable<DateTime>(sellerDeletedAt.value);
    }
    if (blockedById.present) {
      map['blocked_by_id'] = Variable<int>(blockedById.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversationsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('buyerId: $buyerId, ')
          ..write('sellerId: $sellerId, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('lastMessageBody: $lastMessageBody, ')
          ..write('lastMessageSenderId: $lastMessageSenderId, ')
          ..write('buyerUnread: $buyerUnread, ')
          ..write('sellerUnread: $sellerUnread, ')
          ..write('buyerDeletedAt: $buyerDeletedAt, ')
          ..write('sellerDeletedAt: $sellerDeletedAt, ')
          ..write('blockedById: $blockedById')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages with TableInfo<$MessagesTable, Message> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _conversationIdMeta = const VerificationMeta(
    'conversationId',
  );
  @override
  late final GeneratedColumn<int> conversationId = GeneratedColumn<int>(
    'conversation_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES conversations (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _senderIdMeta = const VerificationMeta(
    'senderId',
  );
  @override
  late final GeneratedColumn<int> senderId = GeneratedColumn<int>(
    'sender_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 2000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    conversationId,
    senderId,
    body,
    createdAt,
    readAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Message> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
        _conversationIdMeta,
        conversationId.isAcceptableOrUnknown(
          data['conversation_id']!,
          _conversationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('sender_id')) {
      context.handle(
        _senderIdMeta,
        senderId.isAcceptableOrUnknown(data['sender_id']!, _senderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_senderIdMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Message map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Message(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      conversationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conversation_id'],
      )!,
      senderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sender_id'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      ),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }
}

class Message extends DataClass implements Insertable<Message> {
  final int id;
  final int conversationId;
  final int senderId;
  final String body;
  final DateTime createdAt;
  final DateTime? readAt;
  const Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.createdAt,
    this.readAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['conversation_id'] = Variable<int>(conversationId);
    map['sender_id'] = Variable<int>(senderId);
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || readAt != null) {
      map['read_at'] = Variable<DateTime>(readAt);
    }
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      senderId: Value(senderId),
      body: Value(body),
      createdAt: Value(createdAt),
      readAt: readAt == null && nullToAbsent
          ? const Value.absent()
          : Value(readAt),
    );
  }

  factory Message.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Message(
      id: serializer.fromJson<int>(json['id']),
      conversationId: serializer.fromJson<int>(json['conversationId']),
      senderId: serializer.fromJson<int>(json['senderId']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      readAt: serializer.fromJson<DateTime?>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'conversationId': serializer.toJson<int>(conversationId),
      'senderId': serializer.toJson<int>(senderId),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'readAt': serializer.toJson<DateTime?>(readAt),
    };
  }

  Message copyWith({
    int? id,
    int? conversationId,
    int? senderId,
    String? body,
    DateTime? createdAt,
    Value<DateTime?> readAt = const Value.absent(),
  }) => Message(
    id: id ?? this.id,
    conversationId: conversationId ?? this.conversationId,
    senderId: senderId ?? this.senderId,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
    readAt: readAt.present ? readAt.value : this.readAt,
  );
  Message copyWithCompanion(MessagesCompanion data) {
    return Message(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      senderId: data.senderId.present ? data.senderId.value : this.senderId,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Message(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('senderId: $senderId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, conversationId, senderId, body, createdAt, readAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Message &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.senderId == this.senderId &&
          other.body == this.body &&
          other.createdAt == this.createdAt &&
          other.readAt == this.readAt);
}

class MessagesCompanion extends UpdateCompanion<Message> {
  final Value<int> id;
  final Value<int> conversationId;
  final Value<int> senderId;
  final Value<String> body;
  final Value<DateTime> createdAt;
  final Value<DateTime?> readAt;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.senderId = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.readAt = const Value.absent(),
  });
  MessagesCompanion.insert({
    this.id = const Value.absent(),
    required int conversationId,
    required int senderId,
    required String body,
    required DateTime createdAt,
    this.readAt = const Value.absent(),
  }) : conversationId = Value(conversationId),
       senderId = Value(senderId),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<Message> custom({
    Expression<int>? id,
    Expression<int>? conversationId,
    Expression<int>? senderId,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? readAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (senderId != null) 'sender_id': senderId,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
      if (readAt != null) 'read_at': readAt,
    });
  }

  MessagesCompanion copyWith({
    Value<int>? id,
    Value<int>? conversationId,
    Value<int>? senderId,
    Value<String>? body,
    Value<DateTime>? createdAt,
    Value<DateTime?>? readAt,
  }) {
    return MessagesCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      readAt: readAt ?? this.readAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<int>(conversationId.value);
    }
    if (senderId.present) {
      map['sender_id'] = Variable<int>(senderId.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('senderId: $senderId, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }
}

class $ReportsTable extends Reports with TableInfo<$ReportsTable, Report> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listingIdMeta = const VerificationMeta(
    'listingId',
  );
  @override
  late final GeneratedColumn<int> listingId = GeneratedColumn<int>(
    'listing_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listings (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _reporterIdMeta = const VerificationMeta(
    'reporterId',
  );
  @override
  late final GeneratedColumn<int> reporterId = GeneratedColumn<int>(
    'reporter_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES users (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 500),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listingId,
    reporterId,
    reason,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<Report> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('listing_id')) {
      context.handle(
        _listingIdMeta,
        listingId.isAcceptableOrUnknown(data['listing_id']!, _listingIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listingIdMeta);
    }
    if (data.containsKey('reporter_id')) {
      context.handle(
        _reporterIdMeta,
        reporterId.isAcceptableOrUnknown(data['reporter_id']!, _reporterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reporterIdMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Report map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Report(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listingId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}listing_id'],
      )!,
      reporterId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reporter_id'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ReportsTable createAlias(String alias) {
    return $ReportsTable(attachedDatabase, alias);
  }
}

class Report extends DataClass implements Insertable<Report> {
  final int id;
  final int listingId;
  final int reporterId;
  final String reason;
  final String? note;
  final DateTime createdAt;
  const Report({
    required this.id,
    required this.listingId,
    required this.reporterId,
    required this.reason,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['listing_id'] = Variable<int>(listingId);
    map['reporter_id'] = Variable<int>(reporterId);
    map['reason'] = Variable<String>(reason);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ReportsCompanion toCompanion(bool nullToAbsent) {
    return ReportsCompanion(
      id: Value(id),
      listingId: Value(listingId),
      reporterId: Value(reporterId),
      reason: Value(reason),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory Report.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Report(
      id: serializer.fromJson<int>(json['id']),
      listingId: serializer.fromJson<int>(json['listingId']),
      reporterId: serializer.fromJson<int>(json['reporterId']),
      reason: serializer.fromJson<String>(json['reason']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listingId': serializer.toJson<int>(listingId),
      'reporterId': serializer.toJson<int>(reporterId),
      'reason': serializer.toJson<String>(reason),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Report copyWith({
    int? id,
    int? listingId,
    int? reporterId,
    String? reason,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => Report(
    id: id ?? this.id,
    listingId: listingId ?? this.listingId,
    reporterId: reporterId ?? this.reporterId,
    reason: reason ?? this.reason,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  Report copyWithCompanion(ReportsCompanion data) {
    return Report(
      id: data.id.present ? data.id.value : this.id,
      listingId: data.listingId.present ? data.listingId.value : this.listingId,
      reporterId: data.reporterId.present
          ? data.reporterId.value
          : this.reporterId,
      reason: data.reason.present ? data.reason.value : this.reason,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Report(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('reporterId: $reporterId, ')
          ..write('reason: $reason, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, listingId, reporterId, reason, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Report &&
          other.id == this.id &&
          other.listingId == this.listingId &&
          other.reporterId == this.reporterId &&
          other.reason == this.reason &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class ReportsCompanion extends UpdateCompanion<Report> {
  final Value<int> id;
  final Value<int> listingId;
  final Value<int> reporterId;
  final Value<String> reason;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const ReportsCompanion({
    this.id = const Value.absent(),
    this.listingId = const Value.absent(),
    this.reporterId = const Value.absent(),
    this.reason = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ReportsCompanion.insert({
    this.id = const Value.absent(),
    required int listingId,
    required int reporterId,
    required String reason,
    this.note = const Value.absent(),
    required DateTime createdAt,
  }) : listingId = Value(listingId),
       reporterId = Value(reporterId),
       reason = Value(reason),
       createdAt = Value(createdAt);
  static Insertable<Report> custom({
    Expression<int>? id,
    Expression<int>? listingId,
    Expression<int>? reporterId,
    Expression<String>? reason,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listingId != null) 'listing_id': listingId,
      if (reporterId != null) 'reporter_id': reporterId,
      if (reason != null) 'reason': reason,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ReportsCompanion copyWith({
    Value<int>? id,
    Value<int>? listingId,
    Value<int>? reporterId,
    Value<String>? reason,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return ReportsCompanion(
      id: id ?? this.id,
      listingId: listingId ?? this.listingId,
      reporterId: reporterId ?? this.reporterId,
      reason: reason ?? this.reason,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listingId.present) {
      map['listing_id'] = Variable<int>(listingId.value);
    }
    if (reporterId.present) {
      map['reporter_id'] = Variable<int>(reporterId.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReportsCompanion(')
          ..write('id: $id, ')
          ..write('listingId: $listingId, ')
          ..write('reporterId: $reporterId, ')
          ..write('reason: $reason, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SavedDevicesTable savedDevices = $SavedDevicesTable(this);
  late final $ListingsTable listings = $ListingsTable(this);
  late final $ListingPhotosTable listingPhotos = $ListingPhotosTable(this);
  late final $ListingVideosTable listingVideos = $ListingVideosTable(this);
  late final $CareOffersTable careOffers = $CareOffersTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $ConversationsTable conversations = $ConversationsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final $ReportsTable reports = $ReportsTable(this);
  late final Index listingsKindCreated = Index(
    'listings_kind_created',
    'CREATE INDEX listings_kind_created ON listings (kind, created_at)',
  );
  late final Index listingsSpecies = Index(
    'listings_species',
    'CREATE INDEX listings_species ON listings (species)',
  );
  late final Index listingsCity = Index(
    'listings_city',
    'CREATE INDEX listings_city ON listings (city)',
  );
  late final Index listingsPrice = Index(
    'listings_price',
    'CREATE INDEX listings_price ON listings (price_pkr)',
  );
  late final Index careOffersListingStatus = Index(
    'care_offers_listing_status',
    'CREATE INDEX care_offers_listing_status ON care_offers (listing_id, status)',
  );
  late final Index careOffersCaretaker = Index(
    'care_offers_caretaker',
    'CREATE INDEX care_offers_caretaker ON care_offers (caretaker_id)',
  );
  late final Index conversationsLastMessage = Index(
    'conversations_last_message',
    'CREATE INDEX conversations_last_message ON conversations (last_message_at)',
  );
  late final Index messagesConversationCreated = Index(
    'messages_conversation_created',
    'CREATE INDEX messages_conversation_created ON messages (conversation_id, created_at)',
  );
  late final AuthDao authDao = AuthDao(this as AppDatabase);
  late final ListingsDao listingsDao = ListingsDao(this as AppDatabase);
  late final ChatDao chatDao = ChatDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    sessions,
    savedDevices,
    listings,
    listingPhotos,
    listingVideos,
    careOffers,
    favorites,
    conversations,
    messages,
    reports,
    listingsKindCreated,
    listingsSpecies,
    listingsCity,
    listingsPrice,
    careOffersListingStatus,
    careOffersCaretaker,
    conversationsLastMessage,
    messagesConversationCreated,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('saved_accounts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_photos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('listing_videos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('care_offers', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('care_offers', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('favorites', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('favorites', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('conversations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('conversations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('conversations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'conversations',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'listings',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reports', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'users',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reports', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  required String name,
  required String email,
  required String phone,
  required String passwordHash,
  required String passwordSalt,
  required int passwordIterations,
  Value<String?> avatarPath,
  required DateTime createdAt,
  Value<DateTime?> lastActiveAt,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> email,
  Value<String> phone,
  Value<String> passwordHash,
  Value<String> passwordSalt,
  Value<int> passwordIterations,
  Value<String?> avatarPath,
  Value<DateTime> createdAt,
  Value<DateTime?> lastActiveAt,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: 'users__id__sessions__user_id',
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SavedDevicesTable, List<SavedDevice>>
  _savedDevicesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.savedDevices,
    aliasName: 'users__id__saved_accounts__user_id',
  );

  $$SavedDevicesTableProcessedTableManager get savedDevicesRefs {
    final manager = $$SavedDevicesTableTableManager(
      $_db,
      $_db.savedDevices,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_savedDevicesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingsTable, List<ListingRow>>
  _listingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listings,
    aliasName: 'users__id__listings__owner_id',
  );

  $$ListingsTableProcessedTableManager get listingsRefs {
    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.ownerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CareOffersTable, List<CareOfferRow>>
  _careOffersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.careOffers,
    aliasName: 'users__id__care_offers__caretaker_id',
  );

  $$CareOffersTableProcessedTableManager get careOffersRefs {
    final manager = $$CareOffersTableTableManager(
      $_db,
      $_db.careOffers,
    ).filter((f) => f.caretakerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_careOffersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FavoritesTable, List<Favorite>>
  _favoritesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favorites,
    aliasName: 'users__id__favorites__user_id',
  );

  $$FavoritesTableProcessedTableManager get favoritesRefs {
    final manager = $$FavoritesTableTableManager(
      $_db,
      $_db.favorites,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_favoritesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ConversationsTable, List<Conversation>>
  _buyerThreadsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.conversations,
    aliasName: 'users__id__conversations__buyer_id',
  );

  $$ConversationsTableProcessedTableManager get buyerThreads {
    final manager = $$ConversationsTableTableManager(
      $_db,
      $_db.conversations,
    ).filter((f) => f.buyerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_buyerThreadsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ConversationsTable, List<Conversation>>
  _sellerThreadsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.conversations,
    aliasName: 'users__id__conversations__seller_id',
  );

  $$ConversationsTableProcessedTableManager get sellerThreads {
    final manager = $$ConversationsTableTableManager(
      $_db,
      $_db.conversations,
    ).filter((f) => f.sellerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sellerThreadsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MessagesTable, List<Message>> _messagesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.messages,
    aliasName: 'users__id__messages__sender_id',
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.senderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReportsTable, List<Report>> _reportsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reports,
    aliasName: 'users__id__reports__reporter_id',
  );

  $$ReportsTableProcessedTableManager get reportsRefs {
    final manager = $$ReportsTableTableManager(
      $_db,
      $_db.reports,
    ).filter((f) => f.reporterId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get passwordIterations => $composableBuilder(
    column: $table.passwordIterations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> savedDevicesRefs(
    Expression<bool> Function($$SavedDevicesTableFilterComposer f) f,
  ) {
    final $$SavedDevicesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savedDevices,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedDevicesTableFilterComposer(
            $db: $db,
            $table: $db.savedDevices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingsRefs(
    Expression<bool> Function($$ListingsTableFilterComposer f) f,
  ) {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> careOffersRefs(
    Expression<bool> Function($$CareOffersTableFilterComposer f) f,
  ) {
    final $$CareOffersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careOffers,
      getReferencedColumn: (t) => t.caretakerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareOffersTableFilterComposer(
            $db: $db,
            $table: $db.careOffers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> favoritesRefs(
    Expression<bool> Function($$FavoritesTableFilterComposer f) f,
  ) {
    final $$FavoritesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableFilterComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> buyerThreads(
    Expression<bool> Function($$ConversationsTableFilterComposer f) f,
  ) {
    final $$ConversationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.buyerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableFilterComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sellerThreads(
    Expression<bool> Function($$ConversationsTableFilterComposer f) f,
  ) {
    final $$ConversationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.sellerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableFilterComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.senderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reportsRefs(
    Expression<bool> Function($$ReportsTableFilterComposer f) f,
  ) {
    final $$ReportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.reporterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableFilterComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get passwordIterations => $composableBuilder(
    column: $table.passwordIterations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get passwordSalt => $composableBuilder(
    column: $table.passwordSalt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get passwordIterations => $composableBuilder(
    column: $table.passwordIterations,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => column,
  );

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> savedDevicesRefs<T extends Object>(
    Expression<T> Function($$SavedDevicesTableAnnotationComposer a) f,
  ) {
    final $$SavedDevicesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savedDevices,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedDevicesTableAnnotationComposer(
            $db: $db,
            $table: $db.savedDevices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingsRefs<T extends Object>(
    Expression<T> Function($$ListingsTableAnnotationComposer a) f,
  ) {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.ownerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> careOffersRefs<T extends Object>(
    Expression<T> Function($$CareOffersTableAnnotationComposer a) f,
  ) {
    final $$CareOffersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careOffers,
      getReferencedColumn: (t) => t.caretakerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareOffersTableAnnotationComposer(
            $db: $db,
            $table: $db.careOffers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> favoritesRefs<T extends Object>(
    Expression<T> Function($$FavoritesTableAnnotationComposer a) f,
  ) {
    final $$FavoritesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableAnnotationComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> buyerThreads<T extends Object>(
    Expression<T> Function($$ConversationsTableAnnotationComposer a) f,
  ) {
    final $$ConversationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.buyerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableAnnotationComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sellerThreads<T extends Object>(
    Expression<T> Function($$ConversationsTableAnnotationComposer a) f,
  ) {
    final $$ConversationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.sellerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableAnnotationComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.senderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reportsRefs<T extends Object>(
    Expression<T> Function($$ReportsTableAnnotationComposer a) f,
  ) {
    final $$ReportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.reporterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableAnnotationComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({
            bool sessionsRefs,
            bool savedDevicesRefs,
            bool listingsRefs,
            bool careOffersRefs,
            bool favoritesRefs,
            bool buyerThreads,
            bool sellerThreads,
            bool messagesRefs,
            bool reportsRefs,
          })
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> passwordSalt = const Value.absent(),
                Value<int> passwordIterations = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lastActiveAt = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                name: name,
                email: email,
                phone: phone,
                passwordHash: passwordHash,
                passwordSalt: passwordSalt,
                passwordIterations: passwordIterations,
                avatarPath: avatarPath,
                createdAt: createdAt,
                lastActiveAt: lastActiveAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String email,
                required String phone,
                required String passwordHash,
                required String passwordSalt,
                required int passwordIterations,
                Value<String?> avatarPath = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> lastActiveAt = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                name: name,
                email: email,
                phone: phone,
                passwordHash: passwordHash,
                passwordSalt: passwordSalt,
                passwordIterations: passwordIterations,
                avatarPath: avatarPath,
                createdAt: createdAt,
                lastActiveAt: lastActiveAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, User>(table),
                  $$UsersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sessionsRefs = false,
                savedDevicesRefs = false,
                listingsRefs = false,
                careOffersRefs = false,
                favoritesRefs = false,
                buyerThreads = false,
                sellerThreads = false,
                messagesRefs = false,
                reportsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionsRefs) db.sessions,
                    if (savedDevicesRefs) db.savedDevices,
                    if (listingsRefs) db.listings,
                    if (careOffersRefs) db.careOffers,
                    if (favoritesRefs) db.favorites,
                    if (buyerThreads) db.conversations,
                    if (sellerThreads) db.conversations,
                    if (messagesRefs) db.messages,
                    if (reportsRefs) db.reports,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Session,
                          $SessionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (savedDevicesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          SavedDevice,
                          $SavedDevicesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._savedDevicesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).savedDevicesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (listingsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          ListingRow,
                          $ListingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._listingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).listingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'owner_id',
                          typedResults: items,
                        ),
                      if (careOffersRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          CareOfferRow,
                          $CareOffersTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._careOffersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).careOffersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'caretaker_id',
                          typedResults: items,
                        ),
                      if (favoritesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Favorite,
                          $FavoritesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._favoritesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).favoritesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                      if (buyerThreads)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Conversation,
                          $ConversationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._buyerThreadsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).buyerThreads,
                          currentColumn: 'id',
                          referencedColumn: 'buyer_id',
                          typedResults: items,
                        ),
                      if (sellerThreads)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Conversation,
                          $ConversationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._sellerThreadsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).sellerThreads,
                          currentColumn: 'id',
                          referencedColumn: 'seller_id',
                          typedResults: items,
                        ),
                      if (messagesRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Message,
                          $MessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._messagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(
                                db,
                                table,
                                p0,
                              ).messagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sender_id',
                          typedResults: items,
                        ),
                      if (reportsRefs)
                        await $_getPrefetchedDataByColumns<
                          User,
                          $UsersTable,
                          Report,
                          $ReportsTable
                        >(
                          currentTable: table,
                          referencedTable: $$UsersTableReferences
                              ._reportsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsersTableReferences(db, table, p0).reportsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'reporter_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({
        bool sessionsRefs,
        bool savedDevicesRefs,
        bool listingsRefs,
        bool careOffersRefs,
        bool favoritesRefs,
        bool buyerThreads,
        bool sellerThreads,
        bool messagesRefs,
        bool reportsRefs,
      })
    >;
typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  required String token,
  required int userId,
  required DateTime createdAt,
  required DateTime lastUsedAt,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<String> token,
  Value<int> userId,
  Value<DateTime> createdAt,
  Value<DateTime> lastUsedAt,
  Value<int> rowid,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('sessions__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<int>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({bool userId})
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> token = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastUsedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                token: token,
                userId: userId,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String token,
                required int userId,
                required DateTime createdAt,
                required DateTime lastUsedAt,
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                token: token,
                userId: userId,
                createdAt: createdAt,
                lastUsedAt: lastUsedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$SessionsTableReferences._userIdTable(
                          db,
                        ),
                        referencedColumn: $$SessionsTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({bool userId})
    >;
typedef $$SavedDevicesTableCreateCompanionBuilder =
    SavedDevicesCompanion Function({
      Value<int> id,
      required int userId,
      required DateTime lastUsedAt,
    });
typedef $$SavedDevicesTableUpdateCompanionBuilder =
    SavedDevicesCompanion Function({
      Value<int> id,
      Value<int> userId,
      Value<DateTime> lastUsedAt,
    });

final class $$SavedDevicesTableReferences
    extends BaseReferences<_$AppDatabase, $SavedDevicesTable, SavedDevice> {
  $$SavedDevicesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('saved_accounts__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<int>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SavedDevicesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedDevicesTable> {
  $$SavedDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedDevicesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedDevicesTable> {
  $$SavedDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedDevicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedDevicesTable> {
  $$SavedDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUsedAt => $composableBuilder(
    column: $table.lastUsedAt,
    builder: (column) => column,
  );

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedDevicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedDevicesTable,
          SavedDevice,
          $$SavedDevicesTableFilterComposer,
          $$SavedDevicesTableOrderingComposer,
          $$SavedDevicesTableAnnotationComposer,
          $$SavedDevicesTableCreateCompanionBuilder,
          $$SavedDevicesTableUpdateCompanionBuilder,
          (SavedDevice, $$SavedDevicesTableReferences),
          SavedDevice,
          PrefetchHooks Function({bool userId})
        > {
  $$SavedDevicesTableTableManager(_$AppDatabase db, $SavedDevicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<DateTime> lastUsedAt = const Value.absent(),
              }) => SavedDevicesCompanion(
                id: id,
                userId: userId,
                lastUsedAt: lastUsedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int userId,
                required DateTime lastUsedAt,
              }) => SavedDevicesCompanion.insert(
                id: id,
                userId: userId,
                lastUsedAt: lastUsedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedDevicesTable, SavedDevice>(table),
                  $$SavedDevicesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$SavedDevicesTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$SavedDevicesTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SavedDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedDevicesTable,
      SavedDevice,
      $$SavedDevicesTableFilterComposer,
      $$SavedDevicesTableOrderingComposer,
      $$SavedDevicesTableAnnotationComposer,
      $$SavedDevicesTableCreateCompanionBuilder,
      $$SavedDevicesTableUpdateCompanionBuilder,
      (SavedDevice, $$SavedDevicesTableReferences),
      SavedDevice,
      PrefetchHooks Function({bool userId})
    >;
typedef $$ListingsTableCreateCompanionBuilder = ListingsCompanion Function({
  Value<int> id,
  required int ownerId,
  required String kind,
  required String title,
  required String species,
  Value<String> breed,
  Value<int?> ageMonths,
  required String gender,
  required String city,
  required String description,
  Value<int?> pricePkr,
  Value<DateTime?> careFrom,
  Value<DateTime?> careTo,
  Value<String?> careRoutine,
  Value<String?> medicationNotes,
  Value<String?> behaviourNotes,
  Value<int?> paymentOfferedPkr,
  Value<bool> isFree,
  Value<String?> coverPhotoPath,
  Value<int> photoCount,
  Value<String> status,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$ListingsTableUpdateCompanionBuilder = ListingsCompanion Function({
  Value<int> id,
  Value<int> ownerId,
  Value<String> kind,
  Value<String> title,
  Value<String> species,
  Value<String> breed,
  Value<int?> ageMonths,
  Value<String> gender,
  Value<String> city,
  Value<String> description,
  Value<int?> pricePkr,
  Value<DateTime?> careFrom,
  Value<DateTime?> careTo,
  Value<String?> careRoutine,
  Value<String?> medicationNotes,
  Value<String?> behaviourNotes,
  Value<int?> paymentOfferedPkr,
  Value<bool> isFree,
  Value<String?> coverPhotoPath,
  Value<int> photoCount,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$ListingsTableReferences
    extends BaseReferences<_$AppDatabase, $ListingsTable, ListingRow> {
  $$ListingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _ownerIdTable(_$AppDatabase db) =>
      db.users.createAlias('listings__owner_id__users__id');

  $$UsersTableProcessedTableManager get ownerId {
    final $_column = $_itemColumn<int>('owner_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_ownerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ListingPhotosTable, List<ListingPhoto>>
  _listingPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingPhotos,
    aliasName: 'listings__id__listing_photos__listing_id',
  );

  $$ListingPhotosTableProcessedTableManager get listingPhotosRefs {
    final manager = $$ListingPhotosTableTableManager(
      $_db,
      $_db.listingPhotos,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ListingVideosTable, List<ListingVideoRow>>
  _listingVideosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.listingVideos,
    aliasName: 'listings__id__listing_videos__listing_id',
  );

  $$ListingVideosTableProcessedTableManager get listingVideosRefs {
    final manager = $$ListingVideosTableTableManager(
      $_db,
      $_db.listingVideos,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_listingVideosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CareOffersTable, List<CareOfferRow>>
  _careOffersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.careOffers,
    aliasName: 'listings__id__care_offers__listing_id',
  );

  $$CareOffersTableProcessedTableManager get careOffersRefs {
    final manager = $$CareOffersTableTableManager(
      $_db,
      $_db.careOffers,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_careOffersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FavoritesTable, List<Favorite>>
  _favoritesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favorites,
    aliasName: 'listings__id__favorites__listing_id',
  );

  $$FavoritesTableProcessedTableManager get favoritesRefs {
    final manager = $$FavoritesTableTableManager(
      $_db,
      $_db.favorites,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_favoritesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ConversationsTable, List<Conversation>>
  _conversationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.conversations,
    aliasName: 'listings__id__conversations__listing_id',
  );

  $$ConversationsTableProcessedTableManager get conversationsRefs {
    final manager = $$ConversationsTableTableManager(
      $_db,
      $_db.conversations,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_conversationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReportsTable, List<Report>> _reportsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reports,
    aliasName: 'listings__id__reports__listing_id',
  );

  $$ReportsTableProcessedTableManager get reportsRefs {
    final manager = $$ReportsTableTableManager(
      $_db,
      $_db.reports,
    ).filter((f) => f.listingId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_reportsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ListingsTableFilterComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ageMonths => $composableBuilder(
    column: $table.ageMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePkr => $composableBuilder(
    column: $table.pricePkr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get careFrom => $composableBuilder(
    column: $table.careFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get careTo => $composableBuilder(
    column: $table.careTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get careRoutine => $composableBuilder(
    column: $table.careRoutine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationNotes => $composableBuilder(
    column: $table.medicationNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get behaviourNotes => $composableBuilder(
    column: $table.behaviourNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paymentOfferedPkr => $composableBuilder(
    column: $table.paymentOfferedPkr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coverPhotoPath => $composableBuilder(
    column: $table.coverPhotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get ownerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> listingPhotosRefs(
    Expression<bool> Function($$ListingPhotosTableFilterComposer f) f,
  ) {
    final $$ListingPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingPhotos,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingPhotosTableFilterComposer(
            $db: $db,
            $table: $db.listingPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> listingVideosRefs(
    Expression<bool> Function($$ListingVideosTableFilterComposer f) f,
  ) {
    final $$ListingVideosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingVideos,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingVideosTableFilterComposer(
            $db: $db,
            $table: $db.listingVideos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> careOffersRefs(
    Expression<bool> Function($$CareOffersTableFilterComposer f) f,
  ) {
    final $$CareOffersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careOffers,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareOffersTableFilterComposer(
            $db: $db,
            $table: $db.careOffers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> favoritesRefs(
    Expression<bool> Function($$FavoritesTableFilterComposer f) f,
  ) {
    final $$FavoritesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableFilterComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> conversationsRefs(
    Expression<bool> Function($$ConversationsTableFilterComposer f) f,
  ) {
    final $$ConversationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableFilterComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reportsRefs(
    Expression<bool> Function($$ReportsTableFilterComposer f) f,
  ) {
    final $$ReportsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableFilterComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get species => $composableBuilder(
    column: $table.species,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get breed => $composableBuilder(
    column: $table.breed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ageMonths => $composableBuilder(
    column: $table.ageMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePkr => $composableBuilder(
    column: $table.pricePkr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get careFrom => $composableBuilder(
    column: $table.careFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get careTo => $composableBuilder(
    column: $table.careTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get careRoutine => $composableBuilder(
    column: $table.careRoutine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationNotes => $composableBuilder(
    column: $table.medicationNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get behaviourNotes => $composableBuilder(
    column: $table.behaviourNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paymentOfferedPkr => $composableBuilder(
    column: $table.paymentOfferedPkr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFree => $composableBuilder(
    column: $table.isFree,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coverPhotoPath => $composableBuilder(
    column: $table.coverPhotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get ownerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingsTable> {
  $$ListingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get species =>
      $composableBuilder(column: $table.species, builder: (column) => column);

  GeneratedColumn<String> get breed =>
      $composableBuilder(column: $table.breed, builder: (column) => column);

  GeneratedColumn<int> get ageMonths =>
      $composableBuilder(column: $table.ageMonths, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pricePkr =>
      $composableBuilder(column: $table.pricePkr, builder: (column) => column);

  GeneratedColumn<DateTime> get careFrom =>
      $composableBuilder(column: $table.careFrom, builder: (column) => column);

  GeneratedColumn<DateTime> get careTo =>
      $composableBuilder(column: $table.careTo, builder: (column) => column);

  GeneratedColumn<String> get careRoutine => $composableBuilder(
    column: $table.careRoutine,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationNotes => $composableBuilder(
    column: $table.medicationNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get behaviourNotes => $composableBuilder(
    column: $table.behaviourNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paymentOfferedPkr => $composableBuilder(
    column: $table.paymentOfferedPkr,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFree =>
      $composableBuilder(column: $table.isFree, builder: (column) => column);

  GeneratedColumn<String> get coverPhotoPath => $composableBuilder(
    column: $table.coverPhotoPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get photoCount => $composableBuilder(
    column: $table.photoCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get ownerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ownerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> listingPhotosRefs<T extends Object>(
    Expression<T> Function($$ListingPhotosTableAnnotationComposer a) f,
  ) {
    final $$ListingPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingPhotos,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.listingPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> listingVideosRefs<T extends Object>(
    Expression<T> Function($$ListingVideosTableAnnotationComposer a) f,
  ) {
    final $$ListingVideosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.listingVideos,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingVideosTableAnnotationComposer(
            $db: $db,
            $table: $db.listingVideos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> careOffersRefs<T extends Object>(
    Expression<T> Function($$CareOffersTableAnnotationComposer a) f,
  ) {
    final $$CareOffersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careOffers,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareOffersTableAnnotationComposer(
            $db: $db,
            $table: $db.careOffers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> favoritesRefs<T extends Object>(
    Expression<T> Function($$FavoritesTableAnnotationComposer a) f,
  ) {
    final $$FavoritesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableAnnotationComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> conversationsRefs<T extends Object>(
    Expression<T> Function($$ConversationsTableAnnotationComposer a) f,
  ) {
    final $$ConversationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableAnnotationComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reportsRefs<T extends Object>(
    Expression<T> Function($$ReportsTableAnnotationComposer a) f,
  ) {
    final $$ReportsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reports,
      getReferencedColumn: (t) => t.listingId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReportsTableAnnotationComposer(
            $db: $db,
            $table: $db.reports,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingsTable,
          ListingRow,
          $$ListingsTableFilterComposer,
          $$ListingsTableOrderingComposer,
          $$ListingsTableAnnotationComposer,
          $$ListingsTableCreateCompanionBuilder,
          $$ListingsTableUpdateCompanionBuilder,
          (ListingRow, $$ListingsTableReferences),
          ListingRow,
          PrefetchHooks Function({
            bool ownerId,
            bool listingPhotosRefs,
            bool listingVideosRefs,
            bool careOffersRefs,
            bool favoritesRefs,
            bool conversationsRefs,
            bool reportsRefs,
          })
        > {
  $$ListingsTableTableManager(_$AppDatabase db, $ListingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> ownerId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> species = const Value.absent(),
                Value<String> breed = const Value.absent(),
                Value<int?> ageMonths = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int?> pricePkr = const Value.absent(),
                Value<DateTime?> careFrom = const Value.absent(),
                Value<DateTime?> careTo = const Value.absent(),
                Value<String?> careRoutine = const Value.absent(),
                Value<String?> medicationNotes = const Value.absent(),
                Value<String?> behaviourNotes = const Value.absent(),
                Value<int?> paymentOfferedPkr = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<String?> coverPhotoPath = const Value.absent(),
                Value<int> photoCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ListingsCompanion(
                id: id,
                ownerId: ownerId,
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
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int ownerId,
                required String kind,
                required String title,
                required String species,
                Value<String> breed = const Value.absent(),
                Value<int?> ageMonths = const Value.absent(),
                required String gender,
                required String city,
                required String description,
                Value<int?> pricePkr = const Value.absent(),
                Value<DateTime?> careFrom = const Value.absent(),
                Value<DateTime?> careTo = const Value.absent(),
                Value<String?> careRoutine = const Value.absent(),
                Value<String?> medicationNotes = const Value.absent(),
                Value<String?> behaviourNotes = const Value.absent(),
                Value<int?> paymentOfferedPkr = const Value.absent(),
                Value<bool> isFree = const Value.absent(),
                Value<String?> coverPhotoPath = const Value.absent(),
                Value<int> photoCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ListingsCompanion.insert(
                id: id,
                ownerId: ownerId,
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
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingsTable, ListingRow>(table),
                  $$ListingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                ownerId = false,
                listingPhotosRefs = false,
                listingVideosRefs = false,
                careOffersRefs = false,
                favoritesRefs = false,
                conversationsRefs = false,
                reportsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (listingPhotosRefs) db.listingPhotos,
                    if (listingVideosRefs) db.listingVideos,
                    if (careOffersRefs) db.careOffers,
                    if (favoritesRefs) db.favorites,
                    if (conversationsRefs) db.conversations,
                    if (reportsRefs) db.reports,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (ownerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.ownerId,
                            referencedTable: $$ListingsTableReferences
                                ._ownerIdTable(db),
                            referencedColumn: $$ListingsTableReferences
                                ._ownerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (listingPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          ListingPhoto,
                          $ListingPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (listingVideosRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          ListingVideoRow,
                          $ListingVideosTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._listingVideosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).listingVideosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (careOffersRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          CareOfferRow,
                          $CareOffersTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._careOffersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).careOffersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (favoritesRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          Favorite,
                          $FavoritesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._favoritesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).favoritesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (conversationsRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          Conversation,
                          $ConversationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._conversationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).conversationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                      if (reportsRefs)
                        await $_getPrefetchedDataByColumns<
                          ListingRow,
                          $ListingsTable,
                          Report,
                          $ReportsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ListingsTableReferences
                              ._reportsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ListingsTableReferences(
                                db,
                                table,
                                p0,
                              ).reportsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'listing_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ListingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingsTable,
      ListingRow,
      $$ListingsTableFilterComposer,
      $$ListingsTableOrderingComposer,
      $$ListingsTableAnnotationComposer,
      $$ListingsTableCreateCompanionBuilder,
      $$ListingsTableUpdateCompanionBuilder,
      (ListingRow, $$ListingsTableReferences),
      ListingRow,
      PrefetchHooks Function({
        bool ownerId,
        bool listingPhotosRefs,
        bool listingVideosRefs,
        bool careOffersRefs,
        bool favoritesRefs,
        bool conversationsRefs,
        bool reportsRefs,
      })
    >;
typedef $$ListingPhotosTableCreateCompanionBuilder =
    ListingPhotosCompanion Function({
      Value<int> id,
      required int listingId,
      required String path,
      required int position,
    });
typedef $$ListingPhotosTableUpdateCompanionBuilder =
    ListingPhotosCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<String> path,
      Value<int> position,
    });

final class $$ListingPhotosTableReferences
    extends BaseReferences<_$AppDatabase, $ListingPhotosTable, ListingPhoto> {
  $$ListingPhotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_photos__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ListingPhotosTable> {
  $$ListingPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingPhotosTable> {
  $$ListingPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingPhotosTable> {
  $$ListingPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingPhotosTable,
          ListingPhoto,
          $$ListingPhotosTableFilterComposer,
          $$ListingPhotosTableOrderingComposer,
          $$ListingPhotosTableAnnotationComposer,
          $$ListingPhotosTableCreateCompanionBuilder,
          $$ListingPhotosTableUpdateCompanionBuilder,
          (ListingPhoto, $$ListingPhotosTableReferences),
          ListingPhoto,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingPhotosTableTableManager(_$AppDatabase db, $ListingPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => ListingPhotosCompanion(
                id: id,
                listingId: listingId,
                path: path,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required String path,
                required int position,
              }) => ListingPhotosCompanion.insert(
                id: id,
                listingId: listingId,
                path: path,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingPhotosTable, ListingPhoto>(table),
                  $$ListingPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingPhotosTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingPhotosTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingPhotosTable,
      ListingPhoto,
      $$ListingPhotosTableFilterComposer,
      $$ListingPhotosTableOrderingComposer,
      $$ListingPhotosTableAnnotationComposer,
      $$ListingPhotosTableCreateCompanionBuilder,
      $$ListingPhotosTableUpdateCompanionBuilder,
      (ListingPhoto, $$ListingPhotosTableReferences),
      ListingPhoto,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$ListingVideosTableCreateCompanionBuilder =
    ListingVideosCompanion Function({
      Value<int> id,
      required int listingId,
      required String path,
      required String thumbnailPath,
      required int durationMs,
      required int sizeBytes,
    });
typedef $$ListingVideosTableUpdateCompanionBuilder =
    ListingVideosCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<String> path,
      Value<String> thumbnailPath,
      Value<int> durationMs,
      Value<int> sizeBytes,
    });

final class $$ListingVideosTableReferences
    extends
        BaseReferences<_$AppDatabase, $ListingVideosTable, ListingVideoRow> {
  $$ListingVideosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('listing_videos__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ListingVideosTableFilterComposer
    extends Composer<_$AppDatabase, $ListingVideosTable> {
  $$ListingVideosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingVideosTableOrderingComposer
    extends Composer<_$AppDatabase, $ListingVideosTable> {
  $$ListingVideosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingVideosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListingVideosTable> {
  $$ListingVideosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get thumbnailPath => $composableBuilder(
    column: $table.thumbnailPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ListingVideosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListingVideosTable,
          ListingVideoRow,
          $$ListingVideosTableFilterComposer,
          $$ListingVideosTableOrderingComposer,
          $$ListingVideosTableAnnotationComposer,
          $$ListingVideosTableCreateCompanionBuilder,
          $$ListingVideosTableUpdateCompanionBuilder,
          (ListingVideoRow, $$ListingVideosTableReferences),
          ListingVideoRow,
          PrefetchHooks Function({bool listingId})
        > {
  $$ListingVideosTableTableManager(_$AppDatabase db, $ListingVideosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListingVideosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListingVideosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListingVideosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String> thumbnailPath = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
              }) => ListingVideosCompanion(
                id: id,
                listingId: listingId,
                path: path,
                thumbnailPath: thumbnailPath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required String path,
                required String thumbnailPath,
                required int durationMs,
                required int sizeBytes,
              }) => ListingVideosCompanion.insert(
                id: id,
                listingId: listingId,
                path: path,
                thumbnailPath: thumbnailPath,
                durationMs: durationMs,
                sizeBytes: sizeBytes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListingVideosTable, ListingVideoRow>(table),
                  $$ListingVideosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ListingVideosTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ListingVideosTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ListingVideosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListingVideosTable,
      ListingVideoRow,
      $$ListingVideosTableFilterComposer,
      $$ListingVideosTableOrderingComposer,
      $$ListingVideosTableAnnotationComposer,
      $$ListingVideosTableCreateCompanionBuilder,
      $$ListingVideosTableUpdateCompanionBuilder,
      (ListingVideoRow, $$ListingVideosTableReferences),
      ListingVideoRow,
      PrefetchHooks Function({bool listingId})
    >;
typedef $$CareOffersTableCreateCompanionBuilder = CareOffersCompanion Function({
  Value<int> id,
  required int listingId,
  required int caretakerId,
  required String message,
  required String experience,
  required String availability,
  Value<int?> proposedPricePkr,
  Value<String> status,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$CareOffersTableUpdateCompanionBuilder = CareOffersCompanion Function({
  Value<int> id,
  Value<int> listingId,
  Value<int> caretakerId,
  Value<String> message,
  Value<String> experience,
  Value<String> availability,
  Value<int?> proposedPricePkr,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$CareOffersTableReferences
    extends BaseReferences<_$AppDatabase, $CareOffersTable, CareOfferRow> {
  $$CareOffersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('care_offers__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _caretakerIdTable(_$AppDatabase db) =>
      db.users.createAlias('care_offers__caretaker_id__users__id');

  $$UsersTableProcessedTableManager get caretakerId {
    final $_column = $_itemColumn<int>('caretaker_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_caretakerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CareOffersTableFilterComposer
    extends Composer<_$AppDatabase, $CareOffersTable> {
  $$CareOffersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proposedPricePkr => $composableBuilder(
    column: $table.proposedPricePkr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get caretakerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.caretakerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareOffersTableOrderingComposer
    extends Composer<_$AppDatabase, $CareOffersTable> {
  $$CareOffersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proposedPricePkr => $composableBuilder(
    column: $table.proposedPricePkr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get caretakerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.caretakerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareOffersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareOffersTable> {
  $$CareOffersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<String> get experience => $composableBuilder(
    column: $table.experience,
    builder: (column) => column,
  );

  GeneratedColumn<String> get availability => $composableBuilder(
    column: $table.availability,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proposedPricePkr => $composableBuilder(
    column: $table.proposedPricePkr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get caretakerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.caretakerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareOffersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareOffersTable,
          CareOfferRow,
          $$CareOffersTableFilterComposer,
          $$CareOffersTableOrderingComposer,
          $$CareOffersTableAnnotationComposer,
          $$CareOffersTableCreateCompanionBuilder,
          $$CareOffersTableUpdateCompanionBuilder,
          (CareOfferRow, $$CareOffersTableReferences),
          CareOfferRow,
          PrefetchHooks Function({bool listingId, bool caretakerId})
        > {
  $$CareOffersTableTableManager(_$AppDatabase db, $CareOffersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareOffersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareOffersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareOffersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> caretakerId = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<String> experience = const Value.absent(),
                Value<String> availability = const Value.absent(),
                Value<int?> proposedPricePkr = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CareOffersCompanion(
                id: id,
                listingId: listingId,
                caretakerId: caretakerId,
                message: message,
                experience: experience,
                availability: availability,
                proposedPricePkr: proposedPricePkr,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int caretakerId,
                required String message,
                required String experience,
                required String availability,
                Value<int?> proposedPricePkr = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => CareOffersCompanion.insert(
                id: id,
                listingId: listingId,
                caretakerId: caretakerId,
                message: message,
                experience: experience,
                availability: availability,
                proposedPricePkr: proposedPricePkr,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareOffersTable, CareOfferRow>(table),
                  $$CareOffersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false, caretakerId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$CareOffersTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$CareOffersTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (caretakerId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.caretakerId,
                        referencedTable: $$CareOffersTableReferences
                            ._caretakerIdTable(db),
                        referencedColumn: $$CareOffersTableReferences
                            ._caretakerIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CareOffersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareOffersTable,
      CareOfferRow,
      $$CareOffersTableFilterComposer,
      $$CareOffersTableOrderingComposer,
      $$CareOffersTableAnnotationComposer,
      $$CareOffersTableCreateCompanionBuilder,
      $$CareOffersTableUpdateCompanionBuilder,
      (CareOfferRow, $$CareOffersTableReferences),
      CareOfferRow,
      PrefetchHooks Function({bool listingId, bool caretakerId})
    >;
typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  required int userId,
  required int listingId,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<int> userId,
  Value<int> listingId,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$FavoritesTableReferences
    extends BaseReferences<_$AppDatabase, $FavoritesTable, Favorite> {
  $$FavoritesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias('favorites__user_id__users__id');

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<int>('user_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('favorites__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, $$FavoritesTableReferences),
          Favorite,
          PrefetchHooks Function({bool userId, bool listingId})
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> userId = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion(
                userId: userId,
                listingId: listingId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int userId,
                required int listingId,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => FavoritesCompanion.insert(
                userId: userId,
                listingId: listingId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FavoritesTable, Favorite>(table),
                  $$FavoritesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false, listingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$FavoritesTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$FavoritesTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$FavoritesTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$FavoritesTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, $$FavoritesTableReferences),
      Favorite,
      PrefetchHooks Function({bool userId, bool listingId})
    >;
typedef $$ConversationsTableCreateCompanionBuilder =
    ConversationsCompanion Function({
      Value<int> id,
      required int listingId,
      required int buyerId,
      required int sellerId,
      required DateTime createdAt,
      required DateTime lastMessageAt,
      Value<String?> lastMessageBody,
      Value<int?> lastMessageSenderId,
      Value<int> buyerUnread,
      Value<int> sellerUnread,
      Value<DateTime?> buyerDeletedAt,
      Value<DateTime?> sellerDeletedAt,
      Value<int?> blockedById,
    });
typedef $$ConversationsTableUpdateCompanionBuilder =
    ConversationsCompanion Function({
      Value<int> id,
      Value<int> listingId,
      Value<int> buyerId,
      Value<int> sellerId,
      Value<DateTime> createdAt,
      Value<DateTime> lastMessageAt,
      Value<String?> lastMessageBody,
      Value<int?> lastMessageSenderId,
      Value<int> buyerUnread,
      Value<int> sellerUnread,
      Value<DateTime?> buyerDeletedAt,
      Value<DateTime?> sellerDeletedAt,
      Value<int?> blockedById,
    });

final class $$ConversationsTableReferences
    extends BaseReferences<_$AppDatabase, $ConversationsTable, Conversation> {
  $$ConversationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('conversations__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _buyerIdTable(_$AppDatabase db) =>
      db.users.createAlias('conversations__buyer_id__users__id');

  $$UsersTableProcessedTableManager get buyerId {
    final $_column = $_itemColumn<int>('buyer_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_buyerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _sellerIdTable(_$AppDatabase db) =>
      db.users.createAlias('conversations__seller_id__users__id');

  $$UsersTableProcessedTableManager get sellerId {
    final $_column = $_itemColumn<int>('seller_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sellerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MessagesTable, List<Message>> _messagesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.messages,
    aliasName: 'conversations__id__messages__conversation_id',
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.conversationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ConversationsTableFilterComposer
    extends Composer<_$AppDatabase, $ConversationsTable> {
  $$ConversationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMessageBody => $composableBuilder(
    column: $table.lastMessageBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastMessageSenderId => $composableBuilder(
    column: $table.lastMessageSenderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get buyerUnread => $composableBuilder(
    column: $table.buyerUnread,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sellerUnread => $composableBuilder(
    column: $table.sellerUnread,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get buyerDeletedAt => $composableBuilder(
    column: $table.buyerDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sellerDeletedAt => $composableBuilder(
    column: $table.sellerDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get blockedById => $composableBuilder(
    column: $table.blockedById,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get buyerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buyerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get sellerId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConversationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConversationsTable> {
  $$ConversationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMessageBody => $composableBuilder(
    column: $table.lastMessageBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastMessageSenderId => $composableBuilder(
    column: $table.lastMessageSenderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get buyerUnread => $composableBuilder(
    column: $table.buyerUnread,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sellerUnread => $composableBuilder(
    column: $table.sellerUnread,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get buyerDeletedAt => $composableBuilder(
    column: $table.buyerDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sellerDeletedAt => $composableBuilder(
    column: $table.sellerDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get blockedById => $composableBuilder(
    column: $table.blockedById,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get buyerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buyerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get sellerId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConversationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConversationsTable> {
  $$ConversationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMessageBody => $composableBuilder(
    column: $table.lastMessageBody,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastMessageSenderId => $composableBuilder(
    column: $table.lastMessageSenderId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get buyerUnread => $composableBuilder(
    column: $table.buyerUnread,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sellerUnread => $composableBuilder(
    column: $table.sellerUnread,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get buyerDeletedAt => $composableBuilder(
    column: $table.buyerDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get sellerDeletedAt => $composableBuilder(
    column: $table.sellerDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get blockedById => $composableBuilder(
    column: $table.blockedById,
    builder: (column) => column,
  );

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get buyerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.buyerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get sellerId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sellerId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.conversationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ConversationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConversationsTable,
          Conversation,
          $$ConversationsTableFilterComposer,
          $$ConversationsTableOrderingComposer,
          $$ConversationsTableAnnotationComposer,
          $$ConversationsTableCreateCompanionBuilder,
          $$ConversationsTableUpdateCompanionBuilder,
          (Conversation, $$ConversationsTableReferences),
          Conversation,
          PrefetchHooks Function({
            bool listingId,
            bool buyerId,
            bool sellerId,
            bool messagesRefs,
          })
        > {
  $$ConversationsTableTableManager(_$AppDatabase db, $ConversationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConversationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConversationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConversationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> buyerId = const Value.absent(),
                Value<int> sellerId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> lastMessageAt = const Value.absent(),
                Value<String?> lastMessageBody = const Value.absent(),
                Value<int?> lastMessageSenderId = const Value.absent(),
                Value<int> buyerUnread = const Value.absent(),
                Value<int> sellerUnread = const Value.absent(),
                Value<DateTime?> buyerDeletedAt = const Value.absent(),
                Value<DateTime?> sellerDeletedAt = const Value.absent(),
                Value<int?> blockedById = const Value.absent(),
              }) => ConversationsCompanion(
                id: id,
                listingId: listingId,
                buyerId: buyerId,
                sellerId: sellerId,
                createdAt: createdAt,
                lastMessageAt: lastMessageAt,
                lastMessageBody: lastMessageBody,
                lastMessageSenderId: lastMessageSenderId,
                buyerUnread: buyerUnread,
                sellerUnread: sellerUnread,
                buyerDeletedAt: buyerDeletedAt,
                sellerDeletedAt: sellerDeletedAt,
                blockedById: blockedById,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int buyerId,
                required int sellerId,
                required DateTime createdAt,
                required DateTime lastMessageAt,
                Value<String?> lastMessageBody = const Value.absent(),
                Value<int?> lastMessageSenderId = const Value.absent(),
                Value<int> buyerUnread = const Value.absent(),
                Value<int> sellerUnread = const Value.absent(),
                Value<DateTime?> buyerDeletedAt = const Value.absent(),
                Value<DateTime?> sellerDeletedAt = const Value.absent(),
                Value<int?> blockedById = const Value.absent(),
              }) => ConversationsCompanion.insert(
                id: id,
                listingId: listingId,
                buyerId: buyerId,
                sellerId: sellerId,
                createdAt: createdAt,
                lastMessageAt: lastMessageAt,
                lastMessageBody: lastMessageBody,
                lastMessageSenderId: lastMessageSenderId,
                buyerUnread: buyerUnread,
                sellerUnread: sellerUnread,
                buyerDeletedAt: buyerDeletedAt,
                sellerDeletedAt: sellerDeletedAt,
                blockedById: blockedById,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConversationsTable, Conversation>(table),
                  $$ConversationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                listingId = false,
                buyerId = false,
                sellerId = false,
                messagesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (messagesRefs) db.messages],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (listingId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.listingId,
                            referencedTable: $$ConversationsTableReferences
                                ._listingIdTable(db),
                            referencedColumn: $$ConversationsTableReferences
                                ._listingIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (buyerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.buyerId,
                            referencedTable: $$ConversationsTableReferences
                                ._buyerIdTable(db),
                            referencedColumn: $$ConversationsTableReferences
                                ._buyerIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (sellerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.sellerId,
                            referencedTable: $$ConversationsTableReferences
                                ._sellerIdTable(db),
                            referencedColumn: $$ConversationsTableReferences
                                ._sellerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (messagesRefs)
                        await $_getPrefetchedDataByColumns<
                          Conversation,
                          $ConversationsTable,
                          Message,
                          $MessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ConversationsTableReferences
                              ._messagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ConversationsTableReferences(
                                db,
                                table,
                                p0,
                              ).messagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'conversation_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ConversationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConversationsTable,
      Conversation,
      $$ConversationsTableFilterComposer,
      $$ConversationsTableOrderingComposer,
      $$ConversationsTableAnnotationComposer,
      $$ConversationsTableCreateCompanionBuilder,
      $$ConversationsTableUpdateCompanionBuilder,
      (Conversation, $$ConversationsTableReferences),
      Conversation,
      PrefetchHooks Function({
        bool listingId,
        bool buyerId,
        bool sellerId,
        bool messagesRefs,
      })
    >;
typedef $$MessagesTableCreateCompanionBuilder = MessagesCompanion Function({
  Value<int> id,
  required int conversationId,
  required int senderId,
  required String body,
  required DateTime createdAt,
  Value<DateTime?> readAt,
});
typedef $$MessagesTableUpdateCompanionBuilder = MessagesCompanion Function({
  Value<int> id,
  Value<int> conversationId,
  Value<int> senderId,
  Value<String> body,
  Value<DateTime> createdAt,
  Value<DateTime?> readAt,
});

final class $$MessagesTableReferences
    extends BaseReferences<_$AppDatabase, $MessagesTable, Message> {
  $$MessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ConversationsTable _conversationIdTable(_$AppDatabase db) => db
      .conversations
      .createAlias('messages__conversation_id__conversations__id');

  $$ConversationsTableProcessedTableManager get conversationId {
    final $_column = $_itemColumn<int>('conversation_id')!;

    final manager = $$ConversationsTableTableManager(
      $_db,
      $_db.conversations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _senderIdTable(_$AppDatabase db) =>
      db.users.createAlias('messages__sender_id__users__id');

  $$UsersTableProcessedTableManager get senderId {
    final $_column = $_itemColumn<int>('sender_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_senderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ConversationsTableFilterComposer get conversationId {
    final $$ConversationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableFilterComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get senderId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ConversationsTableOrderingComposer get conversationId {
    final $$ConversationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableOrderingComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get senderId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  $$ConversationsTableAnnotationComposer get conversationId {
    final $$ConversationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.conversationId,
      referencedTable: $db.conversations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConversationsTableAnnotationComposer(
            $db: $db,
            $table: $db.conversations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get senderId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.senderId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessagesTable,
          Message,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (Message, $$MessagesTableReferences),
          Message,
          PrefetchHooks Function({bool conversationId, bool senderId})
        > {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> conversationId = const Value.absent(),
                Value<int> senderId = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> readAt = const Value.absent(),
              }) => MessagesCompanion(
                id: id,
                conversationId: conversationId,
                senderId: senderId,
                body: body,
                createdAt: createdAt,
                readAt: readAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int conversationId,
                required int senderId,
                required String body,
                required DateTime createdAt,
                Value<DateTime?> readAt = const Value.absent(),
              }) => MessagesCompanion.insert(
                id: id,
                conversationId: conversationId,
                senderId: senderId,
                body: body,
                createdAt: createdAt,
                readAt: readAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessagesTable, Message>(table),
                  $$MessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({conversationId = false, senderId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (conversationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.conversationId,
                        referencedTable: $$MessagesTableReferences
                            ._conversationIdTable(db),
                        referencedColumn: $$MessagesTableReferences
                            ._conversationIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (senderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.senderId,
                        referencedTable: $$MessagesTableReferences
                            ._senderIdTable(db),
                        referencedColumn: $$MessagesTableReferences
                            ._senderIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessagesTable,
      Message,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (Message, $$MessagesTableReferences),
      Message,
      PrefetchHooks Function({bool conversationId, bool senderId})
    >;
typedef $$ReportsTableCreateCompanionBuilder = ReportsCompanion Function({
  Value<int> id,
  required int listingId,
  required int reporterId,
  required String reason,
  Value<String?> note,
  required DateTime createdAt,
});
typedef $$ReportsTableUpdateCompanionBuilder = ReportsCompanion Function({
  Value<int> id,
  Value<int> listingId,
  Value<int> reporterId,
  Value<String> reason,
  Value<String?> note,
  Value<DateTime> createdAt,
});

final class $$ReportsTableReferences
    extends BaseReferences<_$AppDatabase, $ReportsTable, Report> {
  $$ReportsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ListingsTable _listingIdTable(_$AppDatabase db) =>
      db.listings.createAlias('reports__listing_id__listings__id');

  $$ListingsTableProcessedTableManager get listingId {
    final $_column = $_itemColumn<int>('listing_id')!;

    final manager = $$ListingsTableTableManager(
      $_db,
      $_db.listings,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UsersTable _reporterIdTable(_$AppDatabase db) =>
      db.users.createAlias('reports__reporter_id__users__id');

  $$UsersTableProcessedTableManager get reporterId {
    final $_column = $_itemColumn<int>('reporter_id')!;

    final manager = $$UsersTableTableManager(
      $_db,
      $_db.users,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reporterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReportsTableFilterComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ListingsTableFilterComposer get listingId {
    final $$ListingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableFilterComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableFilterComposer get reporterId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reporterId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListingsTableOrderingComposer get listingId {
    final $$ListingsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableOrderingComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableOrderingComposer get reporterId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reporterId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableOrderingComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReportsTable> {
  $$ReportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ListingsTableAnnotationComposer get listingId {
    final $$ListingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listingId,
      referencedTable: $db.listings,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListingsTableAnnotationComposer(
            $db: $db,
            $table: $db.listings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UsersTableAnnotationComposer get reporterId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reporterId,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReportsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReportsTable,
          Report,
          $$ReportsTableFilterComposer,
          $$ReportsTableOrderingComposer,
          $$ReportsTableAnnotationComposer,
          $$ReportsTableCreateCompanionBuilder,
          $$ReportsTableUpdateCompanionBuilder,
          (Report, $$ReportsTableReferences),
          Report,
          PrefetchHooks Function({bool listingId, bool reporterId})
        > {
  $$ReportsTableTableManager(_$AppDatabase db, $ReportsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReportsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReportsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listingId = const Value.absent(),
                Value<int> reporterId = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ReportsCompanion(
                id: id,
                listingId: listingId,
                reporterId: reporterId,
                reason: reason,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listingId,
                required int reporterId,
                required String reason,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
              }) => ReportsCompanion.insert(
                id: id,
                listingId: listingId,
                reporterId: reporterId,
                reason: reason,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReportsTable, Report>(table),
                  $$ReportsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listingId = false, reporterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listingId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.listingId,
                        referencedTable: $$ReportsTableReferences
                            ._listingIdTable(db),
                        referencedColumn: $$ReportsTableReferences
                            ._listingIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (reporterId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.reporterId,
                        referencedTable: $$ReportsTableReferences
                            ._reporterIdTable(db),
                        referencedColumn: $$ReportsTableReferences
                            ._reporterIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReportsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReportsTable,
      Report,
      $$ReportsTableFilterComposer,
      $$ReportsTableOrderingComposer,
      $$ReportsTableAnnotationComposer,
      $$ReportsTableCreateCompanionBuilder,
      $$ReportsTableUpdateCompanionBuilder,
      (Report, $$ReportsTableReferences),
      Report,
      PrefetchHooks Function({bool listingId, bool reporterId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SavedDevicesTableTableManager get savedDevices =>
      $$SavedDevicesTableTableManager(_db, _db.savedDevices);
  $$ListingsTableTableManager get listings =>
      $$ListingsTableTableManager(_db, _db.listings);
  $$ListingPhotosTableTableManager get listingPhotos =>
      $$ListingPhotosTableTableManager(_db, _db.listingPhotos);
  $$ListingVideosTableTableManager get listingVideos =>
      $$ListingVideosTableTableManager(_db, _db.listingVideos);
  $$CareOffersTableTableManager get careOffers =>
      $$CareOffersTableTableManager(_db, _db.careOffers);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$ConversationsTableTableManager get conversations =>
      $$ConversationsTableTableManager(_db, _db.conversations);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
  $$ReportsTableTableManager get reports =>
      $$ReportsTableTableManager(_db, _db.reports);
}
