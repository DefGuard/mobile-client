// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $DefguardInstancesTable extends DefguardInstances
    with TableInfo<$DefguardInstancesTable, DefguardInstance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DefguardInstancesTable(this.attachedDatabase, [this._alias]);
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
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<int> deviceId = GeneratedColumn<int>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proxyUrlMeta = const VerificationMeta(
    'proxyUrl',
  );
  @override
  late final GeneratedColumn<String> proxyUrl = GeneratedColumn<String>(
    'proxy_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ClientTrafficPolicy, int>
  clientTrafficPolicy =
      GeneratedColumn<int>(
        'client_traffic_policy',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      ).withConverter<ClientTrafficPolicy>(
        $DefguardInstancesTable.$converterclientTrafficPolicy,
      );
  static const VerificationMeta _enterpriseEnabledMeta = const VerificationMeta(
    'enterpriseEnabled',
  );
  @override
  late final GeneratedColumn<bool> enterpriseEnabled = GeneratedColumn<bool>(
    'enterprise_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enterprise_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _pubKeyMeta = const VerificationMeta('pubKey');
  @override
  late final GeneratedColumn<String> pubKey = GeneratedColumn<String>(
    'pub_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mfaKeysStoredMeta = const VerificationMeta(
    'mfaKeysStored',
  );
  @override
  late final GeneratedColumn<bool> mfaKeysStored = GeneratedColumn<bool>(
    'mfa_keys_stored',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mfa_keys_stored" IN (0, 1))',
    ),
  );
  static const VerificationMeta _openidDisplayNameMeta = const VerificationMeta(
    'openidDisplayName',
  );
  @override
  late final GeneratedColumn<String> openidDisplayName =
      GeneratedColumn<String>(
        'openid_display_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<OpenIdProvider?, String>
  openidProviderKind =
      GeneratedColumn<String>(
        'openid_provider_kind',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<OpenIdProvider?>(
        $DefguardInstancesTable.$converteropenidProviderKindn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<MfaContract, String> mfaContract =
      GeneratedColumn<String>(
        'mfa_contract',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('legacy'),
      ).withConverter<MfaContract>(
        $DefguardInstancesTable.$convertermfaContract,
      );
  static const VerificationMeta _androidIdentityAliasMeta =
      const VerificationMeta('androidIdentityAlias');
  @override
  late final GeneratedColumn<String> androidIdentityAlias =
      GeneratedColumn<String>(
        'android_identity_alias',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _androidIdentityIdMeta = const VerificationMeta(
    'androidIdentityId',
  );
  @override
  late final GeneratedColumn<String> androidIdentityId =
      GeneratedColumn<String>(
        'android_identity_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    uuid,
    url,
    deviceId,
    proxyUrl,
    username,
    clientTrafficPolicy,
    enterpriseEnabled,
    pubKey,
    mfaKeysStored,
    openidDisplayName,
    openidProviderKind,
    mfaContract,
    androidIdentityAlias,
    androidIdentityId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'defguard_instances';
  @override
  VerificationContext validateIntegrity(
    Insertable<DefguardInstance> instance, {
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
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('proxy_url')) {
      context.handle(
        _proxyUrlMeta,
        proxyUrl.isAcceptableOrUnknown(data['proxy_url']!, _proxyUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_proxyUrlMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('enterprise_enabled')) {
      context.handle(
        _enterpriseEnabledMeta,
        enterpriseEnabled.isAcceptableOrUnknown(
          data['enterprise_enabled']!,
          _enterpriseEnabledMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_enterpriseEnabledMeta);
    }
    if (data.containsKey('pub_key')) {
      context.handle(
        _pubKeyMeta,
        pubKey.isAcceptableOrUnknown(data['pub_key']!, _pubKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_pubKeyMeta);
    }
    if (data.containsKey('mfa_keys_stored')) {
      context.handle(
        _mfaKeysStoredMeta,
        mfaKeysStored.isAcceptableOrUnknown(
          data['mfa_keys_stored']!,
          _mfaKeysStoredMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mfaKeysStoredMeta);
    }
    if (data.containsKey('openid_display_name')) {
      context.handle(
        _openidDisplayNameMeta,
        openidDisplayName.isAcceptableOrUnknown(
          data['openid_display_name']!,
          _openidDisplayNameMeta,
        ),
      );
    }
    if (data.containsKey('android_identity_alias')) {
      context.handle(
        _androidIdentityAliasMeta,
        androidIdentityAlias.isAcceptableOrUnknown(
          data['android_identity_alias']!,
          _androidIdentityAliasMeta,
        ),
      );
    }
    if (data.containsKey('android_identity_id')) {
      context.handle(
        _androidIdentityIdMeta,
        androidIdentityId.isAcceptableOrUnknown(
          data['android_identity_id']!,
          _androidIdentityIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DefguardInstance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DefguardInstance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}device_id'],
      )!,
      proxyUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proxy_url'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      clientTrafficPolicy: $DefguardInstancesTable.$converterclientTrafficPolicy
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.int,
              data['${effectivePrefix}client_traffic_policy'],
            )!,
          ),
      enterpriseEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enterprise_enabled'],
      )!,
      pubKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pub_key'],
      )!,
      mfaKeysStored: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mfa_keys_stored'],
      )!,
      openidDisplayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}openid_display_name'],
      ),
      openidProviderKind: $DefguardInstancesTable.$converteropenidProviderKindn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}openid_provider_kind'],
            ),
          ),
      mfaContract: $DefguardInstancesTable.$convertermfaContract.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mfa_contract'],
        )!,
      ),
      androidIdentityAlias: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}android_identity_alias'],
      ),
      androidIdentityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}android_identity_id'],
      ),
    );
  }

  @override
  $DefguardInstancesTable createAlias(String alias) {
    return $DefguardInstancesTable(attachedDatabase, alias);
  }

  static TypeConverter<ClientTrafficPolicy, int> $converterclientTrafficPolicy =
      const ClientTrafficPolicyConverter();
  static JsonTypeConverter2<OpenIdProvider, String, String>
  $converteropenidProviderKind = const EnumNameConverter<OpenIdProvider>(
    OpenIdProvider.values,
  );
  static JsonTypeConverter2<OpenIdProvider?, String?, String?>
  $converteropenidProviderKindn = JsonTypeConverter2.asNullable(
    $converteropenidProviderKind,
  );
  static JsonTypeConverter2<MfaContract, String, String> $convertermfaContract =
      const EnumNameConverter<MfaContract>(MfaContract.values);
}

class DefguardInstance extends DataClass
    implements Insertable<DefguardInstance> {
  final int id;
  final String name;
  final String uuid;
  final String url;
  final int deviceId;
  final String proxyUrl;
  final String username;
  final ClientTrafficPolicy clientTrafficPolicy;
  final bool enterpriseEnabled;
  final String pubKey;
  final bool mfaKeysStored;
  final String? openidDisplayName;
  final OpenIdProvider? openidProviderKind;
  final MfaContract mfaContract;
  final String? androidIdentityAlias;
  final String? androidIdentityId;
  const DefguardInstance({
    required this.id,
    required this.name,
    required this.uuid,
    required this.url,
    required this.deviceId,
    required this.proxyUrl,
    required this.username,
    required this.clientTrafficPolicy,
    required this.enterpriseEnabled,
    required this.pubKey,
    required this.mfaKeysStored,
    this.openidDisplayName,
    this.openidProviderKind,
    required this.mfaContract,
    this.androidIdentityAlias,
    this.androidIdentityId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['uuid'] = Variable<String>(uuid);
    map['url'] = Variable<String>(url);
    map['device_id'] = Variable<int>(deviceId);
    map['proxy_url'] = Variable<String>(proxyUrl);
    map['username'] = Variable<String>(username);
    {
      map['client_traffic_policy'] = Variable<int>(
        $DefguardInstancesTable.$converterclientTrafficPolicy.toSql(
          clientTrafficPolicy,
        ),
      );
    }
    map['enterprise_enabled'] = Variable<bool>(enterpriseEnabled);
    map['pub_key'] = Variable<String>(pubKey);
    map['mfa_keys_stored'] = Variable<bool>(mfaKeysStored);
    if (!nullToAbsent || openidDisplayName != null) {
      map['openid_display_name'] = Variable<String>(openidDisplayName);
    }
    if (!nullToAbsent || openidProviderKind != null) {
      map['openid_provider_kind'] = Variable<String>(
        $DefguardInstancesTable.$converteropenidProviderKindn.toSql(
          openidProviderKind,
        ),
      );
    }
    {
      map['mfa_contract'] = Variable<String>(
        $DefguardInstancesTable.$convertermfaContract.toSql(mfaContract),
      );
    }
    if (!nullToAbsent || androidIdentityAlias != null) {
      map['android_identity_alias'] = Variable<String>(androidIdentityAlias);
    }
    if (!nullToAbsent || androidIdentityId != null) {
      map['android_identity_id'] = Variable<String>(androidIdentityId);
    }
    return map;
  }

  DefguardInstancesCompanion toCompanion(bool nullToAbsent) {
    return DefguardInstancesCompanion(
      id: Value(id),
      name: Value(name),
      uuid: Value(uuid),
      url: Value(url),
      deviceId: Value(deviceId),
      proxyUrl: Value(proxyUrl),
      username: Value(username),
      clientTrafficPolicy: Value(clientTrafficPolicy),
      enterpriseEnabled: Value(enterpriseEnabled),
      pubKey: Value(pubKey),
      mfaKeysStored: Value(mfaKeysStored),
      openidDisplayName: openidDisplayName == null && nullToAbsent
          ? const Value.absent()
          : Value(openidDisplayName),
      openidProviderKind: openidProviderKind == null && nullToAbsent
          ? const Value.absent()
          : Value(openidProviderKind),
      mfaContract: Value(mfaContract),
      androidIdentityAlias: androidIdentityAlias == null && nullToAbsent
          ? const Value.absent()
          : Value(androidIdentityAlias),
      androidIdentityId: androidIdentityId == null && nullToAbsent
          ? const Value.absent()
          : Value(androidIdentityId),
    );
  }

  factory DefguardInstance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DefguardInstance(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      uuid: serializer.fromJson<String>(json['uuid']),
      url: serializer.fromJson<String>(json['url']),
      deviceId: serializer.fromJson<int>(json['deviceId']),
      proxyUrl: serializer.fromJson<String>(json['proxy_url']),
      username: serializer.fromJson<String>(json['username']),
      clientTrafficPolicy: serializer.fromJson<ClientTrafficPolicy>(
        json['client_traffic_policy'],
      ),
      enterpriseEnabled: serializer.fromJson<bool>(json['enterprise_enabled']),
      pubKey: serializer.fromJson<String>(json['pubKey']),
      mfaKeysStored: serializer.fromJson<bool>(json['mfaKeysStored']),
      openidDisplayName: serializer.fromJson<String?>(
        json['openidDisplayName'],
      ),
      openidProviderKind: $DefguardInstancesTable.$converteropenidProviderKindn
          .fromJson(serializer.fromJson<String?>(json['openidProviderKind'])),
      mfaContract: $DefguardInstancesTable.$convertermfaContract.fromJson(
        serializer.fromJson<String>(json['mfaContract']),
      ),
      androidIdentityAlias: serializer.fromJson<String?>(
        json['androidIdentityAlias'],
      ),
      androidIdentityId: serializer.fromJson<String?>(
        json['androidIdentityId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'uuid': serializer.toJson<String>(uuid),
      'url': serializer.toJson<String>(url),
      'deviceId': serializer.toJson<int>(deviceId),
      'proxy_url': serializer.toJson<String>(proxyUrl),
      'username': serializer.toJson<String>(username),
      'client_traffic_policy': serializer.toJson<ClientTrafficPolicy>(
        clientTrafficPolicy,
      ),
      'enterprise_enabled': serializer.toJson<bool>(enterpriseEnabled),
      'pubKey': serializer.toJson<String>(pubKey),
      'mfaKeysStored': serializer.toJson<bool>(mfaKeysStored),
      'openidDisplayName': serializer.toJson<String?>(openidDisplayName),
      'openidProviderKind': serializer.toJson<String?>(
        $DefguardInstancesTable.$converteropenidProviderKindn.toJson(
          openidProviderKind,
        ),
      ),
      'mfaContract': serializer.toJson<String>(
        $DefguardInstancesTable.$convertermfaContract.toJson(mfaContract),
      ),
      'androidIdentityAlias': serializer.toJson<String?>(androidIdentityAlias),
      'androidIdentityId': serializer.toJson<String?>(androidIdentityId),
    };
  }

  DefguardInstance copyWith({
    int? id,
    String? name,
    String? uuid,
    String? url,
    int? deviceId,
    String? proxyUrl,
    String? username,
    ClientTrafficPolicy? clientTrafficPolicy,
    bool? enterpriseEnabled,
    String? pubKey,
    bool? mfaKeysStored,
    Value<String?> openidDisplayName = const Value.absent(),
    Value<OpenIdProvider?> openidProviderKind = const Value.absent(),
    MfaContract? mfaContract,
    Value<String?> androidIdentityAlias = const Value.absent(),
    Value<String?> androidIdentityId = const Value.absent(),
  }) => DefguardInstance(
    id: id ?? this.id,
    name: name ?? this.name,
    uuid: uuid ?? this.uuid,
    url: url ?? this.url,
    deviceId: deviceId ?? this.deviceId,
    proxyUrl: proxyUrl ?? this.proxyUrl,
    username: username ?? this.username,
    clientTrafficPolicy: clientTrafficPolicy ?? this.clientTrafficPolicy,
    enterpriseEnabled: enterpriseEnabled ?? this.enterpriseEnabled,
    pubKey: pubKey ?? this.pubKey,
    mfaKeysStored: mfaKeysStored ?? this.mfaKeysStored,
    openidDisplayName: openidDisplayName.present
        ? openidDisplayName.value
        : this.openidDisplayName,
    openidProviderKind: openidProviderKind.present
        ? openidProviderKind.value
        : this.openidProviderKind,
    mfaContract: mfaContract ?? this.mfaContract,
    androidIdentityAlias: androidIdentityAlias.present
        ? androidIdentityAlias.value
        : this.androidIdentityAlias,
    androidIdentityId: androidIdentityId.present
        ? androidIdentityId.value
        : this.androidIdentityId,
  );
  DefguardInstance copyWithCompanion(DefguardInstancesCompanion data) {
    return DefguardInstance(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      url: data.url.present ? data.url.value : this.url,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      proxyUrl: data.proxyUrl.present ? data.proxyUrl.value : this.proxyUrl,
      username: data.username.present ? data.username.value : this.username,
      clientTrafficPolicy: data.clientTrafficPolicy.present
          ? data.clientTrafficPolicy.value
          : this.clientTrafficPolicy,
      enterpriseEnabled: data.enterpriseEnabled.present
          ? data.enterpriseEnabled.value
          : this.enterpriseEnabled,
      pubKey: data.pubKey.present ? data.pubKey.value : this.pubKey,
      mfaKeysStored: data.mfaKeysStored.present
          ? data.mfaKeysStored.value
          : this.mfaKeysStored,
      openidDisplayName: data.openidDisplayName.present
          ? data.openidDisplayName.value
          : this.openidDisplayName,
      openidProviderKind: data.openidProviderKind.present
          ? data.openidProviderKind.value
          : this.openidProviderKind,
      mfaContract: data.mfaContract.present
          ? data.mfaContract.value
          : this.mfaContract,
      androidIdentityAlias: data.androidIdentityAlias.present
          ? data.androidIdentityAlias.value
          : this.androidIdentityAlias,
      androidIdentityId: data.androidIdentityId.present
          ? data.androidIdentityId.value
          : this.androidIdentityId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DefguardInstance(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('uuid: $uuid, ')
          ..write('url: $url, ')
          ..write('deviceId: $deviceId, ')
          ..write('proxyUrl: $proxyUrl, ')
          ..write('username: $username, ')
          ..write('clientTrafficPolicy: $clientTrafficPolicy, ')
          ..write('enterpriseEnabled: $enterpriseEnabled, ')
          ..write('pubKey: $pubKey, ')
          ..write('mfaKeysStored: $mfaKeysStored, ')
          ..write('openidDisplayName: $openidDisplayName, ')
          ..write('openidProviderKind: $openidProviderKind, ')
          ..write('mfaContract: $mfaContract, ')
          ..write('androidIdentityAlias: $androidIdentityAlias, ')
          ..write('androidIdentityId: $androidIdentityId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    uuid,
    url,
    deviceId,
    proxyUrl,
    username,
    clientTrafficPolicy,
    enterpriseEnabled,
    pubKey,
    mfaKeysStored,
    openidDisplayName,
    openidProviderKind,
    mfaContract,
    androidIdentityAlias,
    androidIdentityId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DefguardInstance &&
          other.id == this.id &&
          other.name == this.name &&
          other.uuid == this.uuid &&
          other.url == this.url &&
          other.deviceId == this.deviceId &&
          other.proxyUrl == this.proxyUrl &&
          other.username == this.username &&
          other.clientTrafficPolicy == this.clientTrafficPolicy &&
          other.enterpriseEnabled == this.enterpriseEnabled &&
          other.pubKey == this.pubKey &&
          other.mfaKeysStored == this.mfaKeysStored &&
          other.openidDisplayName == this.openidDisplayName &&
          other.openidProviderKind == this.openidProviderKind &&
          other.mfaContract == this.mfaContract &&
          other.androidIdentityAlias == this.androidIdentityAlias &&
          other.androidIdentityId == this.androidIdentityId);
}

class DefguardInstancesCompanion extends UpdateCompanion<DefguardInstance> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> uuid;
  final Value<String> url;
  final Value<int> deviceId;
  final Value<String> proxyUrl;
  final Value<String> username;
  final Value<ClientTrafficPolicy> clientTrafficPolicy;
  final Value<bool> enterpriseEnabled;
  final Value<String> pubKey;
  final Value<bool> mfaKeysStored;
  final Value<String?> openidDisplayName;
  final Value<OpenIdProvider?> openidProviderKind;
  final Value<MfaContract> mfaContract;
  final Value<String?> androidIdentityAlias;
  final Value<String?> androidIdentityId;
  const DefguardInstancesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.uuid = const Value.absent(),
    this.url = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.proxyUrl = const Value.absent(),
    this.username = const Value.absent(),
    this.clientTrafficPolicy = const Value.absent(),
    this.enterpriseEnabled = const Value.absent(),
    this.pubKey = const Value.absent(),
    this.mfaKeysStored = const Value.absent(),
    this.openidDisplayName = const Value.absent(),
    this.openidProviderKind = const Value.absent(),
    this.mfaContract = const Value.absent(),
    this.androidIdentityAlias = const Value.absent(),
    this.androidIdentityId = const Value.absent(),
  });
  DefguardInstancesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String uuid,
    required String url,
    required int deviceId,
    required String proxyUrl,
    required String username,
    this.clientTrafficPolicy = const Value.absent(),
    required bool enterpriseEnabled,
    required String pubKey,
    required bool mfaKeysStored,
    this.openidDisplayName = const Value.absent(),
    this.openidProviderKind = const Value.absent(),
    this.mfaContract = const Value.absent(),
    this.androidIdentityAlias = const Value.absent(),
    this.androidIdentityId = const Value.absent(),
  }) : name = Value(name),
       uuid = Value(uuid),
       url = Value(url),
       deviceId = Value(deviceId),
       proxyUrl = Value(proxyUrl),
       username = Value(username),
       enterpriseEnabled = Value(enterpriseEnabled),
       pubKey = Value(pubKey),
       mfaKeysStored = Value(mfaKeysStored);
  static Insertable<DefguardInstance> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? uuid,
    Expression<String>? url,
    Expression<int>? deviceId,
    Expression<String>? proxyUrl,
    Expression<String>? username,
    Expression<int>? clientTrafficPolicy,
    Expression<bool>? enterpriseEnabled,
    Expression<String>? pubKey,
    Expression<bool>? mfaKeysStored,
    Expression<String>? openidDisplayName,
    Expression<String>? openidProviderKind,
    Expression<String>? mfaContract,
    Expression<String>? androidIdentityAlias,
    Expression<String>? androidIdentityId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (uuid != null) 'uuid': uuid,
      if (url != null) 'url': url,
      if (deviceId != null) 'device_id': deviceId,
      if (proxyUrl != null) 'proxy_url': proxyUrl,
      if (username != null) 'username': username,
      if (clientTrafficPolicy != null)
        'client_traffic_policy': clientTrafficPolicy,
      if (enterpriseEnabled != null) 'enterprise_enabled': enterpriseEnabled,
      if (pubKey != null) 'pub_key': pubKey,
      if (mfaKeysStored != null) 'mfa_keys_stored': mfaKeysStored,
      if (openidDisplayName != null) 'openid_display_name': openidDisplayName,
      if (openidProviderKind != null)
        'openid_provider_kind': openidProviderKind,
      if (mfaContract != null) 'mfa_contract': mfaContract,
      if (androidIdentityAlias != null)
        'android_identity_alias': androidIdentityAlias,
      if (androidIdentityId != null) 'android_identity_id': androidIdentityId,
    });
  }

  DefguardInstancesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? uuid,
    Value<String>? url,
    Value<int>? deviceId,
    Value<String>? proxyUrl,
    Value<String>? username,
    Value<ClientTrafficPolicy>? clientTrafficPolicy,
    Value<bool>? enterpriseEnabled,
    Value<String>? pubKey,
    Value<bool>? mfaKeysStored,
    Value<String?>? openidDisplayName,
    Value<OpenIdProvider?>? openidProviderKind,
    Value<MfaContract>? mfaContract,
    Value<String?>? androidIdentityAlias,
    Value<String?>? androidIdentityId,
  }) {
    return DefguardInstancesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      uuid: uuid ?? this.uuid,
      url: url ?? this.url,
      deviceId: deviceId ?? this.deviceId,
      proxyUrl: proxyUrl ?? this.proxyUrl,
      username: username ?? this.username,
      clientTrafficPolicy: clientTrafficPolicy ?? this.clientTrafficPolicy,
      enterpriseEnabled: enterpriseEnabled ?? this.enterpriseEnabled,
      pubKey: pubKey ?? this.pubKey,
      mfaKeysStored: mfaKeysStored ?? this.mfaKeysStored,
      openidDisplayName: openidDisplayName ?? this.openidDisplayName,
      openidProviderKind: openidProviderKind ?? this.openidProviderKind,
      mfaContract: mfaContract ?? this.mfaContract,
      androidIdentityAlias: androidIdentityAlias ?? this.androidIdentityAlias,
      androidIdentityId: androidIdentityId ?? this.androidIdentityId,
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
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<int>(deviceId.value);
    }
    if (proxyUrl.present) {
      map['proxy_url'] = Variable<String>(proxyUrl.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (clientTrafficPolicy.present) {
      map['client_traffic_policy'] = Variable<int>(
        $DefguardInstancesTable.$converterclientTrafficPolicy.toSql(
          clientTrafficPolicy.value,
        ),
      );
    }
    if (enterpriseEnabled.present) {
      map['enterprise_enabled'] = Variable<bool>(enterpriseEnabled.value);
    }
    if (pubKey.present) {
      map['pub_key'] = Variable<String>(pubKey.value);
    }
    if (mfaKeysStored.present) {
      map['mfa_keys_stored'] = Variable<bool>(mfaKeysStored.value);
    }
    if (openidDisplayName.present) {
      map['openid_display_name'] = Variable<String>(openidDisplayName.value);
    }
    if (openidProviderKind.present) {
      map['openid_provider_kind'] = Variable<String>(
        $DefguardInstancesTable.$converteropenidProviderKindn.toSql(
          openidProviderKind.value,
        ),
      );
    }
    if (mfaContract.present) {
      map['mfa_contract'] = Variable<String>(
        $DefguardInstancesTable.$convertermfaContract.toSql(mfaContract.value),
      );
    }
    if (androidIdentityAlias.present) {
      map['android_identity_alias'] = Variable<String>(
        androidIdentityAlias.value,
      );
    }
    if (androidIdentityId.present) {
      map['android_identity_id'] = Variable<String>(androidIdentityId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DefguardInstancesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('uuid: $uuid, ')
          ..write('url: $url, ')
          ..write('deviceId: $deviceId, ')
          ..write('proxyUrl: $proxyUrl, ')
          ..write('username: $username, ')
          ..write('clientTrafficPolicy: $clientTrafficPolicy, ')
          ..write('enterpriseEnabled: $enterpriseEnabled, ')
          ..write('pubKey: $pubKey, ')
          ..write('mfaKeysStored: $mfaKeysStored, ')
          ..write('openidDisplayName: $openidDisplayName, ')
          ..write('openidProviderKind: $openidProviderKind, ')
          ..write('mfaContract: $mfaContract, ')
          ..write('androidIdentityAlias: $androidIdentityAlias, ')
          ..write('androidIdentityId: $androidIdentityId')
          ..write(')'))
        .toString();
  }
}

class $LocationsTable extends Locations
    with TableInfo<$LocationsTable, Location> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _instanceMeta = const VerificationMeta(
    'instance',
  );
  @override
  late final GeneratedColumn<int> instance = GeneratedColumn<int>(
    'instance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES defguard_instances (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _networkIdMeta = const VerificationMeta(
    'networkId',
  );
  @override
  late final GeneratedColumn<int> networkId = GeneratedColumn<int>(
    'network_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pubKeyMeta = const VerificationMeta('pubKey');
  @override
  late final GeneratedColumn<String> pubKey = GeneratedColumn<String>(
    'pub_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endpointMeta = const VerificationMeta(
    'endpoint',
  );
  @override
  late final GeneratedColumn<String> endpoint = GeneratedColumn<String>(
    'endpoint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allowedIpsMeta = const VerificationMeta(
    'allowedIps',
  );
  @override
  late final GeneratedColumn<String> allowedIps = GeneratedColumn<String>(
    'allowed_ips',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dnsMeta = const VerificationMeta('dns');
  @override
  late final GeneratedColumn<String> dns = GeneratedColumn<String>(
    'dns',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mfaEnabledMeta = const VerificationMeta(
    'mfaEnabled',
  );
  @override
  late final GeneratedColumn<bool> mfaEnabled = GeneratedColumn<bool>(
    'mfa_enabled',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mfa_enabled" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<RoutingMethod?, String>
  trafficMethod = GeneratedColumn<String>(
    'traffic_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<RoutingMethod?>($LocationsTable.$convertertrafficMethodn);
  @override
  late final GeneratedColumnWithTypeConverter<MfaMethod?, int> mfaMethod =
      GeneratedColumn<int>(
        'mfa_method',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<MfaMethod?>($LocationsTable.$convertermfaMethodn);
  static const VerificationMeta _keepAliveIntervalMeta = const VerificationMeta(
    'keepAliveInterval',
  );
  @override
  late final GeneratedColumn<int> keepAliveInterval = GeneratedColumn<int>(
    'keep_alive_interval',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocationMfaMode?, int>
  locationMfaMode = GeneratedColumn<int>(
    'location_mfa_mode',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  ).withConverter<LocationMfaMode?>($LocationsTable.$converterlocationMfaModen);
  static const VerificationMeta _postureCheckRequiredMeta =
      const VerificationMeta('postureCheckRequired');
  @override
  late final GeneratedColumn<bool> postureCheckRequired = GeneratedColumn<bool>(
    'posture_check_required',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("posture_check_required" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<MfaStep>, String> mfaSteps =
      GeneratedColumn<String>(
        'mfa_steps',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<MfaStep>>($LocationsTable.$convertermfaSteps);
  @override
  late final GeneratedColumnWithTypeConverter<List<MfaMethod?>, String>
  mfaStepPlan = GeneratedColumn<String>(
    'mfa_step_plan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<MfaMethod?>>($LocationsTable.$convertermfaStepPlan);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instance,
    networkId,
    name,
    address,
    pubKey,
    endpoint,
    allowedIps,
    dns,
    mfaEnabled,
    trafficMethod,
    mfaMethod,
    keepAliveInterval,
    locationMfaMode,
    postureCheckRequired,
    mfaSteps,
    mfaStepPlan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Location> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('instance')) {
      context.handle(
        _instanceMeta,
        this.instance.isAcceptableOrUnknown(data['instance']!, _instanceMeta),
      );
    } else if (isInserting) {
      context.missing(_instanceMeta);
    }
    if (data.containsKey('network_id')) {
      context.handle(
        _networkIdMeta,
        networkId.isAcceptableOrUnknown(data['network_id']!, _networkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_networkIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('pub_key')) {
      context.handle(
        _pubKeyMeta,
        pubKey.isAcceptableOrUnknown(data['pub_key']!, _pubKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_pubKeyMeta);
    }
    if (data.containsKey('endpoint')) {
      context.handle(
        _endpointMeta,
        endpoint.isAcceptableOrUnknown(data['endpoint']!, _endpointMeta),
      );
    } else if (isInserting) {
      context.missing(_endpointMeta);
    }
    if (data.containsKey('allowed_ips')) {
      context.handle(
        _allowedIpsMeta,
        allowedIps.isAcceptableOrUnknown(data['allowed_ips']!, _allowedIpsMeta),
      );
    } else if (isInserting) {
      context.missing(_allowedIpsMeta);
    }
    if (data.containsKey('dns')) {
      context.handle(
        _dnsMeta,
        dns.isAcceptableOrUnknown(data['dns']!, _dnsMeta),
      );
    }
    if (data.containsKey('mfa_enabled')) {
      context.handle(
        _mfaEnabledMeta,
        mfaEnabled.isAcceptableOrUnknown(data['mfa_enabled']!, _mfaEnabledMeta),
      );
    }
    if (data.containsKey('keep_alive_interval')) {
      context.handle(
        _keepAliveIntervalMeta,
        keepAliveInterval.isAcceptableOrUnknown(
          data['keep_alive_interval']!,
          _keepAliveIntervalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_keepAliveIntervalMeta);
    }
    if (data.containsKey('posture_check_required')) {
      context.handle(
        _postureCheckRequiredMeta,
        postureCheckRequired.isAcceptableOrUnknown(
          data['posture_check_required']!,
          _postureCheckRequiredMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Location map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Location(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      instance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}instance'],
      )!,
      networkId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}network_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      pubKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pub_key'],
      )!,
      endpoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endpoint'],
      )!,
      allowedIps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allowed_ips'],
      )!,
      dns: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dns'],
      ),
      mfaEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mfa_enabled'],
      ),
      trafficMethod: $LocationsTable.$convertertrafficMethodn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}traffic_method'],
        ),
      ),
      mfaMethod: $LocationsTable.$convertermfaMethodn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}mfa_method'],
        ),
      ),
      keepAliveInterval: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}keep_alive_interval'],
      )!,
      locationMfaMode: $LocationsTable.$converterlocationMfaModen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}location_mfa_mode'],
        ),
      ),
      postureCheckRequired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}posture_check_required'],
      ),
      mfaSteps: $LocationsTable.$convertermfaSteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mfa_steps'],
        )!,
      ),
      mfaStepPlan: $LocationsTable.$convertermfaStepPlan.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mfa_step_plan'],
        )!,
      ),
    );
  }

  @override
  $LocationsTable createAlias(String alias) {
    return $LocationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RoutingMethod, String, String>
  $convertertrafficMethod = const EnumNameConverter<RoutingMethod>(
    RoutingMethod.values,
  );
  static JsonTypeConverter2<RoutingMethod?, String?, String?>
  $convertertrafficMethodn = JsonTypeConverter2.asNullable(
    $convertertrafficMethod,
  );
  static TypeConverter<MfaMethod, int> $convertermfaMethod =
      const MfaMethodConverter();
  static TypeConverter<MfaMethod?, int?> $convertermfaMethodn =
      NullAwareTypeConverter.wrap($convertermfaMethod);
  static TypeConverter<LocationMfaMode, int> $converterlocationMfaMode =
      const LocationMfaModeConverter();
  static TypeConverter<LocationMfaMode?, int?> $converterlocationMfaModen =
      NullAwareTypeConverter.wrap($converterlocationMfaMode);
  static TypeConverter<List<MfaStep>, String> $convertermfaSteps =
      const MfaStepsConverter();
  static TypeConverter<List<MfaMethod?>, String> $convertermfaStepPlan =
      const MfaStepPlanConverter();
}

class Location extends DataClass implements Insertable<Location> {
  final int id;
  final int instance;
  final int networkId;
  final String name;
  final String address;
  final String pubKey;
  final String endpoint;
  final String allowedIps;
  final String? dns;
  final bool? mfaEnabled;
  final RoutingMethod? trafficMethod;
  final MfaMethod? mfaMethod;
  final int keepAliveInterval;
  final LocationMfaMode? locationMfaMode;
  final bool? postureCheckRequired;

  /// Server-resolved MFA flow. Empty means the server did not send one, and
  /// `effectiveMfaSteps` synthesizes it from [locationMfaMode] instead.
  final List<MfaStep> mfaSteps;

  /// The user's default method per step, positional. Owned by the MFA settings
  /// screen and by `sanitizeMfaStepPlan`.
  final List<MfaMethod?> mfaStepPlan;
  const Location({
    required this.id,
    required this.instance,
    required this.networkId,
    required this.name,
    required this.address,
    required this.pubKey,
    required this.endpoint,
    required this.allowedIps,
    this.dns,
    this.mfaEnabled,
    this.trafficMethod,
    this.mfaMethod,
    required this.keepAliveInterval,
    this.locationMfaMode,
    this.postureCheckRequired,
    required this.mfaSteps,
    required this.mfaStepPlan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['instance'] = Variable<int>(instance);
    map['network_id'] = Variable<int>(networkId);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['pub_key'] = Variable<String>(pubKey);
    map['endpoint'] = Variable<String>(endpoint);
    map['allowed_ips'] = Variable<String>(allowedIps);
    if (!nullToAbsent || dns != null) {
      map['dns'] = Variable<String>(dns);
    }
    if (!nullToAbsent || mfaEnabled != null) {
      map['mfa_enabled'] = Variable<bool>(mfaEnabled);
    }
    if (!nullToAbsent || trafficMethod != null) {
      map['traffic_method'] = Variable<String>(
        $LocationsTable.$convertertrafficMethodn.toSql(trafficMethod),
      );
    }
    if (!nullToAbsent || mfaMethod != null) {
      map['mfa_method'] = Variable<int>(
        $LocationsTable.$convertermfaMethodn.toSql(mfaMethod),
      );
    }
    map['keep_alive_interval'] = Variable<int>(keepAliveInterval);
    if (!nullToAbsent || locationMfaMode != null) {
      map['location_mfa_mode'] = Variable<int>(
        $LocationsTable.$converterlocationMfaModen.toSql(locationMfaMode),
      );
    }
    if (!nullToAbsent || postureCheckRequired != null) {
      map['posture_check_required'] = Variable<bool>(postureCheckRequired);
    }
    {
      map['mfa_steps'] = Variable<String>(
        $LocationsTable.$convertermfaSteps.toSql(mfaSteps),
      );
    }
    {
      map['mfa_step_plan'] = Variable<String>(
        $LocationsTable.$convertermfaStepPlan.toSql(mfaStepPlan),
      );
    }
    return map;
  }

  LocationsCompanion toCompanion(bool nullToAbsent) {
    return LocationsCompanion(
      id: Value(id),
      instance: Value(instance),
      networkId: Value(networkId),
      name: Value(name),
      address: Value(address),
      pubKey: Value(pubKey),
      endpoint: Value(endpoint),
      allowedIps: Value(allowedIps),
      dns: dns == null && nullToAbsent ? const Value.absent() : Value(dns),
      mfaEnabled: mfaEnabled == null && nullToAbsent
          ? const Value.absent()
          : Value(mfaEnabled),
      trafficMethod: trafficMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(trafficMethod),
      mfaMethod: mfaMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(mfaMethod),
      keepAliveInterval: Value(keepAliveInterval),
      locationMfaMode: locationMfaMode == null && nullToAbsent
          ? const Value.absent()
          : Value(locationMfaMode),
      postureCheckRequired: postureCheckRequired == null && nullToAbsent
          ? const Value.absent()
          : Value(postureCheckRequired),
      mfaSteps: Value(mfaSteps),
      mfaStepPlan: Value(mfaStepPlan),
    );
  }

  factory Location.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Location(
      id: serializer.fromJson<int>(json['id']),
      instance: serializer.fromJson<int>(json['instance_id']),
      networkId: serializer.fromJson<int>(json['network_id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      pubKey: serializer.fromJson<String>(json['pubkey']),
      endpoint: serializer.fromJson<String>(json['endpoint']),
      allowedIps: serializer.fromJson<String>(json['allowed_ips']),
      dns: serializer.fromJson<String?>(json['dns']),
      mfaEnabled: serializer.fromJson<bool?>(json['mfa_enabled']),
      trafficMethod: $LocationsTable.$convertertrafficMethodn.fromJson(
        serializer.fromJson<String?>(json['traffic_method']),
      ),
      mfaMethod: serializer.fromJson<MfaMethod?>(json['mfa_method']),
      keepAliveInterval: serializer.fromJson<int>(json['keepalive_interval']),
      locationMfaMode: serializer.fromJson<LocationMfaMode?>(
        json['location_mfa_mode'],
      ),
      postureCheckRequired: serializer.fromJson<bool?>(
        json['posture_check_required'],
      ),
      mfaSteps: serializer.fromJson<List<MfaStep>>(json['mfa_steps']),
      mfaStepPlan: serializer.fromJson<List<MfaMethod?>>(json['mfa_step_plan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'instance_id': serializer.toJson<int>(instance),
      'network_id': serializer.toJson<int>(networkId),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'pubkey': serializer.toJson<String>(pubKey),
      'endpoint': serializer.toJson<String>(endpoint),
      'allowed_ips': serializer.toJson<String>(allowedIps),
      'dns': serializer.toJson<String?>(dns),
      'mfa_enabled': serializer.toJson<bool?>(mfaEnabled),
      'traffic_method': serializer.toJson<String?>(
        $LocationsTable.$convertertrafficMethodn.toJson(trafficMethod),
      ),
      'mfa_method': serializer.toJson<MfaMethod?>(mfaMethod),
      'keepalive_interval': serializer.toJson<int>(keepAliveInterval),
      'location_mfa_mode': serializer.toJson<LocationMfaMode?>(locationMfaMode),
      'posture_check_required': serializer.toJson<bool?>(postureCheckRequired),
      'mfa_steps': serializer.toJson<List<MfaStep>>(mfaSteps),
      'mfa_step_plan': serializer.toJson<List<MfaMethod?>>(mfaStepPlan),
    };
  }

  Location copyWith({
    int? id,
    int? instance,
    int? networkId,
    String? name,
    String? address,
    String? pubKey,
    String? endpoint,
    String? allowedIps,
    Value<String?> dns = const Value.absent(),
    Value<bool?> mfaEnabled = const Value.absent(),
    Value<RoutingMethod?> trafficMethod = const Value.absent(),
    Value<MfaMethod?> mfaMethod = const Value.absent(),
    int? keepAliveInterval,
    Value<LocationMfaMode?> locationMfaMode = const Value.absent(),
    Value<bool?> postureCheckRequired = const Value.absent(),
    List<MfaStep>? mfaSteps,
    List<MfaMethod?>? mfaStepPlan,
  }) => Location(
    id: id ?? this.id,
    instance: instance ?? this.instance,
    networkId: networkId ?? this.networkId,
    name: name ?? this.name,
    address: address ?? this.address,
    pubKey: pubKey ?? this.pubKey,
    endpoint: endpoint ?? this.endpoint,
    allowedIps: allowedIps ?? this.allowedIps,
    dns: dns.present ? dns.value : this.dns,
    mfaEnabled: mfaEnabled.present ? mfaEnabled.value : this.mfaEnabled,
    trafficMethod: trafficMethod.present
        ? trafficMethod.value
        : this.trafficMethod,
    mfaMethod: mfaMethod.present ? mfaMethod.value : this.mfaMethod,
    keepAliveInterval: keepAliveInterval ?? this.keepAliveInterval,
    locationMfaMode: locationMfaMode.present
        ? locationMfaMode.value
        : this.locationMfaMode,
    postureCheckRequired: postureCheckRequired.present
        ? postureCheckRequired.value
        : this.postureCheckRequired,
    mfaSteps: mfaSteps ?? this.mfaSteps,
    mfaStepPlan: mfaStepPlan ?? this.mfaStepPlan,
  );
  Location copyWithCompanion(LocationsCompanion data) {
    return Location(
      id: data.id.present ? data.id.value : this.id,
      instance: data.instance.present ? data.instance.value : this.instance,
      networkId: data.networkId.present ? data.networkId.value : this.networkId,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      pubKey: data.pubKey.present ? data.pubKey.value : this.pubKey,
      endpoint: data.endpoint.present ? data.endpoint.value : this.endpoint,
      allowedIps: data.allowedIps.present
          ? data.allowedIps.value
          : this.allowedIps,
      dns: data.dns.present ? data.dns.value : this.dns,
      mfaEnabled: data.mfaEnabled.present
          ? data.mfaEnabled.value
          : this.mfaEnabled,
      trafficMethod: data.trafficMethod.present
          ? data.trafficMethod.value
          : this.trafficMethod,
      mfaMethod: data.mfaMethod.present ? data.mfaMethod.value : this.mfaMethod,
      keepAliveInterval: data.keepAliveInterval.present
          ? data.keepAliveInterval.value
          : this.keepAliveInterval,
      locationMfaMode: data.locationMfaMode.present
          ? data.locationMfaMode.value
          : this.locationMfaMode,
      postureCheckRequired: data.postureCheckRequired.present
          ? data.postureCheckRequired.value
          : this.postureCheckRequired,
      mfaSteps: data.mfaSteps.present ? data.mfaSteps.value : this.mfaSteps,
      mfaStepPlan: data.mfaStepPlan.present
          ? data.mfaStepPlan.value
          : this.mfaStepPlan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Location(')
          ..write('id: $id, ')
          ..write('instance: $instance, ')
          ..write('networkId: $networkId, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('pubKey: $pubKey, ')
          ..write('endpoint: $endpoint, ')
          ..write('allowedIps: $allowedIps, ')
          ..write('dns: $dns, ')
          ..write('mfaEnabled: $mfaEnabled, ')
          ..write('trafficMethod: $trafficMethod, ')
          ..write('mfaMethod: $mfaMethod, ')
          ..write('keepAliveInterval: $keepAliveInterval, ')
          ..write('locationMfaMode: $locationMfaMode, ')
          ..write('postureCheckRequired: $postureCheckRequired, ')
          ..write('mfaSteps: $mfaSteps, ')
          ..write('mfaStepPlan: $mfaStepPlan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instance,
    networkId,
    name,
    address,
    pubKey,
    endpoint,
    allowedIps,
    dns,
    mfaEnabled,
    trafficMethod,
    mfaMethod,
    keepAliveInterval,
    locationMfaMode,
    postureCheckRequired,
    mfaSteps,
    mfaStepPlan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Location &&
          other.id == this.id &&
          other.instance == this.instance &&
          other.networkId == this.networkId &&
          other.name == this.name &&
          other.address == this.address &&
          other.pubKey == this.pubKey &&
          other.endpoint == this.endpoint &&
          other.allowedIps == this.allowedIps &&
          other.dns == this.dns &&
          other.mfaEnabled == this.mfaEnabled &&
          other.trafficMethod == this.trafficMethod &&
          other.mfaMethod == this.mfaMethod &&
          other.keepAliveInterval == this.keepAliveInterval &&
          other.locationMfaMode == this.locationMfaMode &&
          other.postureCheckRequired == this.postureCheckRequired &&
          other.mfaSteps == this.mfaSteps &&
          other.mfaStepPlan == this.mfaStepPlan);
}

class LocationsCompanion extends UpdateCompanion<Location> {
  final Value<int> id;
  final Value<int> instance;
  final Value<int> networkId;
  final Value<String> name;
  final Value<String> address;
  final Value<String> pubKey;
  final Value<String> endpoint;
  final Value<String> allowedIps;
  final Value<String?> dns;
  final Value<bool?> mfaEnabled;
  final Value<RoutingMethod?> trafficMethod;
  final Value<MfaMethod?> mfaMethod;
  final Value<int> keepAliveInterval;
  final Value<LocationMfaMode?> locationMfaMode;
  final Value<bool?> postureCheckRequired;
  final Value<List<MfaStep>> mfaSteps;
  final Value<List<MfaMethod?>> mfaStepPlan;
  const LocationsCompanion({
    this.id = const Value.absent(),
    this.instance = const Value.absent(),
    this.networkId = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.pubKey = const Value.absent(),
    this.endpoint = const Value.absent(),
    this.allowedIps = const Value.absent(),
    this.dns = const Value.absent(),
    this.mfaEnabled = const Value.absent(),
    this.trafficMethod = const Value.absent(),
    this.mfaMethod = const Value.absent(),
    this.keepAliveInterval = const Value.absent(),
    this.locationMfaMode = const Value.absent(),
    this.postureCheckRequired = const Value.absent(),
    this.mfaSteps = const Value.absent(),
    this.mfaStepPlan = const Value.absent(),
  });
  LocationsCompanion.insert({
    this.id = const Value.absent(),
    required int instance,
    required int networkId,
    required String name,
    required String address,
    required String pubKey,
    required String endpoint,
    required String allowedIps,
    this.dns = const Value.absent(),
    this.mfaEnabled = const Value.absent(),
    this.trafficMethod = const Value.absent(),
    this.mfaMethod = const Value.absent(),
    required int keepAliveInterval,
    this.locationMfaMode = const Value.absent(),
    this.postureCheckRequired = const Value.absent(),
    this.mfaSteps = const Value.absent(),
    this.mfaStepPlan = const Value.absent(),
  }) : instance = Value(instance),
       networkId = Value(networkId),
       name = Value(name),
       address = Value(address),
       pubKey = Value(pubKey),
       endpoint = Value(endpoint),
       allowedIps = Value(allowedIps),
       keepAliveInterval = Value(keepAliveInterval);
  static Insertable<Location> custom({
    Expression<int>? id,
    Expression<int>? instance,
    Expression<int>? networkId,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? pubKey,
    Expression<String>? endpoint,
    Expression<String>? allowedIps,
    Expression<String>? dns,
    Expression<bool>? mfaEnabled,
    Expression<String>? trafficMethod,
    Expression<int>? mfaMethod,
    Expression<int>? keepAliveInterval,
    Expression<int>? locationMfaMode,
    Expression<bool>? postureCheckRequired,
    Expression<String>? mfaSteps,
    Expression<String>? mfaStepPlan,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instance != null) 'instance': instance,
      if (networkId != null) 'network_id': networkId,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (pubKey != null) 'pub_key': pubKey,
      if (endpoint != null) 'endpoint': endpoint,
      if (allowedIps != null) 'allowed_ips': allowedIps,
      if (dns != null) 'dns': dns,
      if (mfaEnabled != null) 'mfa_enabled': mfaEnabled,
      if (trafficMethod != null) 'traffic_method': trafficMethod,
      if (mfaMethod != null) 'mfa_method': mfaMethod,
      if (keepAliveInterval != null) 'keep_alive_interval': keepAliveInterval,
      if (locationMfaMode != null) 'location_mfa_mode': locationMfaMode,
      if (postureCheckRequired != null)
        'posture_check_required': postureCheckRequired,
      if (mfaSteps != null) 'mfa_steps': mfaSteps,
      if (mfaStepPlan != null) 'mfa_step_plan': mfaStepPlan,
    });
  }

  LocationsCompanion copyWith({
    Value<int>? id,
    Value<int>? instance,
    Value<int>? networkId,
    Value<String>? name,
    Value<String>? address,
    Value<String>? pubKey,
    Value<String>? endpoint,
    Value<String>? allowedIps,
    Value<String?>? dns,
    Value<bool?>? mfaEnabled,
    Value<RoutingMethod?>? trafficMethod,
    Value<MfaMethod?>? mfaMethod,
    Value<int>? keepAliveInterval,
    Value<LocationMfaMode?>? locationMfaMode,
    Value<bool?>? postureCheckRequired,
    Value<List<MfaStep>>? mfaSteps,
    Value<List<MfaMethod?>>? mfaStepPlan,
  }) {
    return LocationsCompanion(
      id: id ?? this.id,
      instance: instance ?? this.instance,
      networkId: networkId ?? this.networkId,
      name: name ?? this.name,
      address: address ?? this.address,
      pubKey: pubKey ?? this.pubKey,
      endpoint: endpoint ?? this.endpoint,
      allowedIps: allowedIps ?? this.allowedIps,
      dns: dns ?? this.dns,
      mfaEnabled: mfaEnabled ?? this.mfaEnabled,
      trafficMethod: trafficMethod ?? this.trafficMethod,
      mfaMethod: mfaMethod ?? this.mfaMethod,
      keepAliveInterval: keepAliveInterval ?? this.keepAliveInterval,
      locationMfaMode: locationMfaMode ?? this.locationMfaMode,
      postureCheckRequired: postureCheckRequired ?? this.postureCheckRequired,
      mfaSteps: mfaSteps ?? this.mfaSteps,
      mfaStepPlan: mfaStepPlan ?? this.mfaStepPlan,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (instance.present) {
      map['instance'] = Variable<int>(instance.value);
    }
    if (networkId.present) {
      map['network_id'] = Variable<int>(networkId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (pubKey.present) {
      map['pub_key'] = Variable<String>(pubKey.value);
    }
    if (endpoint.present) {
      map['endpoint'] = Variable<String>(endpoint.value);
    }
    if (allowedIps.present) {
      map['allowed_ips'] = Variable<String>(allowedIps.value);
    }
    if (dns.present) {
      map['dns'] = Variable<String>(dns.value);
    }
    if (mfaEnabled.present) {
      map['mfa_enabled'] = Variable<bool>(mfaEnabled.value);
    }
    if (trafficMethod.present) {
      map['traffic_method'] = Variable<String>(
        $LocationsTable.$convertertrafficMethodn.toSql(trafficMethod.value),
      );
    }
    if (mfaMethod.present) {
      map['mfa_method'] = Variable<int>(
        $LocationsTable.$convertermfaMethodn.toSql(mfaMethod.value),
      );
    }
    if (keepAliveInterval.present) {
      map['keep_alive_interval'] = Variable<int>(keepAliveInterval.value);
    }
    if (locationMfaMode.present) {
      map['location_mfa_mode'] = Variable<int>(
        $LocationsTable.$converterlocationMfaModen.toSql(locationMfaMode.value),
      );
    }
    if (postureCheckRequired.present) {
      map['posture_check_required'] = Variable<bool>(
        postureCheckRequired.value,
      );
    }
    if (mfaSteps.present) {
      map['mfa_steps'] = Variable<String>(
        $LocationsTable.$convertermfaSteps.toSql(mfaSteps.value),
      );
    }
    if (mfaStepPlan.present) {
      map['mfa_step_plan'] = Variable<String>(
        $LocationsTable.$convertermfaStepPlan.toSql(mfaStepPlan.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationsCompanion(')
          ..write('id: $id, ')
          ..write('instance: $instance, ')
          ..write('networkId: $networkId, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('pubKey: $pubKey, ')
          ..write('endpoint: $endpoint, ')
          ..write('allowedIps: $allowedIps, ')
          ..write('dns: $dns, ')
          ..write('mfaEnabled: $mfaEnabled, ')
          ..write('trafficMethod: $trafficMethod, ')
          ..write('mfaMethod: $mfaMethod, ')
          ..write('keepAliveInterval: $keepAliveInterval, ')
          ..write('locationMfaMode: $locationMfaMode, ')
          ..write('postureCheckRequired: $postureCheckRequired, ')
          ..write('mfaSteps: $mfaSteps, ')
          ..write('mfaStepPlan: $mfaStepPlan')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DefguardInstancesTable defguardInstances =
      $DefguardInstancesTable(this);
  late final $LocationsTable locations = $LocationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    defguardInstances,
    locations,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'defguard_instances',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('locations', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$DefguardInstancesTableCreateCompanionBuilder =
    DefguardInstancesCompanion Function({
      Value<int> id,
      required String name,
      required String uuid,
      required String url,
      required int deviceId,
      required String proxyUrl,
      required String username,
      Value<ClientTrafficPolicy> clientTrafficPolicy,
      required bool enterpriseEnabled,
      required String pubKey,
      required bool mfaKeysStored,
      Value<String?> openidDisplayName,
      Value<OpenIdProvider?> openidProviderKind,
      Value<MfaContract> mfaContract,
      Value<String?> androidIdentityAlias,
      Value<String?> androidIdentityId,
    });
typedef $$DefguardInstancesTableUpdateCompanionBuilder =
    DefguardInstancesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> uuid,
      Value<String> url,
      Value<int> deviceId,
      Value<String> proxyUrl,
      Value<String> username,
      Value<ClientTrafficPolicy> clientTrafficPolicy,
      Value<bool> enterpriseEnabled,
      Value<String> pubKey,
      Value<bool> mfaKeysStored,
      Value<String?> openidDisplayName,
      Value<OpenIdProvider?> openidProviderKind,
      Value<MfaContract> mfaContract,
      Value<String?> androidIdentityAlias,
      Value<String?> androidIdentityId,
    });

final class $$DefguardInstancesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DefguardInstancesTable,
          DefguardInstance
        > {
  $$DefguardInstancesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LocationsTable, List<Location>>
  _locationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.locations,
    aliasName: 'defguard_instances__id__locations__instance',
  );

  $$LocationsTableProcessedTableManager get locationsRefs {
    final manager = $$LocationsTableTableManager(
      $_db,
      $_db.locations,
    ).filter((f) => f.instance.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_locationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DefguardInstancesTableFilterComposer
    extends Composer<_$AppDatabase, $DefguardInstancesTable> {
  $$DefguardInstancesTableFilterComposer({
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

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get proxyUrl => $composableBuilder(
    column: $table.proxyUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ClientTrafficPolicy, ClientTrafficPolicy, int>
  get clientTrafficPolicy => $composableBuilder(
    column: $table.clientTrafficPolicy,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get enterpriseEnabled => $composableBuilder(
    column: $table.enterpriseEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pubKey => $composableBuilder(
    column: $table.pubKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mfaKeysStored => $composableBuilder(
    column: $table.mfaKeysStored,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openidDisplayName => $composableBuilder(
    column: $table.openidDisplayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OpenIdProvider?, OpenIdProvider, String>
  get openidProviderKind => $composableBuilder(
    column: $table.openidProviderKind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<MfaContract, MfaContract, String>
  get mfaContract => $composableBuilder(
    column: $table.mfaContract,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get androidIdentityAlias => $composableBuilder(
    column: $table.androidIdentityAlias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get androidIdentityId => $composableBuilder(
    column: $table.androidIdentityId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> locationsRefs(
    Expression<bool> Function($$LocationsTableFilterComposer f) f,
  ) {
    final $$LocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.instance,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableFilterComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DefguardInstancesTableOrderingComposer
    extends Composer<_$AppDatabase, $DefguardInstancesTable> {
  $$DefguardInstancesTableOrderingComposer({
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

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get proxyUrl => $composableBuilder(
    column: $table.proxyUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clientTrafficPolicy => $composableBuilder(
    column: $table.clientTrafficPolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enterpriseEnabled => $composableBuilder(
    column: $table.enterpriseEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pubKey => $composableBuilder(
    column: $table.pubKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mfaKeysStored => $composableBuilder(
    column: $table.mfaKeysStored,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openidDisplayName => $composableBuilder(
    column: $table.openidDisplayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openidProviderKind => $composableBuilder(
    column: $table.openidProviderKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mfaContract => $composableBuilder(
    column: $table.mfaContract,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get androidIdentityAlias => $composableBuilder(
    column: $table.androidIdentityAlias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get androidIdentityId => $composableBuilder(
    column: $table.androidIdentityId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DefguardInstancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DefguardInstancesTable> {
  $$DefguardInstancesTableAnnotationComposer({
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

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<int> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get proxyUrl =>
      $composableBuilder(column: $table.proxyUrl, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ClientTrafficPolicy, int>
  get clientTrafficPolicy => $composableBuilder(
    column: $table.clientTrafficPolicy,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enterpriseEnabled => $composableBuilder(
    column: $table.enterpriseEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pubKey =>
      $composableBuilder(column: $table.pubKey, builder: (column) => column);

  GeneratedColumn<bool> get mfaKeysStored => $composableBuilder(
    column: $table.mfaKeysStored,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openidDisplayName => $composableBuilder(
    column: $table.openidDisplayName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<OpenIdProvider?, String>
  get openidProviderKind => $composableBuilder(
    column: $table.openidProviderKind,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MfaContract, String> get mfaContract =>
      $composableBuilder(
        column: $table.mfaContract,
        builder: (column) => column,
      );

  GeneratedColumn<String> get androidIdentityAlias => $composableBuilder(
    column: $table.androidIdentityAlias,
    builder: (column) => column,
  );

  GeneratedColumn<String> get androidIdentityId => $composableBuilder(
    column: $table.androidIdentityId,
    builder: (column) => column,
  );

  Expression<T> locationsRefs<T extends Object>(
    Expression<T> Function($$LocationsTableAnnotationComposer a) f,
  ) {
    final $$LocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.instance,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DefguardInstancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DefguardInstancesTable,
          DefguardInstance,
          $$DefguardInstancesTableFilterComposer,
          $$DefguardInstancesTableOrderingComposer,
          $$DefguardInstancesTableAnnotationComposer,
          $$DefguardInstancesTableCreateCompanionBuilder,
          $$DefguardInstancesTableUpdateCompanionBuilder,
          (DefguardInstance, $$DefguardInstancesTableReferences),
          DefguardInstance,
          PrefetchHooks Function({bool locationsRefs})
        > {
  $$DefguardInstancesTableTableManager(
    _$AppDatabase db,
    $DefguardInstancesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DefguardInstancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DefguardInstancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DefguardInstancesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<int> deviceId = const Value.absent(),
                Value<String> proxyUrl = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<ClientTrafficPolicy> clientTrafficPolicy =
                    const Value.absent(),
                Value<bool> enterpriseEnabled = const Value.absent(),
                Value<String> pubKey = const Value.absent(),
                Value<bool> mfaKeysStored = const Value.absent(),
                Value<String?> openidDisplayName = const Value.absent(),
                Value<OpenIdProvider?> openidProviderKind =
                    const Value.absent(),
                Value<MfaContract> mfaContract = const Value.absent(),
                Value<String?> androidIdentityAlias = const Value.absent(),
                Value<String?> androidIdentityId = const Value.absent(),
              }) => DefguardInstancesCompanion(
                id: id,
                name: name,
                uuid: uuid,
                url: url,
                deviceId: deviceId,
                proxyUrl: proxyUrl,
                username: username,
                clientTrafficPolicy: clientTrafficPolicy,
                enterpriseEnabled: enterpriseEnabled,
                pubKey: pubKey,
                mfaKeysStored: mfaKeysStored,
                openidDisplayName: openidDisplayName,
                openidProviderKind: openidProviderKind,
                mfaContract: mfaContract,
                androidIdentityAlias: androidIdentityAlias,
                androidIdentityId: androidIdentityId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String uuid,
                required String url,
                required int deviceId,
                required String proxyUrl,
                required String username,
                Value<ClientTrafficPolicy> clientTrafficPolicy =
                    const Value.absent(),
                required bool enterpriseEnabled,
                required String pubKey,
                required bool mfaKeysStored,
                Value<String?> openidDisplayName = const Value.absent(),
                Value<OpenIdProvider?> openidProviderKind =
                    const Value.absent(),
                Value<MfaContract> mfaContract = const Value.absent(),
                Value<String?> androidIdentityAlias = const Value.absent(),
                Value<String?> androidIdentityId = const Value.absent(),
              }) => DefguardInstancesCompanion.insert(
                id: id,
                name: name,
                uuid: uuid,
                url: url,
                deviceId: deviceId,
                proxyUrl: proxyUrl,
                username: username,
                clientTrafficPolicy: clientTrafficPolicy,
                enterpriseEnabled: enterpriseEnabled,
                pubKey: pubKey,
                mfaKeysStored: mfaKeysStored,
                openidDisplayName: openidDisplayName,
                openidProviderKind: openidProviderKind,
                mfaContract: mfaContract,
                androidIdentityAlias: androidIdentityAlias,
                androidIdentityId: androidIdentityId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DefguardInstancesTable, DefguardInstance>(table),
                  $$DefguardInstancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({locationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (locationsRefs) db.locations],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (locationsRefs)
                    await $_getPrefetchedDataByColumns<
                      DefguardInstance,
                      $DefguardInstancesTable,
                      Location,
                      $LocationsTable
                    >(
                      currentTable: table,
                      referencedTable: $$DefguardInstancesTableReferences
                          ._locationsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$DefguardInstancesTableReferences(
                            db,
                            table,
                            p0,
                          ).locationsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'instance',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$DefguardInstancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DefguardInstancesTable,
      DefguardInstance,
      $$DefguardInstancesTableFilterComposer,
      $$DefguardInstancesTableOrderingComposer,
      $$DefguardInstancesTableAnnotationComposer,
      $$DefguardInstancesTableCreateCompanionBuilder,
      $$DefguardInstancesTableUpdateCompanionBuilder,
      (DefguardInstance, $$DefguardInstancesTableReferences),
      DefguardInstance,
      PrefetchHooks Function({bool locationsRefs})
    >;
typedef $$LocationsTableCreateCompanionBuilder =
    LocationsCompanion Function({
      Value<int> id,
      required int instance,
      required int networkId,
      required String name,
      required String address,
      required String pubKey,
      required String endpoint,
      required String allowedIps,
      Value<String?> dns,
      Value<bool?> mfaEnabled,
      Value<RoutingMethod?> trafficMethod,
      Value<MfaMethod?> mfaMethod,
      required int keepAliveInterval,
      Value<LocationMfaMode?> locationMfaMode,
      Value<bool?> postureCheckRequired,
      Value<List<MfaStep>> mfaSteps,
      Value<List<MfaMethod?>> mfaStepPlan,
    });
typedef $$LocationsTableUpdateCompanionBuilder =
    LocationsCompanion Function({
      Value<int> id,
      Value<int> instance,
      Value<int> networkId,
      Value<String> name,
      Value<String> address,
      Value<String> pubKey,
      Value<String> endpoint,
      Value<String> allowedIps,
      Value<String?> dns,
      Value<bool?> mfaEnabled,
      Value<RoutingMethod?> trafficMethod,
      Value<MfaMethod?> mfaMethod,
      Value<int> keepAliveInterval,
      Value<LocationMfaMode?> locationMfaMode,
      Value<bool?> postureCheckRequired,
      Value<List<MfaStep>> mfaSteps,
      Value<List<MfaMethod?>> mfaStepPlan,
    });

final class $$LocationsTableReferences
    extends BaseReferences<_$AppDatabase, $LocationsTable, Location> {
  $$LocationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DefguardInstancesTable _instanceTable(_$AppDatabase db) => db
      .defguardInstances
      .createAlias('locations__instance__defguard_instances__id');

  $$DefguardInstancesTableProcessedTableManager get instance {
    final $_column = $_itemColumn<int>('instance')!;

    final manager = $$DefguardInstancesTableTableManager(
      $_db,
      $_db.defguardInstances,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instanceTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableFilterComposer({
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

  ColumnFilters<int> get networkId => $composableBuilder(
    column: $table.networkId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pubKey => $composableBuilder(
    column: $table.pubKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allowedIps => $composableBuilder(
    column: $table.allowedIps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dns => $composableBuilder(
    column: $table.dns,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mfaEnabled => $composableBuilder(
    column: $table.mfaEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RoutingMethod?, RoutingMethod, String>
  get trafficMethod => $composableBuilder(
    column: $table.trafficMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<MfaMethod?, MfaMethod, int> get mfaMethod =>
      $composableBuilder(
        column: $table.mfaMethod,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get keepAliveInterval => $composableBuilder(
    column: $table.keepAliveInterval,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocationMfaMode?, LocationMfaMode, int>
  get locationMfaMode => $composableBuilder(
    column: $table.locationMfaMode,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get postureCheckRequired => $composableBuilder(
    column: $table.postureCheckRequired,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<MfaStep>, List<MfaStep>, String>
  get mfaSteps => $composableBuilder(
    column: $table.mfaSteps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<MfaMethod?>, List<MfaMethod>, String>
  get mfaStepPlan => $composableBuilder(
    column: $table.mfaStepPlan,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$DefguardInstancesTableFilterComposer get instance {
    final $$DefguardInstancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instance,
      referencedTable: $db.defguardInstances,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DefguardInstancesTableFilterComposer(
            $db: $db,
            $table: $db.defguardInstances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableOrderingComposer({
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

  ColumnOrderings<int> get networkId => $composableBuilder(
    column: $table.networkId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pubKey => $composableBuilder(
    column: $table.pubKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allowedIps => $composableBuilder(
    column: $table.allowedIps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dns => $composableBuilder(
    column: $table.dns,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mfaEnabled => $composableBuilder(
    column: $table.mfaEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trafficMethod => $composableBuilder(
    column: $table.trafficMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mfaMethod => $composableBuilder(
    column: $table.mfaMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get keepAliveInterval => $composableBuilder(
    column: $table.keepAliveInterval,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get locationMfaMode => $composableBuilder(
    column: $table.locationMfaMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get postureCheckRequired => $composableBuilder(
    column: $table.postureCheckRequired,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mfaSteps => $composableBuilder(
    column: $table.mfaSteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mfaStepPlan => $composableBuilder(
    column: $table.mfaStepPlan,
    builder: (column) => ColumnOrderings(column),
  );

  $$DefguardInstancesTableOrderingComposer get instance {
    final $$DefguardInstancesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instance,
      referencedTable: $db.defguardInstances,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DefguardInstancesTableOrderingComposer(
            $db: $db,
            $table: $db.defguardInstances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get networkId =>
      $composableBuilder(column: $table.networkId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get pubKey =>
      $composableBuilder(column: $table.pubKey, builder: (column) => column);

  GeneratedColumn<String> get endpoint =>
      $composableBuilder(column: $table.endpoint, builder: (column) => column);

  GeneratedColumn<String> get allowedIps => $composableBuilder(
    column: $table.allowedIps,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dns =>
      $composableBuilder(column: $table.dns, builder: (column) => column);

  GeneratedColumn<bool> get mfaEnabled => $composableBuilder(
    column: $table.mfaEnabled,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<RoutingMethod?, String> get trafficMethod =>
      $composableBuilder(
        column: $table.trafficMethod,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<MfaMethod?, int> get mfaMethod =>
      $composableBuilder(column: $table.mfaMethod, builder: (column) => column);

  GeneratedColumn<int> get keepAliveInterval => $composableBuilder(
    column: $table.keepAliveInterval,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LocationMfaMode?, int> get locationMfaMode =>
      $composableBuilder(
        column: $table.locationMfaMode,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get postureCheckRequired => $composableBuilder(
    column: $table.postureCheckRequired,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<MfaStep>, String> get mfaSteps =>
      $composableBuilder(column: $table.mfaSteps, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<MfaMethod?>, String> get mfaStepPlan =>
      $composableBuilder(
        column: $table.mfaStepPlan,
        builder: (column) => column,
      );

  $$DefguardInstancesTableAnnotationComposer get instance {
    final $$DefguardInstancesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instance,
          referencedTable: $db.defguardInstances,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DefguardInstancesTableAnnotationComposer(
                $db: $db,
                $table: $db.defguardInstances,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$LocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocationsTable,
          Location,
          $$LocationsTableFilterComposer,
          $$LocationsTableOrderingComposer,
          $$LocationsTableAnnotationComposer,
          $$LocationsTableCreateCompanionBuilder,
          $$LocationsTableUpdateCompanionBuilder,
          (Location, $$LocationsTableReferences),
          Location,
          PrefetchHooks Function({bool instance})
        > {
  $$LocationsTableTableManager(_$AppDatabase db, $LocationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> instance = const Value.absent(),
                Value<int> networkId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> pubKey = const Value.absent(),
                Value<String> endpoint = const Value.absent(),
                Value<String> allowedIps = const Value.absent(),
                Value<String?> dns = const Value.absent(),
                Value<bool?> mfaEnabled = const Value.absent(),
                Value<RoutingMethod?> trafficMethod = const Value.absent(),
                Value<MfaMethod?> mfaMethod = const Value.absent(),
                Value<int> keepAliveInterval = const Value.absent(),
                Value<LocationMfaMode?> locationMfaMode = const Value.absent(),
                Value<bool?> postureCheckRequired = const Value.absent(),
                Value<List<MfaStep>> mfaSteps = const Value.absent(),
                Value<List<MfaMethod?>> mfaStepPlan = const Value.absent(),
              }) => LocationsCompanion(
                id: id,
                instance: instance,
                networkId: networkId,
                name: name,
                address: address,
                pubKey: pubKey,
                endpoint: endpoint,
                allowedIps: allowedIps,
                dns: dns,
                mfaEnabled: mfaEnabled,
                trafficMethod: trafficMethod,
                mfaMethod: mfaMethod,
                keepAliveInterval: keepAliveInterval,
                locationMfaMode: locationMfaMode,
                postureCheckRequired: postureCheckRequired,
                mfaSteps: mfaSteps,
                mfaStepPlan: mfaStepPlan,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int instance,
                required int networkId,
                required String name,
                required String address,
                required String pubKey,
                required String endpoint,
                required String allowedIps,
                Value<String?> dns = const Value.absent(),
                Value<bool?> mfaEnabled = const Value.absent(),
                Value<RoutingMethod?> trafficMethod = const Value.absent(),
                Value<MfaMethod?> mfaMethod = const Value.absent(),
                required int keepAliveInterval,
                Value<LocationMfaMode?> locationMfaMode = const Value.absent(),
                Value<bool?> postureCheckRequired = const Value.absent(),
                Value<List<MfaStep>> mfaSteps = const Value.absent(),
                Value<List<MfaMethod?>> mfaStepPlan = const Value.absent(),
              }) => LocationsCompanion.insert(
                id: id,
                instance: instance,
                networkId: networkId,
                name: name,
                address: address,
                pubKey: pubKey,
                endpoint: endpoint,
                allowedIps: allowedIps,
                dns: dns,
                mfaEnabled: mfaEnabled,
                trafficMethod: trafficMethod,
                mfaMethod: mfaMethod,
                keepAliveInterval: keepAliveInterval,
                locationMfaMode: locationMfaMode,
                postureCheckRequired: postureCheckRequired,
                mfaSteps: mfaSteps,
                mfaStepPlan: mfaStepPlan,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocationsTable, Location>(table),
                  $$LocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instance = false}) {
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
                    if (instance) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.instance,
                                referencedTable: $$LocationsTableReferences
                                    ._instanceTable(db),
                                referencedColumn: $$LocationsTableReferences
                                    ._instanceTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$LocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocationsTable,
      Location,
      $$LocationsTableFilterComposer,
      $$LocationsTableOrderingComposer,
      $$LocationsTableAnnotationComposer,
      $$LocationsTableCreateCompanionBuilder,
      $$LocationsTableUpdateCompanionBuilder,
      (Location, $$LocationsTableReferences),
      Location,
      PrefetchHooks Function({bool instance})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DefguardInstancesTableTableManager get defguardInstances =>
      $$DefguardInstancesTableTableManager(_db, _db.defguardInstances);
  $$LocationsTableTableManager get locations =>
      $$LocationsTableTableManager(_db, _db.locations);
}
