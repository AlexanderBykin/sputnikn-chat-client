// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_database.dart';

// ignore_for_file: type=lint
class $RoomTable extends Room with TableInfo<$RoomTable, RoomData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateUpdateMeta = const VerificationMeta(
    'dateUpdate',
  );
  @override
  late final GeneratedColumn<DateTime> dateUpdate = GeneratedColumn<DateTime>(
    'date_update',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    avatar,
    dateCreate,
    dateUpdate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    if (data.containsKey('date_update')) {
      context.handle(
        _dateUpdateMeta,
        dateUpdate.isAcceptableOrUnknown(data['date_update']!, _dateUpdateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoomData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
      dateUpdate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_update'],
      ),
    );
  }

  @override
  $RoomTable createAlias(String alias) {
    return $RoomTable(attachedDatabase, alias);
  }
}

class RoomData extends DataClass implements Insertable<RoomData> {
  final String id;
  final String title;
  final String? avatar;
  final DateTime dateCreate;
  final DateTime? dateUpdate;
  const RoomData({
    required this.id,
    required this.title,
    this.avatar,
    required this.dateCreate,
    this.dateUpdate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    map['date_create'] = Variable<DateTime>(dateCreate);
    if (!nullToAbsent || dateUpdate != null) {
      map['date_update'] = Variable<DateTime>(dateUpdate);
    }
    return map;
  }

  RoomCompanion toCompanion(bool nullToAbsent) {
    return RoomCompanion(
      id: Value(id),
      title: Value(title),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      dateCreate: Value(dateCreate),
      dateUpdate: dateUpdate == null && nullToAbsent
          ? const Value.absent()
          : Value(dateUpdate),
    );
  }

  factory RoomData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
      dateUpdate: serializer.fromJson<DateTime?>(json['dateUpdate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'avatar': serializer.toJson<String?>(avatar),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
      'dateUpdate': serializer.toJson<DateTime?>(dateUpdate),
    };
  }

  RoomData copyWith({
    String? id,
    String? title,
    Value<String?> avatar = const Value.absent(),
    DateTime? dateCreate,
    Value<DateTime?> dateUpdate = const Value.absent(),
  }) => RoomData(
    id: id ?? this.id,
    title: title ?? this.title,
    avatar: avatar.present ? avatar.value : this.avatar,
    dateCreate: dateCreate ?? this.dateCreate,
    dateUpdate: dateUpdate.present ? dateUpdate.value : this.dateUpdate,
  );
  RoomData copyWithCompanion(RoomCompanion data) {
    return RoomData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
      dateUpdate: data.dateUpdate.present
          ? data.dateUpdate.value
          : this.dateUpdate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, avatar, dateCreate, dateUpdate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomData &&
          other.id == this.id &&
          other.title == this.title &&
          other.avatar == this.avatar &&
          other.dateCreate == this.dateCreate &&
          other.dateUpdate == this.dateUpdate);
}

class RoomCompanion extends UpdateCompanion<RoomData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> avatar;
  final Value<DateTime> dateCreate;
  final Value<DateTime?> dateUpdate;
  final Value<int> rowid;
  const RoomCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.avatar = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomCompanion.insert({
    required String id,
    required String title,
    this.avatar = const Value.absent(),
    required DateTime dateCreate,
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       dateCreate = Value(dateCreate);
  static Insertable<RoomData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? avatar,
    Expression<DateTime>? dateCreate,
    Expression<DateTime>? dateUpdate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (avatar != null) 'avatar': avatar,
      if (dateCreate != null) 'date_create': dateCreate,
      if (dateUpdate != null) 'date_update': dateUpdate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? avatar,
    Value<DateTime>? dateCreate,
    Value<DateTime?>? dateUpdate,
    Value<int>? rowid,
  }) {
    return RoomCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
      dateCreate: dateCreate ?? this.dateCreate,
      dateUpdate: dateUpdate ?? this.dateUpdate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (dateUpdate.present) {
      map['date_update'] = Variable<DateTime>(dateUpdate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('avatar: $avatar, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserTable extends User with TableInfo<$UserTable, UserData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loginMeta = const VerificationMeta('login');
  @override
  late final GeneratedColumn<String> login = GeneratedColumn<String>(
    'login',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _passwordMeta = const VerificationMeta(
    'password',
  );
  @override
  late final GeneratedColumn<String> password = GeneratedColumn<String>(
    'password',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarMeta = const VerificationMeta('avatar');
  @override
  late final GeneratedColumn<String> avatar = GeneratedColumn<String>(
    'avatar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accessTokenMeta = const VerificationMeta(
    'accessToken',
  );
  @override
  late final GeneratedColumn<String> accessToken = GeneratedColumn<String>(
    'access_token',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateUpdateMeta = const VerificationMeta(
    'dateUpdate',
  );
  @override
  late final GeneratedColumn<DateTime> dateUpdate = GeneratedColumn<DateTime>(
    'date_update',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    login,
    password,
    fullName,
    avatar,
    accessToken,
    dateCreate,
    dateUpdate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('login')) {
      context.handle(
        _loginMeta,
        login.isAcceptableOrUnknown(data['login']!, _loginMeta),
      );
    }
    if (data.containsKey('password')) {
      context.handle(
        _passwordMeta,
        password.isAcceptableOrUnknown(data['password']!, _passwordMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('avatar')) {
      context.handle(
        _avatarMeta,
        avatar.isAcceptableOrUnknown(data['avatar']!, _avatarMeta),
      );
    }
    if (data.containsKey('access_token')) {
      context.handle(
        _accessTokenMeta,
        accessToken.isAcceptableOrUnknown(
          data['access_token']!,
          _accessTokenMeta,
        ),
      );
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    if (data.containsKey('date_update')) {
      context.handle(
        _dateUpdateMeta,
        dateUpdate.isAcceptableOrUnknown(data['date_update']!, _dateUpdateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      login: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}login'],
      ),
      password: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      avatar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar'],
      ),
      accessToken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}access_token'],
      ),
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
      dateUpdate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_update'],
      ),
    );
  }

  @override
  $UserTable createAlias(String alias) {
    return $UserTable(attachedDatabase, alias);
  }
}

class UserData extends DataClass implements Insertable<UserData> {
  final String id;
  final String? login;
  final String? password;
  final String fullName;
  final String? avatar;
  final String? accessToken;
  final DateTime dateCreate;
  final DateTime? dateUpdate;
  const UserData({
    required this.id,
    this.login,
    this.password,
    required this.fullName,
    this.avatar,
    this.accessToken,
    required this.dateCreate,
    this.dateUpdate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || login != null) {
      map['login'] = Variable<String>(login);
    }
    if (!nullToAbsent || password != null) {
      map['password'] = Variable<String>(password);
    }
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || avatar != null) {
      map['avatar'] = Variable<String>(avatar);
    }
    if (!nullToAbsent || accessToken != null) {
      map['access_token'] = Variable<String>(accessToken);
    }
    map['date_create'] = Variable<DateTime>(dateCreate);
    if (!nullToAbsent || dateUpdate != null) {
      map['date_update'] = Variable<DateTime>(dateUpdate);
    }
    return map;
  }

  UserCompanion toCompanion(bool nullToAbsent) {
    return UserCompanion(
      id: Value(id),
      login: login == null && nullToAbsent
          ? const Value.absent()
          : Value(login),
      password: password == null && nullToAbsent
          ? const Value.absent()
          : Value(password),
      fullName: Value(fullName),
      avatar: avatar == null && nullToAbsent
          ? const Value.absent()
          : Value(avatar),
      accessToken: accessToken == null && nullToAbsent
          ? const Value.absent()
          : Value(accessToken),
      dateCreate: Value(dateCreate),
      dateUpdate: dateUpdate == null && nullToAbsent
          ? const Value.absent()
          : Value(dateUpdate),
    );
  }

  factory UserData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserData(
      id: serializer.fromJson<String>(json['id']),
      login: serializer.fromJson<String?>(json['login']),
      password: serializer.fromJson<String?>(json['password']),
      fullName: serializer.fromJson<String>(json['fullName']),
      avatar: serializer.fromJson<String?>(json['avatar']),
      accessToken: serializer.fromJson<String?>(json['accessToken']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
      dateUpdate: serializer.fromJson<DateTime?>(json['dateUpdate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'login': serializer.toJson<String?>(login),
      'password': serializer.toJson<String?>(password),
      'fullName': serializer.toJson<String>(fullName),
      'avatar': serializer.toJson<String?>(avatar),
      'accessToken': serializer.toJson<String?>(accessToken),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
      'dateUpdate': serializer.toJson<DateTime?>(dateUpdate),
    };
  }

  UserData copyWith({
    String? id,
    Value<String?> login = const Value.absent(),
    Value<String?> password = const Value.absent(),
    String? fullName,
    Value<String?> avatar = const Value.absent(),
    Value<String?> accessToken = const Value.absent(),
    DateTime? dateCreate,
    Value<DateTime?> dateUpdate = const Value.absent(),
  }) => UserData(
    id: id ?? this.id,
    login: login.present ? login.value : this.login,
    password: password.present ? password.value : this.password,
    fullName: fullName ?? this.fullName,
    avatar: avatar.present ? avatar.value : this.avatar,
    accessToken: accessToken.present ? accessToken.value : this.accessToken,
    dateCreate: dateCreate ?? this.dateCreate,
    dateUpdate: dateUpdate.present ? dateUpdate.value : this.dateUpdate,
  );
  UserData copyWithCompanion(UserCompanion data) {
    return UserData(
      id: data.id.present ? data.id.value : this.id,
      login: data.login.present ? data.login.value : this.login,
      password: data.password.present ? data.password.value : this.password,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      avatar: data.avatar.present ? data.avatar.value : this.avatar,
      accessToken: data.accessToken.present
          ? data.accessToken.value
          : this.accessToken,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
      dateUpdate: data.dateUpdate.present
          ? data.dateUpdate.value
          : this.dateUpdate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserData(')
          ..write('id: $id, ')
          ..write('login: $login, ')
          ..write('password: $password, ')
          ..write('fullName: $fullName, ')
          ..write('avatar: $avatar, ')
          ..write('accessToken: $accessToken, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    login,
    password,
    fullName,
    avatar,
    accessToken,
    dateCreate,
    dateUpdate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserData &&
          other.id == this.id &&
          other.login == this.login &&
          other.password == this.password &&
          other.fullName == this.fullName &&
          other.avatar == this.avatar &&
          other.accessToken == this.accessToken &&
          other.dateCreate == this.dateCreate &&
          other.dateUpdate == this.dateUpdate);
}

class UserCompanion extends UpdateCompanion<UserData> {
  final Value<String> id;
  final Value<String?> login;
  final Value<String?> password;
  final Value<String> fullName;
  final Value<String?> avatar;
  final Value<String?> accessToken;
  final Value<DateTime> dateCreate;
  final Value<DateTime?> dateUpdate;
  final Value<int> rowid;
  const UserCompanion({
    this.id = const Value.absent(),
    this.login = const Value.absent(),
    this.password = const Value.absent(),
    this.fullName = const Value.absent(),
    this.avatar = const Value.absent(),
    this.accessToken = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserCompanion.insert({
    required String id,
    this.login = const Value.absent(),
    this.password = const Value.absent(),
    required String fullName,
    this.avatar = const Value.absent(),
    this.accessToken = const Value.absent(),
    required DateTime dateCreate,
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       fullName = Value(fullName),
       dateCreate = Value(dateCreate);
  static Insertable<UserData> custom({
    Expression<String>? id,
    Expression<String>? login,
    Expression<String>? password,
    Expression<String>? fullName,
    Expression<String>? avatar,
    Expression<String>? accessToken,
    Expression<DateTime>? dateCreate,
    Expression<DateTime>? dateUpdate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (login != null) 'login': login,
      if (password != null) 'password': password,
      if (fullName != null) 'full_name': fullName,
      if (avatar != null) 'avatar': avatar,
      if (accessToken != null) 'access_token': accessToken,
      if (dateCreate != null) 'date_create': dateCreate,
      if (dateUpdate != null) 'date_update': dateUpdate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserCompanion copyWith({
    Value<String>? id,
    Value<String?>? login,
    Value<String?>? password,
    Value<String>? fullName,
    Value<String?>? avatar,
    Value<String?>? accessToken,
    Value<DateTime>? dateCreate,
    Value<DateTime?>? dateUpdate,
    Value<int>? rowid,
  }) {
    return UserCompanion(
      id: id ?? this.id,
      login: login ?? this.login,
      password: password ?? this.password,
      fullName: fullName ?? this.fullName,
      avatar: avatar ?? this.avatar,
      accessToken: accessToken ?? this.accessToken,
      dateCreate: dateCreate ?? this.dateCreate,
      dateUpdate: dateUpdate ?? this.dateUpdate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (login.present) {
      map['login'] = Variable<String>(login.value);
    }
    if (password.present) {
      map['password'] = Variable<String>(password.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (avatar.present) {
      map['avatar'] = Variable<String>(avatar.value);
    }
    if (accessToken.present) {
      map['access_token'] = Variable<String>(accessToken.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (dateUpdate.present) {
      map['date_update'] = Variable<DateTime>(dateUpdate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCompanion(')
          ..write('id: $id, ')
          ..write('login: $login, ')
          ..write('password: $password, ')
          ..write('fullName: $fullName, ')
          ..write('avatar: $avatar, ')
          ..write('accessToken: $accessToken, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomEventMessageTable extends RoomEventMessage
    with TableInfo<$RoomEventMessageTable, RoomEventMessageData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomEventMessageTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES room (id)',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES user (id)',
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateEditMeta = const VerificationMeta(
    'dateEdit',
  );
  @override
  late final GeneratedColumn<DateTime> dateEdit = GeneratedColumn<DateTime>(
    'date_edit',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentMessageIdMeta = const VerificationMeta(
    'parentMessageId',
  );
  @override
  late final GeneratedColumn<String> parentMessageId = GeneratedColumn<String>(
    'parent_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES room_event_message (id)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    userId,
    content,
    version,
    dateCreate,
    dateEdit,
    parentMessageId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_event_message';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomEventMessageData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    if (data.containsKey('date_edit')) {
      context.handle(
        _dateEditMeta,
        dateEdit.isAcceptableOrUnknown(data['date_edit']!, _dateEditMeta),
      );
    } else if (isInserting) {
      context.missing(_dateEditMeta);
    }
    if (data.containsKey('parent_message_id')) {
      context.handle(
        _parentMessageIdMeta,
        parentMessageId.isAcceptableOrUnknown(
          data['parent_message_id']!,
          _parentMessageIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoomEventMessageData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomEventMessageData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
      dateEdit: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_edit'],
      )!,
      parentMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_message_id'],
      ),
    );
  }

  @override
  $RoomEventMessageTable createAlias(String alias) {
    return $RoomEventMessageTable(attachedDatabase, alias);
  }
}

class RoomEventMessageData extends DataClass
    implements Insertable<RoomEventMessageData> {
  final String id;
  final String roomId;
  final String userId;
  final String content;
  final int version;
  final DateTime dateCreate;
  final DateTime dateEdit;
  final String? parentMessageId;
  const RoomEventMessageData({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.content,
    required this.version,
    required this.dateCreate,
    required this.dateEdit,
    this.parentMessageId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_id'] = Variable<String>(roomId);
    map['user_id'] = Variable<String>(userId);
    map['content'] = Variable<String>(content);
    map['version'] = Variable<int>(version);
    map['date_create'] = Variable<DateTime>(dateCreate);
    map['date_edit'] = Variable<DateTime>(dateEdit);
    if (!nullToAbsent || parentMessageId != null) {
      map['parent_message_id'] = Variable<String>(parentMessageId);
    }
    return map;
  }

  RoomEventMessageCompanion toCompanion(bool nullToAbsent) {
    return RoomEventMessageCompanion(
      id: Value(id),
      roomId: Value(roomId),
      userId: Value(userId),
      content: Value(content),
      version: Value(version),
      dateCreate: Value(dateCreate),
      dateEdit: Value(dateEdit),
      parentMessageId: parentMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentMessageId),
    );
  }

  factory RoomEventMessageData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomEventMessageData(
      id: serializer.fromJson<String>(json['id']),
      roomId: serializer.fromJson<String>(json['roomId']),
      userId: serializer.fromJson<String>(json['userId']),
      content: serializer.fromJson<String>(json['content']),
      version: serializer.fromJson<int>(json['version']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
      dateEdit: serializer.fromJson<DateTime>(json['dateEdit']),
      parentMessageId: serializer.fromJson<String?>(json['parentMessageId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomId': serializer.toJson<String>(roomId),
      'userId': serializer.toJson<String>(userId),
      'content': serializer.toJson<String>(content),
      'version': serializer.toJson<int>(version),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
      'dateEdit': serializer.toJson<DateTime>(dateEdit),
      'parentMessageId': serializer.toJson<String?>(parentMessageId),
    };
  }

  RoomEventMessageData copyWith({
    String? id,
    String? roomId,
    String? userId,
    String? content,
    int? version,
    DateTime? dateCreate,
    DateTime? dateEdit,
    Value<String?> parentMessageId = const Value.absent(),
  }) => RoomEventMessageData(
    id: id ?? this.id,
    roomId: roomId ?? this.roomId,
    userId: userId ?? this.userId,
    content: content ?? this.content,
    version: version ?? this.version,
    dateCreate: dateCreate ?? this.dateCreate,
    dateEdit: dateEdit ?? this.dateEdit,
    parentMessageId: parentMessageId.present
        ? parentMessageId.value
        : this.parentMessageId,
  );
  RoomEventMessageData copyWithCompanion(RoomEventMessageCompanion data) {
    return RoomEventMessageData(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      userId: data.userId.present ? data.userId.value : this.userId,
      content: data.content.present ? data.content.value : this.content,
      version: data.version.present ? data.version.value : this.version,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
      dateEdit: data.dateEdit.present ? data.dateEdit.value : this.dateEdit,
      parentMessageId: data.parentMessageId.present
          ? data.parentMessageId.value
          : this.parentMessageId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageData(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('userId: $userId, ')
          ..write('content: $content, ')
          ..write('version: $version, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateEdit: $dateEdit, ')
          ..write('parentMessageId: $parentMessageId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomId,
    userId,
    content,
    version,
    dateCreate,
    dateEdit,
    parentMessageId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomEventMessageData &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.userId == this.userId &&
          other.content == this.content &&
          other.version == this.version &&
          other.dateCreate == this.dateCreate &&
          other.dateEdit == this.dateEdit &&
          other.parentMessageId == this.parentMessageId);
}

class RoomEventMessageCompanion extends UpdateCompanion<RoomEventMessageData> {
  final Value<String> id;
  final Value<String> roomId;
  final Value<String> userId;
  final Value<String> content;
  final Value<int> version;
  final Value<DateTime> dateCreate;
  final Value<DateTime> dateEdit;
  final Value<String?> parentMessageId;
  final Value<int> rowid;
  const RoomEventMessageCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.userId = const Value.absent(),
    this.content = const Value.absent(),
    this.version = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.dateEdit = const Value.absent(),
    this.parentMessageId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomEventMessageCompanion.insert({
    required String id,
    required String roomId,
    required String userId,
    required String content,
    required int version,
    required DateTime dateCreate,
    required DateTime dateEdit,
    this.parentMessageId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomId = Value(roomId),
       userId = Value(userId),
       content = Value(content),
       version = Value(version),
       dateCreate = Value(dateCreate),
       dateEdit = Value(dateEdit);
  static Insertable<RoomEventMessageData> custom({
    Expression<String>? id,
    Expression<String>? roomId,
    Expression<String>? userId,
    Expression<String>? content,
    Expression<int>? version,
    Expression<DateTime>? dateCreate,
    Expression<DateTime>? dateEdit,
    Expression<String>? parentMessageId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (userId != null) 'user_id': userId,
      if (content != null) 'content': content,
      if (version != null) 'version': version,
      if (dateCreate != null) 'date_create': dateCreate,
      if (dateEdit != null) 'date_edit': dateEdit,
      if (parentMessageId != null) 'parent_message_id': parentMessageId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomEventMessageCompanion copyWith({
    Value<String>? id,
    Value<String>? roomId,
    Value<String>? userId,
    Value<String>? content,
    Value<int>? version,
    Value<DateTime>? dateCreate,
    Value<DateTime>? dateEdit,
    Value<String?>? parentMessageId,
    Value<int>? rowid,
  }) {
    return RoomEventMessageCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      content: content ?? this.content,
      version: version ?? this.version,
      dateCreate: dateCreate ?? this.dateCreate,
      dateEdit: dateEdit ?? this.dateEdit,
      parentMessageId: parentMessageId ?? this.parentMessageId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (dateEdit.present) {
      map['date_edit'] = Variable<DateTime>(dateEdit.value);
    }
    if (parentMessageId.present) {
      map['parent_message_id'] = Variable<String>(parentMessageId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('userId: $userId, ')
          ..write('content: $content, ')
          ..write('version: $version, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateEdit: $dateEdit, ')
          ..write('parentMessageId: $parentMessageId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomEventMessageAttachmentTable extends RoomEventMessageAttachment
    with
        TableInfo<
          $RoomEventMessageAttachmentTable,
          RoomEventMessageAttachmentData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomEventMessageAttachmentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomEventMessageIdMeta =
      const VerificationMeta('roomEventMessageId');
  @override
  late final GeneratedColumn<String> roomEventMessageId =
      GeneratedColumn<String>(
        'room_event_message_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'REFERENCES room_event_message (id)',
      );
  static const VerificationMeta _chatAttachmentIdMeta = const VerificationMeta(
    'chatAttachmentId',
  );
  @override
  late final GeneratedColumn<String> chatAttachmentId = GeneratedColumn<String>(
    'chat_attachment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomEventMessageId,
    chatAttachmentId,
    mimeType,
    dateCreate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_event_message_attachment';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomEventMessageAttachmentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_event_message_id')) {
      context.handle(
        _roomEventMessageIdMeta,
        roomEventMessageId.isAcceptableOrUnknown(
          data['room_event_message_id']!,
          _roomEventMessageIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roomEventMessageIdMeta);
    }
    if (data.containsKey('chat_attachment_id')) {
      context.handle(
        _chatAttachmentIdMeta,
        chatAttachmentId.isAcceptableOrUnknown(
          data['chat_attachment_id']!,
          _chatAttachmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_chatAttachmentIdMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {roomEventMessageId, chatAttachmentId},
  ];
  @override
  RoomEventMessageAttachmentData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomEventMessageAttachmentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomEventMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_event_message_id'],
      )!,
      chatAttachmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chat_attachment_id'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
    );
  }

  @override
  $RoomEventMessageAttachmentTable createAlias(String alias) {
    return $RoomEventMessageAttachmentTable(attachedDatabase, alias);
  }
}

class RoomEventMessageAttachmentData extends DataClass
    implements Insertable<RoomEventMessageAttachmentData> {
  final String id;
  final String roomEventMessageId;
  final String chatAttachmentId;
  final String mimeType;
  final DateTime dateCreate;
  const RoomEventMessageAttachmentData({
    required this.id,
    required this.roomEventMessageId,
    required this.chatAttachmentId,
    required this.mimeType,
    required this.dateCreate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_event_message_id'] = Variable<String>(roomEventMessageId);
    map['chat_attachment_id'] = Variable<String>(chatAttachmentId);
    map['mime_type'] = Variable<String>(mimeType);
    map['date_create'] = Variable<DateTime>(dateCreate);
    return map;
  }

  RoomEventMessageAttachmentCompanion toCompanion(bool nullToAbsent) {
    return RoomEventMessageAttachmentCompanion(
      id: Value(id),
      roomEventMessageId: Value(roomEventMessageId),
      chatAttachmentId: Value(chatAttachmentId),
      mimeType: Value(mimeType),
      dateCreate: Value(dateCreate),
    );
  }

  factory RoomEventMessageAttachmentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomEventMessageAttachmentData(
      id: serializer.fromJson<String>(json['id']),
      roomEventMessageId: serializer.fromJson<String>(
        json['roomEventMessageId'],
      ),
      chatAttachmentId: serializer.fromJson<String>(json['chatAttachmentId']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomEventMessageId': serializer.toJson<String>(roomEventMessageId),
      'chatAttachmentId': serializer.toJson<String>(chatAttachmentId),
      'mimeType': serializer.toJson<String>(mimeType),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
    };
  }

  RoomEventMessageAttachmentData copyWith({
    String? id,
    String? roomEventMessageId,
    String? chatAttachmentId,
    String? mimeType,
    DateTime? dateCreate,
  }) => RoomEventMessageAttachmentData(
    id: id ?? this.id,
    roomEventMessageId: roomEventMessageId ?? this.roomEventMessageId,
    chatAttachmentId: chatAttachmentId ?? this.chatAttachmentId,
    mimeType: mimeType ?? this.mimeType,
    dateCreate: dateCreate ?? this.dateCreate,
  );
  RoomEventMessageAttachmentData copyWithCompanion(
    RoomEventMessageAttachmentCompanion data,
  ) {
    return RoomEventMessageAttachmentData(
      id: data.id.present ? data.id.value : this.id,
      roomEventMessageId: data.roomEventMessageId.present
          ? data.roomEventMessageId.value
          : this.roomEventMessageId,
      chatAttachmentId: data.chatAttachmentId.present
          ? data.chatAttachmentId.value
          : this.chatAttachmentId,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageAttachmentData(')
          ..write('id: $id, ')
          ..write('roomEventMessageId: $roomEventMessageId, ')
          ..write('chatAttachmentId: $chatAttachmentId, ')
          ..write('mimeType: $mimeType, ')
          ..write('dateCreate: $dateCreate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomEventMessageId,
    chatAttachmentId,
    mimeType,
    dateCreate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomEventMessageAttachmentData &&
          other.id == this.id &&
          other.roomEventMessageId == this.roomEventMessageId &&
          other.chatAttachmentId == this.chatAttachmentId &&
          other.mimeType == this.mimeType &&
          other.dateCreate == this.dateCreate);
}

class RoomEventMessageAttachmentCompanion
    extends UpdateCompanion<RoomEventMessageAttachmentData> {
  final Value<String> id;
  final Value<String> roomEventMessageId;
  final Value<String> chatAttachmentId;
  final Value<String> mimeType;
  final Value<DateTime> dateCreate;
  final Value<int> rowid;
  const RoomEventMessageAttachmentCompanion({
    this.id = const Value.absent(),
    this.roomEventMessageId = const Value.absent(),
    this.chatAttachmentId = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomEventMessageAttachmentCompanion.insert({
    required String id,
    required String roomEventMessageId,
    required String chatAttachmentId,
    required String mimeType,
    required DateTime dateCreate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomEventMessageId = Value(roomEventMessageId),
       chatAttachmentId = Value(chatAttachmentId),
       mimeType = Value(mimeType),
       dateCreate = Value(dateCreate);
  static Insertable<RoomEventMessageAttachmentData> custom({
    Expression<String>? id,
    Expression<String>? roomEventMessageId,
    Expression<String>? chatAttachmentId,
    Expression<String>? mimeType,
    Expression<DateTime>? dateCreate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomEventMessageId != null)
        'room_event_message_id': roomEventMessageId,
      if (chatAttachmentId != null) 'chat_attachment_id': chatAttachmentId,
      if (mimeType != null) 'mime_type': mimeType,
      if (dateCreate != null) 'date_create': dateCreate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomEventMessageAttachmentCompanion copyWith({
    Value<String>? id,
    Value<String>? roomEventMessageId,
    Value<String>? chatAttachmentId,
    Value<String>? mimeType,
    Value<DateTime>? dateCreate,
    Value<int>? rowid,
  }) {
    return RoomEventMessageAttachmentCompanion(
      id: id ?? this.id,
      roomEventMessageId: roomEventMessageId ?? this.roomEventMessageId,
      chatAttachmentId: chatAttachmentId ?? this.chatAttachmentId,
      mimeType: mimeType ?? this.mimeType,
      dateCreate: dateCreate ?? this.dateCreate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomEventMessageId.present) {
      map['room_event_message_id'] = Variable<String>(roomEventMessageId.value);
    }
    if (chatAttachmentId.present) {
      map['chat_attachment_id'] = Variable<String>(chatAttachmentId.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageAttachmentCompanion(')
          ..write('id: $id, ')
          ..write('roomEventMessageId: $roomEventMessageId, ')
          ..write('chatAttachmentId: $chatAttachmentId, ')
          ..write('mimeType: $mimeType, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomEventMessageReactionTable extends RoomEventMessageReaction
    with
        TableInfo<
          $RoomEventMessageReactionTable,
          RoomEventMessageReactionData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomEventMessageReactionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomEventMessageIdMeta =
      const VerificationMeta('roomEventMessageId');
  @override
  late final GeneratedColumn<String> roomEventMessageId =
      GeneratedColumn<String>(
        'room_event_message_id',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'REFERENCES room_event_message (id)',
      );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES user (id)',
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomEventMessageId,
    userId,
    content,
    dateCreate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_event_message_reaction';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomEventMessageReactionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_event_message_id')) {
      context.handle(
        _roomEventMessageIdMeta,
        roomEventMessageId.isAcceptableOrUnknown(
          data['room_event_message_id']!,
          _roomEventMessageIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roomEventMessageIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {roomEventMessageId, userId},
  ];
  @override
  RoomEventMessageReactionData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomEventMessageReactionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomEventMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_event_message_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
    );
  }

  @override
  $RoomEventMessageReactionTable createAlias(String alias) {
    return $RoomEventMessageReactionTable(attachedDatabase, alias);
  }
}

class RoomEventMessageReactionData extends DataClass
    implements Insertable<RoomEventMessageReactionData> {
  final String id;
  final String roomEventMessageId;
  final String userId;
  final String content;
  final DateTime dateCreate;
  const RoomEventMessageReactionData({
    required this.id,
    required this.roomEventMessageId,
    required this.userId,
    required this.content,
    required this.dateCreate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_event_message_id'] = Variable<String>(roomEventMessageId);
    map['user_id'] = Variable<String>(userId);
    map['content'] = Variable<String>(content);
    map['date_create'] = Variable<DateTime>(dateCreate);
    return map;
  }

  RoomEventMessageReactionCompanion toCompanion(bool nullToAbsent) {
    return RoomEventMessageReactionCompanion(
      id: Value(id),
      roomEventMessageId: Value(roomEventMessageId),
      userId: Value(userId),
      content: Value(content),
      dateCreate: Value(dateCreate),
    );
  }

  factory RoomEventMessageReactionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomEventMessageReactionData(
      id: serializer.fromJson<String>(json['id']),
      roomEventMessageId: serializer.fromJson<String>(
        json['roomEventMessageId'],
      ),
      userId: serializer.fromJson<String>(json['userId']),
      content: serializer.fromJson<String>(json['content']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomEventMessageId': serializer.toJson<String>(roomEventMessageId),
      'userId': serializer.toJson<String>(userId),
      'content': serializer.toJson<String>(content),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
    };
  }

  RoomEventMessageReactionData copyWith({
    String? id,
    String? roomEventMessageId,
    String? userId,
    String? content,
    DateTime? dateCreate,
  }) => RoomEventMessageReactionData(
    id: id ?? this.id,
    roomEventMessageId: roomEventMessageId ?? this.roomEventMessageId,
    userId: userId ?? this.userId,
    content: content ?? this.content,
    dateCreate: dateCreate ?? this.dateCreate,
  );
  RoomEventMessageReactionData copyWithCompanion(
    RoomEventMessageReactionCompanion data,
  ) {
    return RoomEventMessageReactionData(
      id: data.id.present ? data.id.value : this.id,
      roomEventMessageId: data.roomEventMessageId.present
          ? data.roomEventMessageId.value
          : this.roomEventMessageId,
      userId: data.userId.present ? data.userId.value : this.userId,
      content: data.content.present ? data.content.value : this.content,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageReactionData(')
          ..write('id: $id, ')
          ..write('roomEventMessageId: $roomEventMessageId, ')
          ..write('userId: $userId, ')
          ..write('content: $content, ')
          ..write('dateCreate: $dateCreate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, roomEventMessageId, userId, content, dateCreate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomEventMessageReactionData &&
          other.id == this.id &&
          other.roomEventMessageId == this.roomEventMessageId &&
          other.userId == this.userId &&
          other.content == this.content &&
          other.dateCreate == this.dateCreate);
}

class RoomEventMessageReactionCompanion
    extends UpdateCompanion<RoomEventMessageReactionData> {
  final Value<String> id;
  final Value<String> roomEventMessageId;
  final Value<String> userId;
  final Value<String> content;
  final Value<DateTime> dateCreate;
  final Value<int> rowid;
  const RoomEventMessageReactionCompanion({
    this.id = const Value.absent(),
    this.roomEventMessageId = const Value.absent(),
    this.userId = const Value.absent(),
    this.content = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomEventMessageReactionCompanion.insert({
    required String id,
    required String roomEventMessageId,
    required String userId,
    required String content,
    required DateTime dateCreate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomEventMessageId = Value(roomEventMessageId),
       userId = Value(userId),
       content = Value(content),
       dateCreate = Value(dateCreate);
  static Insertable<RoomEventMessageReactionData> custom({
    Expression<String>? id,
    Expression<String>? roomEventMessageId,
    Expression<String>? userId,
    Expression<String>? content,
    Expression<DateTime>? dateCreate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomEventMessageId != null)
        'room_event_message_id': roomEventMessageId,
      if (userId != null) 'user_id': userId,
      if (content != null) 'content': content,
      if (dateCreate != null) 'date_create': dateCreate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomEventMessageReactionCompanion copyWith({
    Value<String>? id,
    Value<String>? roomEventMessageId,
    Value<String>? userId,
    Value<String>? content,
    Value<DateTime>? dateCreate,
    Value<int>? rowid,
  }) {
    return RoomEventMessageReactionCompanion(
      id: id ?? this.id,
      roomEventMessageId: roomEventMessageId ?? this.roomEventMessageId,
      userId: userId ?? this.userId,
      content: content ?? this.content,
      dateCreate: dateCreate ?? this.dateCreate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomEventMessageId.present) {
      map['room_event_message_id'] = Variable<String>(roomEventMessageId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventMessageReactionCompanion(')
          ..write('id: $id, ')
          ..write('roomEventMessageId: $roomEventMessageId, ')
          ..write('userId: $userId, ')
          ..write('content: $content, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomEventSystemTable extends RoomEventSystem
    with TableInfo<$RoomEventSystemTable, RoomEventSystemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomEventSystemTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    version,
    content,
    dateCreate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_event_system';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomEventSystemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoomEventSystemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomEventSystemData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
    );
  }

  @override
  $RoomEventSystemTable createAlias(String alias) {
    return $RoomEventSystemTable(attachedDatabase, alias);
  }
}

class RoomEventSystemData extends DataClass
    implements Insertable<RoomEventSystemData> {
  final String id;
  final String roomId;
  final int version;
  final String content;
  final DateTime dateCreate;
  const RoomEventSystemData({
    required this.id,
    required this.roomId,
    required this.version,
    required this.content,
    required this.dateCreate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['room_id'] = Variable<String>(roomId);
    map['version'] = Variable<int>(version);
    map['content'] = Variable<String>(content);
    map['date_create'] = Variable<DateTime>(dateCreate);
    return map;
  }

  RoomEventSystemCompanion toCompanion(bool nullToAbsent) {
    return RoomEventSystemCompanion(
      id: Value(id),
      roomId: Value(roomId),
      version: Value(version),
      content: Value(content),
      dateCreate: Value(dateCreate),
    );
  }

  factory RoomEventSystemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomEventSystemData(
      id: serializer.fromJson<String>(json['id']),
      roomId: serializer.fromJson<String>(json['roomId']),
      version: serializer.fromJson<int>(json['version']),
      content: serializer.fromJson<String>(json['content']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'roomId': serializer.toJson<String>(roomId),
      'version': serializer.toJson<int>(version),
      'content': serializer.toJson<String>(content),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
    };
  }

  RoomEventSystemData copyWith({
    String? id,
    String? roomId,
    int? version,
    String? content,
    DateTime? dateCreate,
  }) => RoomEventSystemData(
    id: id ?? this.id,
    roomId: roomId ?? this.roomId,
    version: version ?? this.version,
    content: content ?? this.content,
    dateCreate: dateCreate ?? this.dateCreate,
  );
  RoomEventSystemData copyWithCompanion(RoomEventSystemCompanion data) {
    return RoomEventSystemData(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      version: data.version.present ? data.version.value : this.version,
      content: data.content.present ? data.content.value : this.content,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventSystemData(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('version: $version, ')
          ..write('content: $content, ')
          ..write('dateCreate: $dateCreate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, roomId, version, content, dateCreate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomEventSystemData &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.version == this.version &&
          other.content == this.content &&
          other.dateCreate == this.dateCreate);
}

class RoomEventSystemCompanion extends UpdateCompanion<RoomEventSystemData> {
  final Value<String> id;
  final Value<String> roomId;
  final Value<int> version;
  final Value<String> content;
  final Value<DateTime> dateCreate;
  final Value<int> rowid;
  const RoomEventSystemCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.version = const Value.absent(),
    this.content = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomEventSystemCompanion.insert({
    required String id,
    required String roomId,
    required int version,
    required String content,
    required DateTime dateCreate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       roomId = Value(roomId),
       version = Value(version),
       content = Value(content),
       dateCreate = Value(dateCreate);
  static Insertable<RoomEventSystemData> custom({
    Expression<String>? id,
    Expression<String>? roomId,
    Expression<int>? version,
    Expression<String>? content,
    Expression<DateTime>? dateCreate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (version != null) 'version': version,
      if (content != null) 'content': content,
      if (dateCreate != null) 'date_create': dateCreate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomEventSystemCompanion copyWith({
    Value<String>? id,
    Value<String>? roomId,
    Value<int>? version,
    Value<String>? content,
    Value<DateTime>? dateCreate,
    Value<int>? rowid,
  }) {
    return RoomEventSystemCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      version: version ?? this.version,
      content: content ?? this.content,
      dateCreate: dateCreate ?? this.dateCreate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomEventSystemCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('version: $version, ')
          ..write('content: $content, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomMemberTable extends RoomMember
    with TableInfo<$RoomMemberTable, RoomMemberData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomMemberTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES room (id)',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES user (id)',
  );
  @override
  late final GeneratedColumnWithTypeConverter<MemberStatus, int> memberStatus =
      GeneratedColumn<int>(
        'member_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<MemberStatus>($RoomMemberTable.$convertermemberStatus);
  static const VerificationMeta _permissionMeta = const VerificationMeta(
    'permission',
  );
  @override
  late final GeneratedColumn<int> permission = GeneratedColumn<int>(
    'permission',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateUpdateMeta = const VerificationMeta(
    'dateUpdate',
  );
  @override
  late final GeneratedColumn<DateTime> dateUpdate = GeneratedColumn<DateTime>(
    'date_update',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    roomId,
    userId,
    memberStatus,
    permission,
    dateCreate,
    dateUpdate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_member';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomMemberData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('permission')) {
      context.handle(
        _permissionMeta,
        permission.isAcceptableOrUnknown(data['permission']!, _permissionMeta),
      );
    } else if (isInserting) {
      context.missing(_permissionMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    if (data.containsKey('date_update')) {
      context.handle(
        _dateUpdateMeta,
        dateUpdate.isAcceptableOrUnknown(data['date_update']!, _dateUpdateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {roomId, userId};
  @override
  RoomMemberData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomMemberData(
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      memberStatus: $RoomMemberTable.$convertermemberStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}member_status'],
        )!,
      ),
      permission: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}permission'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
      dateUpdate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_update'],
      ),
    );
  }

  @override
  $RoomMemberTable createAlias(String alias) {
    return $RoomMemberTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MemberStatus, int, int> $convertermemberStatus =
      const EnumIndexConverter<MemberStatus>(MemberStatus.values);
}

class RoomMemberData extends DataClass implements Insertable<RoomMemberData> {
  final String roomId;
  final String userId;
  final MemberStatus memberStatus;
  final int permission;
  final DateTime dateCreate;
  final DateTime? dateUpdate;
  const RoomMemberData({
    required this.roomId,
    required this.userId,
    required this.memberStatus,
    required this.permission,
    required this.dateCreate,
    this.dateUpdate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['room_id'] = Variable<String>(roomId);
    map['user_id'] = Variable<String>(userId);
    {
      map['member_status'] = Variable<int>(
        $RoomMemberTable.$convertermemberStatus.toSql(memberStatus),
      );
    }
    map['permission'] = Variable<int>(permission);
    map['date_create'] = Variable<DateTime>(dateCreate);
    if (!nullToAbsent || dateUpdate != null) {
      map['date_update'] = Variable<DateTime>(dateUpdate);
    }
    return map;
  }

  RoomMemberCompanion toCompanion(bool nullToAbsent) {
    return RoomMemberCompanion(
      roomId: Value(roomId),
      userId: Value(userId),
      memberStatus: Value(memberStatus),
      permission: Value(permission),
      dateCreate: Value(dateCreate),
      dateUpdate: dateUpdate == null && nullToAbsent
          ? const Value.absent()
          : Value(dateUpdate),
    );
  }

  factory RoomMemberData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomMemberData(
      roomId: serializer.fromJson<String>(json['roomId']),
      userId: serializer.fromJson<String>(json['userId']),
      memberStatus: $RoomMemberTable.$convertermemberStatus.fromJson(
        serializer.fromJson<int>(json['memberStatus']),
      ),
      permission: serializer.fromJson<int>(json['permission']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
      dateUpdate: serializer.fromJson<DateTime?>(json['dateUpdate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'roomId': serializer.toJson<String>(roomId),
      'userId': serializer.toJson<String>(userId),
      'memberStatus': serializer.toJson<int>(
        $RoomMemberTable.$convertermemberStatus.toJson(memberStatus),
      ),
      'permission': serializer.toJson<int>(permission),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
      'dateUpdate': serializer.toJson<DateTime?>(dateUpdate),
    };
  }

  RoomMemberData copyWith({
    String? roomId,
    String? userId,
    MemberStatus? memberStatus,
    int? permission,
    DateTime? dateCreate,
    Value<DateTime?> dateUpdate = const Value.absent(),
  }) => RoomMemberData(
    roomId: roomId ?? this.roomId,
    userId: userId ?? this.userId,
    memberStatus: memberStatus ?? this.memberStatus,
    permission: permission ?? this.permission,
    dateCreate: dateCreate ?? this.dateCreate,
    dateUpdate: dateUpdate.present ? dateUpdate.value : this.dateUpdate,
  );
  RoomMemberData copyWithCompanion(RoomMemberCompanion data) {
    return RoomMemberData(
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      userId: data.userId.present ? data.userId.value : this.userId,
      memberStatus: data.memberStatus.present
          ? data.memberStatus.value
          : this.memberStatus,
      permission: data.permission.present
          ? data.permission.value
          : this.permission,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
      dateUpdate: data.dateUpdate.present
          ? data.dateUpdate.value
          : this.dateUpdate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomMemberData(')
          ..write('roomId: $roomId, ')
          ..write('userId: $userId, ')
          ..write('memberStatus: $memberStatus, ')
          ..write('permission: $permission, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    roomId,
    userId,
    memberStatus,
    permission,
    dateCreate,
    dateUpdate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomMemberData &&
          other.roomId == this.roomId &&
          other.userId == this.userId &&
          other.memberStatus == this.memberStatus &&
          other.permission == this.permission &&
          other.dateCreate == this.dateCreate &&
          other.dateUpdate == this.dateUpdate);
}

class RoomMemberCompanion extends UpdateCompanion<RoomMemberData> {
  final Value<String> roomId;
  final Value<String> userId;
  final Value<MemberStatus> memberStatus;
  final Value<int> permission;
  final Value<DateTime> dateCreate;
  final Value<DateTime?> dateUpdate;
  final Value<int> rowid;
  const RoomMemberCompanion({
    this.roomId = const Value.absent(),
    this.userId = const Value.absent(),
    this.memberStatus = const Value.absent(),
    this.permission = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomMemberCompanion.insert({
    required String roomId,
    required String userId,
    required MemberStatus memberStatus,
    required int permission,
    required DateTime dateCreate,
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : roomId = Value(roomId),
       userId = Value(userId),
       memberStatus = Value(memberStatus),
       permission = Value(permission),
       dateCreate = Value(dateCreate);
  static Insertable<RoomMemberData> custom({
    Expression<String>? roomId,
    Expression<String>? userId,
    Expression<int>? memberStatus,
    Expression<int>? permission,
    Expression<DateTime>? dateCreate,
    Expression<DateTime>? dateUpdate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (roomId != null) 'room_id': roomId,
      if (userId != null) 'user_id': userId,
      if (memberStatus != null) 'member_status': memberStatus,
      if (permission != null) 'permission': permission,
      if (dateCreate != null) 'date_create': dateCreate,
      if (dateUpdate != null) 'date_update': dateUpdate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomMemberCompanion copyWith({
    Value<String>? roomId,
    Value<String>? userId,
    Value<MemberStatus>? memberStatus,
    Value<int>? permission,
    Value<DateTime>? dateCreate,
    Value<DateTime?>? dateUpdate,
    Value<int>? rowid,
  }) {
    return RoomMemberCompanion(
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      memberStatus: memberStatus ?? this.memberStatus,
      permission: permission ?? this.permission,
      dateCreate: dateCreate ?? this.dateCreate,
      dateUpdate: dateUpdate ?? this.dateUpdate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (memberStatus.present) {
      map['member_status'] = Variable<int>(
        $RoomMemberTable.$convertermemberStatus.toSql(memberStatus.value),
      );
    }
    if (permission.present) {
      map['permission'] = Variable<int>(permission.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (dateUpdate.present) {
      map['date_update'] = Variable<DateTime>(dateUpdate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomMemberCompanion(')
          ..write('roomId: $roomId, ')
          ..write('userId: $userId, ')
          ..write('memberStatus: $memberStatus, ')
          ..write('permission: $permission, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoomReadMarkerTable extends RoomReadMarker
    with TableInfo<$RoomReadMarkerTable, RoomReadMarkerData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomReadMarkerTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<String> roomId = GeneratedColumn<String>(
    'room_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES room (id)',
  );
  static const VerificationMeta _parentMessageIdMeta = const VerificationMeta(
    'parentMessageId',
  );
  @override
  late final GeneratedColumn<String> parentMessageId = GeneratedColumn<String>(
    'parent_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES room_event_message (id)',
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES user (id)',
  );
  static const VerificationMeta _lastReadMarkerMeta = const VerificationMeta(
    'lastReadMarker',
  );
  @override
  late final GeneratedColumn<DateTime> lastReadMarker =
      GeneratedColumn<DateTime>(
        'last_read_marker',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _dateCreateMeta = const VerificationMeta(
    'dateCreate',
  );
  @override
  late final GeneratedColumn<DateTime> dateCreate = GeneratedColumn<DateTime>(
    'date_create',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateUpdateMeta = const VerificationMeta(
    'dateUpdate',
  );
  @override
  late final GeneratedColumn<DateTime> dateUpdate = GeneratedColumn<DateTime>(
    'date_update',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    roomId,
    parentMessageId,
    userId,
    lastReadMarker,
    dateCreate,
    dateUpdate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'room_read_marker';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoomReadMarkerData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_roomIdMeta);
    }
    if (data.containsKey('parent_message_id')) {
      context.handle(
        _parentMessageIdMeta,
        parentMessageId.isAcceptableOrUnknown(
          data['parent_message_id']!,
          _parentMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('last_read_marker')) {
      context.handle(
        _lastReadMarkerMeta,
        lastReadMarker.isAcceptableOrUnknown(
          data['last_read_marker']!,
          _lastReadMarkerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastReadMarkerMeta);
    }
    if (data.containsKey('date_create')) {
      context.handle(
        _dateCreateMeta,
        dateCreate.isAcceptableOrUnknown(data['date_create']!, _dateCreateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateCreateMeta);
    }
    if (data.containsKey('date_update')) {
      context.handle(
        _dateUpdateMeta,
        dateUpdate.isAcceptableOrUnknown(data['date_update']!, _dateUpdateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {roomId, userId, parentMessageId},
  ];
  @override
  RoomReadMarkerData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoomReadMarkerData(
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_id'],
      )!,
      parentMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_message_id'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      lastReadMarker: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_read_marker'],
      )!,
      dateCreate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_create'],
      )!,
      dateUpdate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_update'],
      ),
    );
  }

  @override
  $RoomReadMarkerTable createAlias(String alias) {
    return $RoomReadMarkerTable(attachedDatabase, alias);
  }
}

class RoomReadMarkerData extends DataClass
    implements Insertable<RoomReadMarkerData> {
  final String roomId;
  final String? parentMessageId;
  final String userId;
  final DateTime lastReadMarker;
  final DateTime dateCreate;
  final DateTime? dateUpdate;
  const RoomReadMarkerData({
    required this.roomId,
    this.parentMessageId,
    required this.userId,
    required this.lastReadMarker,
    required this.dateCreate,
    this.dateUpdate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['room_id'] = Variable<String>(roomId);
    if (!nullToAbsent || parentMessageId != null) {
      map['parent_message_id'] = Variable<String>(parentMessageId);
    }
    map['user_id'] = Variable<String>(userId);
    map['last_read_marker'] = Variable<DateTime>(lastReadMarker);
    map['date_create'] = Variable<DateTime>(dateCreate);
    if (!nullToAbsent || dateUpdate != null) {
      map['date_update'] = Variable<DateTime>(dateUpdate);
    }
    return map;
  }

  RoomReadMarkerCompanion toCompanion(bool nullToAbsent) {
    return RoomReadMarkerCompanion(
      roomId: Value(roomId),
      parentMessageId: parentMessageId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentMessageId),
      userId: Value(userId),
      lastReadMarker: Value(lastReadMarker),
      dateCreate: Value(dateCreate),
      dateUpdate: dateUpdate == null && nullToAbsent
          ? const Value.absent()
          : Value(dateUpdate),
    );
  }

  factory RoomReadMarkerData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoomReadMarkerData(
      roomId: serializer.fromJson<String>(json['roomId']),
      parentMessageId: serializer.fromJson<String?>(json['parentMessageId']),
      userId: serializer.fromJson<String>(json['userId']),
      lastReadMarker: serializer.fromJson<DateTime>(json['lastReadMarker']),
      dateCreate: serializer.fromJson<DateTime>(json['dateCreate']),
      dateUpdate: serializer.fromJson<DateTime?>(json['dateUpdate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'roomId': serializer.toJson<String>(roomId),
      'parentMessageId': serializer.toJson<String?>(parentMessageId),
      'userId': serializer.toJson<String>(userId),
      'lastReadMarker': serializer.toJson<DateTime>(lastReadMarker),
      'dateCreate': serializer.toJson<DateTime>(dateCreate),
      'dateUpdate': serializer.toJson<DateTime?>(dateUpdate),
    };
  }

  RoomReadMarkerData copyWith({
    String? roomId,
    Value<String?> parentMessageId = const Value.absent(),
    String? userId,
    DateTime? lastReadMarker,
    DateTime? dateCreate,
    Value<DateTime?> dateUpdate = const Value.absent(),
  }) => RoomReadMarkerData(
    roomId: roomId ?? this.roomId,
    parentMessageId: parentMessageId.present
        ? parentMessageId.value
        : this.parentMessageId,
    userId: userId ?? this.userId,
    lastReadMarker: lastReadMarker ?? this.lastReadMarker,
    dateCreate: dateCreate ?? this.dateCreate,
    dateUpdate: dateUpdate.present ? dateUpdate.value : this.dateUpdate,
  );
  RoomReadMarkerData copyWithCompanion(RoomReadMarkerCompanion data) {
    return RoomReadMarkerData(
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      parentMessageId: data.parentMessageId.present
          ? data.parentMessageId.value
          : this.parentMessageId,
      userId: data.userId.present ? data.userId.value : this.userId,
      lastReadMarker: data.lastReadMarker.present
          ? data.lastReadMarker.value
          : this.lastReadMarker,
      dateCreate: data.dateCreate.present
          ? data.dateCreate.value
          : this.dateCreate,
      dateUpdate: data.dateUpdate.present
          ? data.dateUpdate.value
          : this.dateUpdate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoomReadMarkerData(')
          ..write('roomId: $roomId, ')
          ..write('parentMessageId: $parentMessageId, ')
          ..write('userId: $userId, ')
          ..write('lastReadMarker: $lastReadMarker, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    roomId,
    parentMessageId,
    userId,
    lastReadMarker,
    dateCreate,
    dateUpdate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoomReadMarkerData &&
          other.roomId == this.roomId &&
          other.parentMessageId == this.parentMessageId &&
          other.userId == this.userId &&
          other.lastReadMarker == this.lastReadMarker &&
          other.dateCreate == this.dateCreate &&
          other.dateUpdate == this.dateUpdate);
}

class RoomReadMarkerCompanion extends UpdateCompanion<RoomReadMarkerData> {
  final Value<String> roomId;
  final Value<String?> parentMessageId;
  final Value<String> userId;
  final Value<DateTime> lastReadMarker;
  final Value<DateTime> dateCreate;
  final Value<DateTime?> dateUpdate;
  final Value<int> rowid;
  const RoomReadMarkerCompanion({
    this.roomId = const Value.absent(),
    this.parentMessageId = const Value.absent(),
    this.userId = const Value.absent(),
    this.lastReadMarker = const Value.absent(),
    this.dateCreate = const Value.absent(),
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoomReadMarkerCompanion.insert({
    required String roomId,
    this.parentMessageId = const Value.absent(),
    required String userId,
    required DateTime lastReadMarker,
    required DateTime dateCreate,
    this.dateUpdate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : roomId = Value(roomId),
       userId = Value(userId),
       lastReadMarker = Value(lastReadMarker),
       dateCreate = Value(dateCreate);
  static Insertable<RoomReadMarkerData> custom({
    Expression<String>? roomId,
    Expression<String>? parentMessageId,
    Expression<String>? userId,
    Expression<DateTime>? lastReadMarker,
    Expression<DateTime>? dateCreate,
    Expression<DateTime>? dateUpdate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (roomId != null) 'room_id': roomId,
      if (parentMessageId != null) 'parent_message_id': parentMessageId,
      if (userId != null) 'user_id': userId,
      if (lastReadMarker != null) 'last_read_marker': lastReadMarker,
      if (dateCreate != null) 'date_create': dateCreate,
      if (dateUpdate != null) 'date_update': dateUpdate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoomReadMarkerCompanion copyWith({
    Value<String>? roomId,
    Value<String?>? parentMessageId,
    Value<String>? userId,
    Value<DateTime>? lastReadMarker,
    Value<DateTime>? dateCreate,
    Value<DateTime?>? dateUpdate,
    Value<int>? rowid,
  }) {
    return RoomReadMarkerCompanion(
      roomId: roomId ?? this.roomId,
      parentMessageId: parentMessageId ?? this.parentMessageId,
      userId: userId ?? this.userId,
      lastReadMarker: lastReadMarker ?? this.lastReadMarker,
      dateCreate: dateCreate ?? this.dateCreate,
      dateUpdate: dateUpdate ?? this.dateUpdate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (roomId.present) {
      map['room_id'] = Variable<String>(roomId.value);
    }
    if (parentMessageId.present) {
      map['parent_message_id'] = Variable<String>(parentMessageId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (lastReadMarker.present) {
      map['last_read_marker'] = Variable<DateTime>(lastReadMarker.value);
    }
    if (dateCreate.present) {
      map['date_create'] = Variable<DateTime>(dateCreate.value);
    }
    if (dateUpdate.present) {
      map['date_update'] = Variable<DateTime>(dateUpdate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoomReadMarkerCompanion(')
          ..write('roomId: $roomId, ')
          ..write('parentMessageId: $parentMessageId, ')
          ..write('userId: $userId, ')
          ..write('lastReadMarker: $lastReadMarker, ')
          ..write('dateCreate: $dateCreate, ')
          ..write('dateUpdate: $dateUpdate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPushTable extends UserPush
    with TableInfo<$UserPushTable, UserPushData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPushTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'REFERENCES user (id)',
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, userId, deviceName, token];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_push';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPushData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceNameMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {userId, deviceName},
  ];
  @override
  UserPushData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPushData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
    );
  }

  @override
  $UserPushTable createAlias(String alias) {
    return $UserPushTable(attachedDatabase, alias);
  }
}

class UserPushData extends DataClass implements Insertable<UserPushData> {
  final String id;
  final String userId;
  final String deviceName;
  final String token;
  const UserPushData({
    required this.id,
    required this.userId,
    required this.deviceName,
    required this.token,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    map['device_name'] = Variable<String>(deviceName);
    map['token'] = Variable<String>(token);
    return map;
  }

  UserPushCompanion toCompanion(bool nullToAbsent) {
    return UserPushCompanion(
      id: Value(id),
      userId: Value(userId),
      deviceName: Value(deviceName),
      token: Value(token),
    );
  }

  factory UserPushData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPushData(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      deviceName: serializer.fromJson<String>(json['deviceName']),
      token: serializer.fromJson<String>(json['token']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'deviceName': serializer.toJson<String>(deviceName),
      'token': serializer.toJson<String>(token),
    };
  }

  UserPushData copyWith({
    String? id,
    String? userId,
    String? deviceName,
    String? token,
  }) => UserPushData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    deviceName: deviceName ?? this.deviceName,
    token: token ?? this.token,
  );
  UserPushData copyWithCompanion(UserPushCompanion data) {
    return UserPushData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      token: data.token.present ? data.token.value : this.token,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPushData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('deviceName: $deviceName, ')
          ..write('token: $token')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, deviceName, token);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPushData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.deviceName == this.deviceName &&
          other.token == this.token);
}

class UserPushCompanion extends UpdateCompanion<UserPushData> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String> deviceName;
  final Value<String> token;
  final Value<int> rowid;
  const UserPushCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.token = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserPushCompanion.insert({
    required String id,
    required String userId,
    required String deviceName,
    required String token,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userId = Value(userId),
       deviceName = Value(deviceName),
       token = Value(token);
  static Insertable<UserPushData> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? deviceName,
    Expression<String>? token,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (deviceName != null) 'device_name': deviceName,
      if (token != null) 'token': token,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserPushCompanion copyWith({
    Value<String>? id,
    Value<String>? userId,
    Value<String>? deviceName,
    Value<String>? token,
    Value<int>? rowid,
  }) {
    return UserPushCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      deviceName: deviceName ?? this.deviceName,
      token: token ?? this.token,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPushCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('deviceName: $deviceName, ')
          ..write('token: $token, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ChatDatabase extends GeneratedDatabase {
  _$ChatDatabase(QueryExecutor e) : super(e);
  $ChatDatabaseManager get managers => $ChatDatabaseManager(this);
  late final $RoomTable room = $RoomTable(this);
  late final $UserTable user = $UserTable(this);
  late final $RoomEventMessageTable roomEventMessage = $RoomEventMessageTable(
    this,
  );
  late final $RoomEventMessageAttachmentTable roomEventMessageAttachment =
      $RoomEventMessageAttachmentTable(this);
  late final $RoomEventMessageReactionTable roomEventMessageReaction =
      $RoomEventMessageReactionTable(this);
  late final $RoomEventSystemTable roomEventSystem = $RoomEventSystemTable(
    this,
  );
  late final $RoomMemberTable roomMember = $RoomMemberTable(this);
  late final $RoomReadMarkerTable roomReadMarker = $RoomReadMarkerTable(this);
  late final $UserPushTable userPush = $UserPushTable(this);
  late final Index uxRoomReadMarkerRoomLevel = Index(
    'ux_room_read_marker_room_level',
    'CREATE UNIQUE INDEX IF NOT EXISTS ux_room_read_marker_room_level ON room_read_marker (room_id, user_id) WHERE parent_message_id IS NULL',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    room,
    user,
    roomEventMessage,
    roomEventMessageAttachment,
    roomEventMessageReaction,
    roomEventSystem,
    roomMember,
    roomReadMarker,
    userPush,
    uxRoomReadMarkerRoomLevel,
  ];
}

typedef $$RoomTableCreateCompanionBuilder =
    RoomCompanion Function({
      required String id,
      required String title,
      Value<String?> avatar,
      required DateTime dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });
typedef $$RoomTableUpdateCompanionBuilder =
    RoomCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> avatar,
      Value<DateTime> dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });

class $$RoomTableFilterComposer extends Composer<_$ChatDatabase, $RoomTable> {
  $$RoomTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomTableOrderingComposer extends Composer<_$ChatDatabase, $RoomTable> {
  $$RoomTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomTable> {
  $$RoomTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => column,
  );
}

class $$RoomTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomTable,
          RoomData,
          $$RoomTableFilterComposer,
          $$RoomTableOrderingComposer,
          $$RoomTableAnnotationComposer,
          $$RoomTableCreateCompanionBuilder,
          $$RoomTableUpdateCompanionBuilder,
          (RoomData, BaseReferences<_$ChatDatabase, $RoomTable, RoomData>),
          RoomData,
          PrefetchHooks Function()
        > {
  $$RoomTableTableManager(_$ChatDatabase db, $RoomTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomCompanion(
                id: id,
                title: title,
                avatar: avatar,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> avatar = const Value.absent(),
                required DateTime dateCreate,
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomCompanion.insert(
                id: id,
                title: title,
                avatar: avatar,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomTable,
      RoomData,
      $$RoomTableFilterComposer,
      $$RoomTableOrderingComposer,
      $$RoomTableAnnotationComposer,
      $$RoomTableCreateCompanionBuilder,
      $$RoomTableUpdateCompanionBuilder,
      (RoomData, BaseReferences<_$ChatDatabase, $RoomTable, RoomData>),
      RoomData,
      PrefetchHooks Function()
    >;
typedef $$UserTableCreateCompanionBuilder =
    UserCompanion Function({
      required String id,
      Value<String?> login,
      Value<String?> password,
      required String fullName,
      Value<String?> avatar,
      Value<String?> accessToken,
      required DateTime dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });
typedef $$UserTableUpdateCompanionBuilder =
    UserCompanion Function({
      Value<String> id,
      Value<String?> login,
      Value<String?> password,
      Value<String> fullName,
      Value<String?> avatar,
      Value<String?> accessToken,
      Value<DateTime> dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });

class $$UserTableFilterComposer extends Composer<_$ChatDatabase, $UserTable> {
  $$UserTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get login => $composableBuilder(
    column: $table.login,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserTableOrderingComposer extends Composer<_$ChatDatabase, $UserTable> {
  $$UserTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get login => $composableBuilder(
    column: $table.login,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get password => $composableBuilder(
    column: $table.password,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatar => $composableBuilder(
    column: $table.avatar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserTableAnnotationComposer
    extends Composer<_$ChatDatabase, $UserTable> {
  $$UserTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get login =>
      $composableBuilder(column: $table.login, builder: (column) => column);

  GeneratedColumn<String> get password =>
      $composableBuilder(column: $table.password, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get avatar =>
      $composableBuilder(column: $table.avatar, builder: (column) => column);

  GeneratedColumn<String> get accessToken => $composableBuilder(
    column: $table.accessToken,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => column,
  );
}

class $$UserTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $UserTable,
          UserData,
          $$UserTableFilterComposer,
          $$UserTableOrderingComposer,
          $$UserTableAnnotationComposer,
          $$UserTableCreateCompanionBuilder,
          $$UserTableUpdateCompanionBuilder,
          (UserData, BaseReferences<_$ChatDatabase, $UserTable, UserData>),
          UserData,
          PrefetchHooks Function()
        > {
  $$UserTableTableManager(_$ChatDatabase db, $UserTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> login = const Value.absent(),
                Value<String?> password = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> avatar = const Value.absent(),
                Value<String?> accessToken = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserCompanion(
                id: id,
                login: login,
                password: password,
                fullName: fullName,
                avatar: avatar,
                accessToken: accessToken,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> login = const Value.absent(),
                Value<String?> password = const Value.absent(),
                required String fullName,
                Value<String?> avatar = const Value.absent(),
                Value<String?> accessToken = const Value.absent(),
                required DateTime dateCreate,
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserCompanion.insert(
                id: id,
                login: login,
                password: password,
                fullName: fullName,
                avatar: avatar,
                accessToken: accessToken,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $UserTable,
      UserData,
      $$UserTableFilterComposer,
      $$UserTableOrderingComposer,
      $$UserTableAnnotationComposer,
      $$UserTableCreateCompanionBuilder,
      $$UserTableUpdateCompanionBuilder,
      (UserData, BaseReferences<_$ChatDatabase, $UserTable, UserData>),
      UserData,
      PrefetchHooks Function()
    >;
typedef $$RoomEventMessageTableCreateCompanionBuilder =
    RoomEventMessageCompanion Function({
      required String id,
      required String roomId,
      required String userId,
      required String content,
      required int version,
      required DateTime dateCreate,
      required DateTime dateEdit,
      Value<String?> parentMessageId,
      Value<int> rowid,
    });
typedef $$RoomEventMessageTableUpdateCompanionBuilder =
    RoomEventMessageCompanion Function({
      Value<String> id,
      Value<String> roomId,
      Value<String> userId,
      Value<String> content,
      Value<int> version,
      Value<DateTime> dateCreate,
      Value<DateTime> dateEdit,
      Value<String?> parentMessageId,
      Value<int> rowid,
    });

class $$RoomEventMessageTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageTable> {
  $$RoomEventMessageTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateEdit => $composableBuilder(
    column: $table.dateEdit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomEventMessageTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageTable> {
  $$RoomEventMessageTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateEdit => $composableBuilder(
    column: $table.dateEdit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomEventMessageTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageTable> {
  $$RoomEventMessageTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateEdit =>
      $composableBuilder(column: $table.dateEdit, builder: (column) => column);

  GeneratedColumn<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => column,
  );
}

class $$RoomEventMessageTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomEventMessageTable,
          RoomEventMessageData,
          $$RoomEventMessageTableFilterComposer,
          $$RoomEventMessageTableOrderingComposer,
          $$RoomEventMessageTableAnnotationComposer,
          $$RoomEventMessageTableCreateCompanionBuilder,
          $$RoomEventMessageTableUpdateCompanionBuilder,
          (
            RoomEventMessageData,
            BaseReferences<
              _$ChatDatabase,
              $RoomEventMessageTable,
              RoomEventMessageData
            >,
          ),
          RoomEventMessageData,
          PrefetchHooks Function()
        > {
  $$RoomEventMessageTableTableManager(
    _$ChatDatabase db,
    $RoomEventMessageTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomEventMessageTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomEventMessageTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomEventMessageTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<DateTime> dateEdit = const Value.absent(),
                Value<String?> parentMessageId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageCompanion(
                id: id,
                roomId: roomId,
                userId: userId,
                content: content,
                version: version,
                dateCreate: dateCreate,
                dateEdit: dateEdit,
                parentMessageId: parentMessageId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomId,
                required String userId,
                required String content,
                required int version,
                required DateTime dateCreate,
                required DateTime dateEdit,
                Value<String?> parentMessageId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageCompanion.insert(
                id: id,
                roomId: roomId,
                userId: userId,
                content: content,
                version: version,
                dateCreate: dateCreate,
                dateEdit: dateEdit,
                parentMessageId: parentMessageId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomEventMessageTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomEventMessageTable,
      RoomEventMessageData,
      $$RoomEventMessageTableFilterComposer,
      $$RoomEventMessageTableOrderingComposer,
      $$RoomEventMessageTableAnnotationComposer,
      $$RoomEventMessageTableCreateCompanionBuilder,
      $$RoomEventMessageTableUpdateCompanionBuilder,
      (
        RoomEventMessageData,
        BaseReferences<
          _$ChatDatabase,
          $RoomEventMessageTable,
          RoomEventMessageData
        >,
      ),
      RoomEventMessageData,
      PrefetchHooks Function()
    >;
typedef $$RoomEventMessageAttachmentTableCreateCompanionBuilder =
    RoomEventMessageAttachmentCompanion Function({
      required String id,
      required String roomEventMessageId,
      required String chatAttachmentId,
      required String mimeType,
      required DateTime dateCreate,
      Value<int> rowid,
    });
typedef $$RoomEventMessageAttachmentTableUpdateCompanionBuilder =
    RoomEventMessageAttachmentCompanion Function({
      Value<String> id,
      Value<String> roomEventMessageId,
      Value<String> chatAttachmentId,
      Value<String> mimeType,
      Value<DateTime> dateCreate,
      Value<int> rowid,
    });

class $$RoomEventMessageAttachmentTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageAttachmentTable> {
  $$RoomEventMessageAttachmentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chatAttachmentId => $composableBuilder(
    column: $table.chatAttachmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomEventMessageAttachmentTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageAttachmentTable> {
  $$RoomEventMessageAttachmentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chatAttachmentId => $composableBuilder(
    column: $table.chatAttachmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomEventMessageAttachmentTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageAttachmentTable> {
  $$RoomEventMessageAttachmentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chatAttachmentId => $composableBuilder(
    column: $table.chatAttachmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );
}

class $$RoomEventMessageAttachmentTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomEventMessageAttachmentTable,
          RoomEventMessageAttachmentData,
          $$RoomEventMessageAttachmentTableFilterComposer,
          $$RoomEventMessageAttachmentTableOrderingComposer,
          $$RoomEventMessageAttachmentTableAnnotationComposer,
          $$RoomEventMessageAttachmentTableCreateCompanionBuilder,
          $$RoomEventMessageAttachmentTableUpdateCompanionBuilder,
          (
            RoomEventMessageAttachmentData,
            BaseReferences<
              _$ChatDatabase,
              $RoomEventMessageAttachmentTable,
              RoomEventMessageAttachmentData
            >,
          ),
          RoomEventMessageAttachmentData,
          PrefetchHooks Function()
        > {
  $$RoomEventMessageAttachmentTableTableManager(
    _$ChatDatabase db,
    $RoomEventMessageAttachmentTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomEventMessageAttachmentTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RoomEventMessageAttachmentTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RoomEventMessageAttachmentTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomEventMessageId = const Value.absent(),
                Value<String> chatAttachmentId = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageAttachmentCompanion(
                id: id,
                roomEventMessageId: roomEventMessageId,
                chatAttachmentId: chatAttachmentId,
                mimeType: mimeType,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomEventMessageId,
                required String chatAttachmentId,
                required String mimeType,
                required DateTime dateCreate,
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageAttachmentCompanion.insert(
                id: id,
                roomEventMessageId: roomEventMessageId,
                chatAttachmentId: chatAttachmentId,
                mimeType: mimeType,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomEventMessageAttachmentTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomEventMessageAttachmentTable,
      RoomEventMessageAttachmentData,
      $$RoomEventMessageAttachmentTableFilterComposer,
      $$RoomEventMessageAttachmentTableOrderingComposer,
      $$RoomEventMessageAttachmentTableAnnotationComposer,
      $$RoomEventMessageAttachmentTableCreateCompanionBuilder,
      $$RoomEventMessageAttachmentTableUpdateCompanionBuilder,
      (
        RoomEventMessageAttachmentData,
        BaseReferences<
          _$ChatDatabase,
          $RoomEventMessageAttachmentTable,
          RoomEventMessageAttachmentData
        >,
      ),
      RoomEventMessageAttachmentData,
      PrefetchHooks Function()
    >;
typedef $$RoomEventMessageReactionTableCreateCompanionBuilder =
    RoomEventMessageReactionCompanion Function({
      required String id,
      required String roomEventMessageId,
      required String userId,
      required String content,
      required DateTime dateCreate,
      Value<int> rowid,
    });
typedef $$RoomEventMessageReactionTableUpdateCompanionBuilder =
    RoomEventMessageReactionCompanion Function({
      Value<String> id,
      Value<String> roomEventMessageId,
      Value<String> userId,
      Value<String> content,
      Value<DateTime> dateCreate,
      Value<int> rowid,
    });

class $$RoomEventMessageReactionTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageReactionTable> {
  $$RoomEventMessageReactionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomEventMessageReactionTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageReactionTable> {
  $$RoomEventMessageReactionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomEventMessageReactionTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomEventMessageReactionTable> {
  $$RoomEventMessageReactionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomEventMessageId => $composableBuilder(
    column: $table.roomEventMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );
}

class $$RoomEventMessageReactionTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomEventMessageReactionTable,
          RoomEventMessageReactionData,
          $$RoomEventMessageReactionTableFilterComposer,
          $$RoomEventMessageReactionTableOrderingComposer,
          $$RoomEventMessageReactionTableAnnotationComposer,
          $$RoomEventMessageReactionTableCreateCompanionBuilder,
          $$RoomEventMessageReactionTableUpdateCompanionBuilder,
          (
            RoomEventMessageReactionData,
            BaseReferences<
              _$ChatDatabase,
              $RoomEventMessageReactionTable,
              RoomEventMessageReactionData
            >,
          ),
          RoomEventMessageReactionData,
          PrefetchHooks Function()
        > {
  $$RoomEventMessageReactionTableTableManager(
    _$ChatDatabase db,
    $RoomEventMessageReactionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomEventMessageReactionTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RoomEventMessageReactionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RoomEventMessageReactionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomEventMessageId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageReactionCompanion(
                id: id,
                roomEventMessageId: roomEventMessageId,
                userId: userId,
                content: content,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomEventMessageId,
                required String userId,
                required String content,
                required DateTime dateCreate,
                Value<int> rowid = const Value.absent(),
              }) => RoomEventMessageReactionCompanion.insert(
                id: id,
                roomEventMessageId: roomEventMessageId,
                userId: userId,
                content: content,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomEventMessageReactionTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomEventMessageReactionTable,
      RoomEventMessageReactionData,
      $$RoomEventMessageReactionTableFilterComposer,
      $$RoomEventMessageReactionTableOrderingComposer,
      $$RoomEventMessageReactionTableAnnotationComposer,
      $$RoomEventMessageReactionTableCreateCompanionBuilder,
      $$RoomEventMessageReactionTableUpdateCompanionBuilder,
      (
        RoomEventMessageReactionData,
        BaseReferences<
          _$ChatDatabase,
          $RoomEventMessageReactionTable,
          RoomEventMessageReactionData
        >,
      ),
      RoomEventMessageReactionData,
      PrefetchHooks Function()
    >;
typedef $$RoomEventSystemTableCreateCompanionBuilder =
    RoomEventSystemCompanion Function({
      required String id,
      required String roomId,
      required int version,
      required String content,
      required DateTime dateCreate,
      Value<int> rowid,
    });
typedef $$RoomEventSystemTableUpdateCompanionBuilder =
    RoomEventSystemCompanion Function({
      Value<String> id,
      Value<String> roomId,
      Value<int> version,
      Value<String> content,
      Value<DateTime> dateCreate,
      Value<int> rowid,
    });

class $$RoomEventSystemTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomEventSystemTable> {
  $$RoomEventSystemTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomEventSystemTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomEventSystemTable> {
  $$RoomEventSystemTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomEventSystemTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomEventSystemTable> {
  $$RoomEventSystemTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );
}

class $$RoomEventSystemTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomEventSystemTable,
          RoomEventSystemData,
          $$RoomEventSystemTableFilterComposer,
          $$RoomEventSystemTableOrderingComposer,
          $$RoomEventSystemTableAnnotationComposer,
          $$RoomEventSystemTableCreateCompanionBuilder,
          $$RoomEventSystemTableUpdateCompanionBuilder,
          (
            RoomEventSystemData,
            BaseReferences<
              _$ChatDatabase,
              $RoomEventSystemTable,
              RoomEventSystemData
            >,
          ),
          RoomEventSystemData,
          PrefetchHooks Function()
        > {
  $$RoomEventSystemTableTableManager(
    _$ChatDatabase db,
    $RoomEventSystemTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomEventSystemTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomEventSystemTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomEventSystemTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> roomId = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomEventSystemCompanion(
                id: id,
                roomId: roomId,
                version: version,
                content: content,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String roomId,
                required int version,
                required String content,
                required DateTime dateCreate,
                Value<int> rowid = const Value.absent(),
              }) => RoomEventSystemCompanion.insert(
                id: id,
                roomId: roomId,
                version: version,
                content: content,
                dateCreate: dateCreate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomEventSystemTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomEventSystemTable,
      RoomEventSystemData,
      $$RoomEventSystemTableFilterComposer,
      $$RoomEventSystemTableOrderingComposer,
      $$RoomEventSystemTableAnnotationComposer,
      $$RoomEventSystemTableCreateCompanionBuilder,
      $$RoomEventSystemTableUpdateCompanionBuilder,
      (
        RoomEventSystemData,
        BaseReferences<
          _$ChatDatabase,
          $RoomEventSystemTable,
          RoomEventSystemData
        >,
      ),
      RoomEventSystemData,
      PrefetchHooks Function()
    >;
typedef $$RoomMemberTableCreateCompanionBuilder =
    RoomMemberCompanion Function({
      required String roomId,
      required String userId,
      required MemberStatus memberStatus,
      required int permission,
      required DateTime dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });
typedef $$RoomMemberTableUpdateCompanionBuilder =
    RoomMemberCompanion Function({
      Value<String> roomId,
      Value<String> userId,
      Value<MemberStatus> memberStatus,
      Value<int> permission,
      Value<DateTime> dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });

class $$RoomMemberTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomMemberTable> {
  $$RoomMemberTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MemberStatus, MemberStatus, int>
  get memberStatus => $composableBuilder(
    column: $table.memberStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomMemberTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomMemberTable> {
  $$RoomMemberTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberStatus => $composableBuilder(
    column: $table.memberStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomMemberTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomMemberTable> {
  $$RoomMemberTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MemberStatus, int> get memberStatus =>
      $composableBuilder(
        column: $table.memberStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get permission => $composableBuilder(
    column: $table.permission,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => column,
  );
}

class $$RoomMemberTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomMemberTable,
          RoomMemberData,
          $$RoomMemberTableFilterComposer,
          $$RoomMemberTableOrderingComposer,
          $$RoomMemberTableAnnotationComposer,
          $$RoomMemberTableCreateCompanionBuilder,
          $$RoomMemberTableUpdateCompanionBuilder,
          (
            RoomMemberData,
            BaseReferences<_$ChatDatabase, $RoomMemberTable, RoomMemberData>,
          ),
          RoomMemberData,
          PrefetchHooks Function()
        > {
  $$RoomMemberTableTableManager(_$ChatDatabase db, $RoomMemberTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomMemberTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomMemberTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomMemberTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> roomId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<MemberStatus> memberStatus = const Value.absent(),
                Value<int> permission = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomMemberCompanion(
                roomId: roomId,
                userId: userId,
                memberStatus: memberStatus,
                permission: permission,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String roomId,
                required String userId,
                required MemberStatus memberStatus,
                required int permission,
                required DateTime dateCreate,
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomMemberCompanion.insert(
                roomId: roomId,
                userId: userId,
                memberStatus: memberStatus,
                permission: permission,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomMemberTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomMemberTable,
      RoomMemberData,
      $$RoomMemberTableFilterComposer,
      $$RoomMemberTableOrderingComposer,
      $$RoomMemberTableAnnotationComposer,
      $$RoomMemberTableCreateCompanionBuilder,
      $$RoomMemberTableUpdateCompanionBuilder,
      (
        RoomMemberData,
        BaseReferences<_$ChatDatabase, $RoomMemberTable, RoomMemberData>,
      ),
      RoomMemberData,
      PrefetchHooks Function()
    >;
typedef $$RoomReadMarkerTableCreateCompanionBuilder =
    RoomReadMarkerCompanion Function({
      required String roomId,
      Value<String?> parentMessageId,
      required String userId,
      required DateTime lastReadMarker,
      required DateTime dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });
typedef $$RoomReadMarkerTableUpdateCompanionBuilder =
    RoomReadMarkerCompanion Function({
      Value<String> roomId,
      Value<String?> parentMessageId,
      Value<String> userId,
      Value<DateTime> lastReadMarker,
      Value<DateTime> dateCreate,
      Value<DateTime?> dateUpdate,
      Value<int> rowid,
    });

class $$RoomReadMarkerTableFilterComposer
    extends Composer<_$ChatDatabase, $RoomReadMarkerTable> {
  $$RoomReadMarkerTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastReadMarker => $composableBuilder(
    column: $table.lastReadMarker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RoomReadMarkerTableOrderingComposer
    extends Composer<_$ChatDatabase, $RoomReadMarkerTable> {
  $$RoomReadMarkerTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get roomId => $composableBuilder(
    column: $table.roomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastReadMarker => $composableBuilder(
    column: $table.lastReadMarker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoomReadMarkerTableAnnotationComposer
    extends Composer<_$ChatDatabase, $RoomReadMarkerTable> {
  $$RoomReadMarkerTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get roomId =>
      $composableBuilder(column: $table.roomId, builder: (column) => column);

  GeneratedColumn<String> get parentMessageId => $composableBuilder(
    column: $table.parentMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReadMarker => $composableBuilder(
    column: $table.lastReadMarker,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateCreate => $composableBuilder(
    column: $table.dateCreate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateUpdate => $composableBuilder(
    column: $table.dateUpdate,
    builder: (column) => column,
  );
}

class $$RoomReadMarkerTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $RoomReadMarkerTable,
          RoomReadMarkerData,
          $$RoomReadMarkerTableFilterComposer,
          $$RoomReadMarkerTableOrderingComposer,
          $$RoomReadMarkerTableAnnotationComposer,
          $$RoomReadMarkerTableCreateCompanionBuilder,
          $$RoomReadMarkerTableUpdateCompanionBuilder,
          (
            RoomReadMarkerData,
            BaseReferences<
              _$ChatDatabase,
              $RoomReadMarkerTable,
              RoomReadMarkerData
            >,
          ),
          RoomReadMarkerData,
          PrefetchHooks Function()
        > {
  $$RoomReadMarkerTableTableManager(
    _$ChatDatabase db,
    $RoomReadMarkerTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomReadMarkerTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomReadMarkerTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomReadMarkerTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> roomId = const Value.absent(),
                Value<String?> parentMessageId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<DateTime> lastReadMarker = const Value.absent(),
                Value<DateTime> dateCreate = const Value.absent(),
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomReadMarkerCompanion(
                roomId: roomId,
                parentMessageId: parentMessageId,
                userId: userId,
                lastReadMarker: lastReadMarker,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String roomId,
                Value<String?> parentMessageId = const Value.absent(),
                required String userId,
                required DateTime lastReadMarker,
                required DateTime dateCreate,
                Value<DateTime?> dateUpdate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoomReadMarkerCompanion.insert(
                roomId: roomId,
                parentMessageId: parentMessageId,
                userId: userId,
                lastReadMarker: lastReadMarker,
                dateCreate: dateCreate,
                dateUpdate: dateUpdate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RoomReadMarkerTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $RoomReadMarkerTable,
      RoomReadMarkerData,
      $$RoomReadMarkerTableFilterComposer,
      $$RoomReadMarkerTableOrderingComposer,
      $$RoomReadMarkerTableAnnotationComposer,
      $$RoomReadMarkerTableCreateCompanionBuilder,
      $$RoomReadMarkerTableUpdateCompanionBuilder,
      (
        RoomReadMarkerData,
        BaseReferences<
          _$ChatDatabase,
          $RoomReadMarkerTable,
          RoomReadMarkerData
        >,
      ),
      RoomReadMarkerData,
      PrefetchHooks Function()
    >;
typedef $$UserPushTableCreateCompanionBuilder =
    UserPushCompanion Function({
      required String id,
      required String userId,
      required String deviceName,
      required String token,
      Value<int> rowid,
    });
typedef $$UserPushTableUpdateCompanionBuilder =
    UserPushCompanion Function({
      Value<String> id,
      Value<String> userId,
      Value<String> deviceName,
      Value<String> token,
      Value<int> rowid,
    });

class $$UserPushTableFilterComposer
    extends Composer<_$ChatDatabase, $UserPushTable> {
  $$UserPushTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPushTableOrderingComposer
    extends Composer<_$ChatDatabase, $UserPushTable> {
  $$UserPushTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPushTableAnnotationComposer
    extends Composer<_$ChatDatabase, $UserPushTable> {
  $$UserPushTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);
}

class $$UserPushTableTableManager
    extends
        RootTableManager<
          _$ChatDatabase,
          $UserPushTable,
          UserPushData,
          $$UserPushTableFilterComposer,
          $$UserPushTableOrderingComposer,
          $$UserPushTableAnnotationComposer,
          $$UserPushTableCreateCompanionBuilder,
          $$UserPushTableUpdateCompanionBuilder,
          (
            UserPushData,
            BaseReferences<_$ChatDatabase, $UserPushTable, UserPushData>,
          ),
          UserPushData,
          PrefetchHooks Function()
        > {
  $$UserPushTableTableManager(_$ChatDatabase db, $UserPushTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPushTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPushTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPushTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> deviceName = const Value.absent(),
                Value<String> token = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserPushCompanion(
                id: id,
                userId: userId,
                deviceName: deviceName,
                token: token,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userId,
                required String deviceName,
                required String token,
                Value<int> rowid = const Value.absent(),
              }) => UserPushCompanion.insert(
                id: id,
                userId: userId,
                deviceName: deviceName,
                token: token,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPushTableProcessedTableManager =
    ProcessedTableManager<
      _$ChatDatabase,
      $UserPushTable,
      UserPushData,
      $$UserPushTableFilterComposer,
      $$UserPushTableOrderingComposer,
      $$UserPushTableAnnotationComposer,
      $$UserPushTableCreateCompanionBuilder,
      $$UserPushTableUpdateCompanionBuilder,
      (
        UserPushData,
        BaseReferences<_$ChatDatabase, $UserPushTable, UserPushData>,
      ),
      UserPushData,
      PrefetchHooks Function()
    >;

class $ChatDatabaseManager {
  final _$ChatDatabase _db;
  $ChatDatabaseManager(this._db);
  $$RoomTableTableManager get room => $$RoomTableTableManager(_db, _db.room);
  $$UserTableTableManager get user => $$UserTableTableManager(_db, _db.user);
  $$RoomEventMessageTableTableManager get roomEventMessage =>
      $$RoomEventMessageTableTableManager(_db, _db.roomEventMessage);
  $$RoomEventMessageAttachmentTableTableManager
  get roomEventMessageAttachment =>
      $$RoomEventMessageAttachmentTableTableManager(
        _db,
        _db.roomEventMessageAttachment,
      );
  $$RoomEventMessageReactionTableTableManager get roomEventMessageReaction =>
      $$RoomEventMessageReactionTableTableManager(
        _db,
        _db.roomEventMessageReaction,
      );
  $$RoomEventSystemTableTableManager get roomEventSystem =>
      $$RoomEventSystemTableTableManager(_db, _db.roomEventSystem);
  $$RoomMemberTableTableManager get roomMember =>
      $$RoomMemberTableTableManager(_db, _db.roomMember);
  $$RoomReadMarkerTableTableManager get roomReadMarker =>
      $$RoomReadMarkerTableTableManager(_db, _db.roomReadMarker);
  $$UserPushTableTableManager get userPush =>
      $$UserPushTableTableManager(_db, _db.userPush);
}
