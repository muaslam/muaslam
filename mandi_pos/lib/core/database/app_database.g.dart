// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PartiesTable extends Parties with TableInfo<$PartiesTable, Party> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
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
  static const VerificationMeta _urduNameMeta = const VerificationMeta(
    'urduName',
  );
  @override
  late final GeneratedColumn<String> urduName = GeneratedColumn<String>(
    'urdu_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partyTypeMeta = const VerificationMeta(
    'partyType',
  );
  @override
  late final GeneratedColumn<String> partyType = GeneratedColumn<String>(
    'party_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('both'),
  );
  static const VerificationMeta _openingBalancePaisaMeta =
      const VerificationMeta('openingBalancePaisa');
  @override
  late final GeneratedColumn<int> openingBalancePaisa = GeneratedColumn<int>(
    'opening_balance_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditLimitPaisaMeta = const VerificationMeta(
    'creditLimitPaisa',
  );
  @override
  late final GeneratedColumn<int> creditLimitPaisa = GeneratedColumn<int>(
    'credit_limit_paisa',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    urduName,
    phone,
    address,
    city,
    partyType,
    openingBalancePaisa,
    creditLimitPaisa,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Party> instance, {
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
    if (data.containsKey('urdu_name')) {
      context.handle(
        _urduNameMeta,
        urduName.isAcceptableOrUnknown(data['urdu_name']!, _urduNameMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('party_type')) {
      context.handle(
        _partyTypeMeta,
        partyType.isAcceptableOrUnknown(data['party_type']!, _partyTypeMeta),
      );
    }
    if (data.containsKey('opening_balance_paisa')) {
      context.handle(
        _openingBalancePaisaMeta,
        openingBalancePaisa.isAcceptableOrUnknown(
          data['opening_balance_paisa']!,
          _openingBalancePaisaMeta,
        ),
      );
    }
    if (data.containsKey('credit_limit_paisa')) {
      context.handle(
        _creditLimitPaisaMeta,
        creditLimitPaisa.isAcceptableOrUnknown(
          data['credit_limit_paisa']!,
          _creditLimitPaisaMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Party map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Party(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      urduName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}urdu_name'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      partyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_type'],
      )!,
      openingBalancePaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}opening_balance_paisa'],
      )!,
      creditLimitPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_limit_paisa'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $PartiesTable createAlias(String alias) {
    return $PartiesTable(attachedDatabase, alias);
  }
}

class Party extends DataClass implements Insertable<Party> {
  final String id;
  final String name;
  final String? urduName;
  final String? phone;
  final String? address;
  final String? city;

  /// `'farmer'`, `'buyer'`, `'broker'`, `'supplier'`, or `'both'`.
  final String partyType;

  /// Opening balance in integer paisa.
  /// Positive = receivable (party owes us), negative = payable (we owe party).
  final int openingBalancePaisa;

  /// Optional credit limit in integer paisa.
  final int? creditLimitPaisa;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Party({
    required this.id,
    required this.name,
    this.urduName,
    this.phone,
    this.address,
    this.city,
    required this.partyType,
    required this.openingBalancePaisa,
    this.creditLimitPaisa,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || urduName != null) {
      map['urdu_name'] = Variable<String>(urduName);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    map['party_type'] = Variable<String>(partyType);
    map['opening_balance_paisa'] = Variable<int>(openingBalancePaisa);
    if (!nullToAbsent || creditLimitPaisa != null) {
      map['credit_limit_paisa'] = Variable<int>(creditLimitPaisa);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PartiesCompanion toCompanion(bool nullToAbsent) {
    return PartiesCompanion(
      id: Value(id),
      name: Value(name),
      urduName: urduName == null && nullToAbsent
          ? const Value.absent()
          : Value(urduName),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      partyType: Value(partyType),
      openingBalancePaisa: Value(openingBalancePaisa),
      creditLimitPaisa: creditLimitPaisa == null && nullToAbsent
          ? const Value.absent()
          : Value(creditLimitPaisa),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Party.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Party(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      urduName: serializer.fromJson<String?>(json['urduName']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      city: serializer.fromJson<String?>(json['city']),
      partyType: serializer.fromJson<String>(json['partyType']),
      openingBalancePaisa: serializer.fromJson<int>(
        json['openingBalancePaisa'],
      ),
      creditLimitPaisa: serializer.fromJson<int?>(json['creditLimitPaisa']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'urduName': serializer.toJson<String?>(urduName),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'city': serializer.toJson<String?>(city),
      'partyType': serializer.toJson<String>(partyType),
      'openingBalancePaisa': serializer.toJson<int>(openingBalancePaisa),
      'creditLimitPaisa': serializer.toJson<int?>(creditLimitPaisa),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Party copyWith({
    String? id,
    String? name,
    Value<String?> urduName = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> city = const Value.absent(),
    String? partyType,
    int? openingBalancePaisa,
    Value<int?> creditLimitPaisa = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Party(
    id: id ?? this.id,
    name: name ?? this.name,
    urduName: urduName.present ? urduName.value : this.urduName,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    city: city.present ? city.value : this.city,
    partyType: partyType ?? this.partyType,
    openingBalancePaisa: openingBalancePaisa ?? this.openingBalancePaisa,
    creditLimitPaisa: creditLimitPaisa.present
        ? creditLimitPaisa.value
        : this.creditLimitPaisa,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Party copyWithCompanion(PartiesCompanion data) {
    return Party(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      urduName: data.urduName.present ? data.urduName.value : this.urduName,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      city: data.city.present ? data.city.value : this.city,
      partyType: data.partyType.present ? data.partyType.value : this.partyType,
      openingBalancePaisa: data.openingBalancePaisa.present
          ? data.openingBalancePaisa.value
          : this.openingBalancePaisa,
      creditLimitPaisa: data.creditLimitPaisa.present
          ? data.creditLimitPaisa.value
          : this.creditLimitPaisa,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Party(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('urduName: $urduName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('partyType: $partyType, ')
          ..write('openingBalancePaisa: $openingBalancePaisa, ')
          ..write('creditLimitPaisa: $creditLimitPaisa, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    urduName,
    phone,
    address,
    city,
    partyType,
    openingBalancePaisa,
    creditLimitPaisa,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Party &&
          other.id == this.id &&
          other.name == this.name &&
          other.urduName == this.urduName &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.city == this.city &&
          other.partyType == this.partyType &&
          other.openingBalancePaisa == this.openingBalancePaisa &&
          other.creditLimitPaisa == this.creditLimitPaisa &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PartiesCompanion extends UpdateCompanion<Party> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> urduName;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> city;
  final Value<String> partyType;
  final Value<int> openingBalancePaisa;
  final Value<int?> creditLimitPaisa;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PartiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.urduName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.partyType = const Value.absent(),
    this.openingBalancePaisa = const Value.absent(),
    this.creditLimitPaisa = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PartiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.urduName = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.city = const Value.absent(),
    this.partyType = const Value.absent(),
    this.openingBalancePaisa = const Value.absent(),
    this.creditLimitPaisa = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Party> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? urduName,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? city,
    Expression<String>? partyType,
    Expression<int>? openingBalancePaisa,
    Expression<int>? creditLimitPaisa,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (urduName != null) 'urdu_name': urduName,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (city != null) 'city': city,
      if (partyType != null) 'party_type': partyType,
      if (openingBalancePaisa != null)
        'opening_balance_paisa': openingBalancePaisa,
      if (creditLimitPaisa != null) 'credit_limit_paisa': creditLimitPaisa,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PartiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? urduName,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? city,
    Value<String>? partyType,
    Value<int>? openingBalancePaisa,
    Value<int?>? creditLimitPaisa,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PartiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      urduName: urduName ?? this.urduName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      partyType: partyType ?? this.partyType,
      openingBalancePaisa: openingBalancePaisa ?? this.openingBalancePaisa,
      creditLimitPaisa: creditLimitPaisa ?? this.creditLimitPaisa,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (urduName.present) {
      map['urdu_name'] = Variable<String>(urduName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (partyType.present) {
      map['party_type'] = Variable<String>(partyType.value);
    }
    if (openingBalancePaisa.present) {
      map['opening_balance_paisa'] = Variable<int>(openingBalancePaisa.value);
    }
    if (creditLimitPaisa.present) {
      map['credit_limit_paisa'] = Variable<int>(creditLimitPaisa.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('urduName: $urduName, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('city: $city, ')
          ..write('partyType: $partyType, ')
          ..write('openingBalancePaisa: $openingBalancePaisa, ')
          ..write('creditLimitPaisa: $creditLimitPaisa, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GodownsTable extends Godowns with TableInfo<$GodownsTable, Godown> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GodownsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capacityGramsMeta = const VerificationMeta(
    'capacityGrams',
  );
  @override
  late final GeneratedColumn<int> capacityGrams = GeneratedColumn<int>(
    'capacity_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    code,
    location,
    capacityGrams,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'godowns';
  @override
  VerificationContext validateIntegrity(
    Insertable<Godown> instance, {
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
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('capacity_grams')) {
      context.handle(
        _capacityGramsMeta,
        capacityGrams.isAcceptableOrUnknown(
          data['capacity_grams']!,
          _capacityGramsMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Godown map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Godown(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      ),
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      ),
      capacityGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity_grams'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $GodownsTable createAlias(String alias) {
    return $GodownsTable(attachedDatabase, alias);
  }
}

class Godown extends DataClass implements Insertable<Godown> {
  final String id;
  final String name;
  final String? code;
  final String? location;
  final int? capacityGrams;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Godown({
    required this.id,
    required this.name,
    this.code,
    this.location,
    this.capacityGrams,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || code != null) {
      map['code'] = Variable<String>(code);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    if (!nullToAbsent || capacityGrams != null) {
      map['capacity_grams'] = Variable<int>(capacityGrams);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GodownsCompanion toCompanion(bool nullToAbsent) {
    return GodownsCompanion(
      id: Value(id),
      name: Value(name),
      code: code == null && nullToAbsent ? const Value.absent() : Value(code),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      capacityGrams: capacityGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(capacityGrams),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Godown.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Godown(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String?>(json['code']),
      location: serializer.fromJson<String?>(json['location']),
      capacityGrams: serializer.fromJson<int?>(json['capacityGrams']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String?>(code),
      'location': serializer.toJson<String?>(location),
      'capacityGrams': serializer.toJson<int?>(capacityGrams),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Godown copyWith({
    String? id,
    String? name,
    Value<String?> code = const Value.absent(),
    Value<String?> location = const Value.absent(),
    Value<int?> capacityGrams = const Value.absent(),
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Godown(
    id: id ?? this.id,
    name: name ?? this.name,
    code: code.present ? code.value : this.code,
    location: location.present ? location.value : this.location,
    capacityGrams: capacityGrams.present
        ? capacityGrams.value
        : this.capacityGrams,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Godown copyWithCompanion(GodownsCompanion data) {
    return Godown(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      location: data.location.present ? data.location.value : this.location,
      capacityGrams: data.capacityGrams.present
          ? data.capacityGrams.value
          : this.capacityGrams,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Godown(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('location: $location, ')
          ..write('capacityGrams: $capacityGrams, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    code,
    location,
    capacityGrams,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Godown &&
          other.id == this.id &&
          other.name == this.name &&
          other.code == this.code &&
          other.location == this.location &&
          other.capacityGrams == this.capacityGrams &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GodownsCompanion extends UpdateCompanion<Godown> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> code;
  final Value<String?> location;
  final Value<int?> capacityGrams;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const GodownsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.location = const Value.absent(),
    this.capacityGrams = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GodownsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.code = const Value.absent(),
    this.location = const Value.absent(),
    this.capacityGrams = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Godown> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? code,
    Expression<String>? location,
    Expression<int>? capacityGrams,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (location != null) 'location': location,
      if (capacityGrams != null) 'capacity_grams': capacityGrams,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GodownsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? code,
    Value<String?>? location,
    Value<int?>? capacityGrams,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return GodownsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      location: location ?? this.location,
      capacityGrams: capacityGrams ?? this.capacityGrams,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (capacityGrams.present) {
      map['capacity_grams'] = Variable<int>(capacityGrams.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GodownsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('location: $location, ')
          ..write('capacityGrams: $capacityGrams, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CommoditiesTable extends Commodities
    with TableInfo<$CommoditiesTable, Commodity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CommoditiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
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
  static const VerificationMeta _urduNameMeta = const VerificationMeta(
    'urduName',
  );
  @override
  late final GeneratedColumn<String> urduName = GeneratedColumn<String>(
    'urdu_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skuMeta = const VerificationMeta('sku');
  @override
  late final GeneratedColumn<String> sku = GeneratedColumn<String>(
    'sku',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _defaultGramsPerMunMeta =
      const VerificationMeta('defaultGramsPerMun');
  @override
  late final GeneratedColumn<int> defaultGramsPerMun = GeneratedColumn<int>(
    'default_grams_per_mun',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(MandiMath.defaultGramsPerMun),
  );
  static const VerificationMeta _defaultGramsPerBoriMeta =
      const VerificationMeta('defaultGramsPerBori');
  @override
  late final GeneratedColumn<int> defaultGramsPerBori = GeneratedColumn<int>(
    'default_grams_per_bori',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(MandiMath.defaultGramsPerBori),
  );
  static const VerificationMeta _defaultTareGramsPerBoriMeta =
      const VerificationMeta('defaultTareGramsPerBori');
  @override
  late final GeneratedColumn<int> defaultTareGramsPerBori =
      GeneratedColumn<int>(
        'default_tare_grams_per_bori',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _defaultCommissionBpsMeta =
      const VerificationMeta('defaultCommissionBps');
  @override
  late final GeneratedColumn<int> defaultCommissionBps = GeneratedColumn<int>(
    'default_commission_bps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _defaultRatePerMunPaisaMeta =
      const VerificationMeta('defaultRatePerMunPaisa');
  @override
  late final GeneratedColumn<int> defaultRatePerMunPaisa = GeneratedColumn<int>(
    'default_rate_per_mun_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    urduName,
    sku,
    defaultGramsPerMun,
    defaultGramsPerBori,
    defaultTareGramsPerBori,
    defaultCommissionBps,
    defaultRatePerMunPaisa,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'commodities';
  @override
  VerificationContext validateIntegrity(
    Insertable<Commodity> instance, {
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
    if (data.containsKey('urdu_name')) {
      context.handle(
        _urduNameMeta,
        urduName.isAcceptableOrUnknown(data['urdu_name']!, _urduNameMeta),
      );
    }
    if (data.containsKey('sku')) {
      context.handle(
        _skuMeta,
        sku.isAcceptableOrUnknown(data['sku']!, _skuMeta),
      );
    }
    if (data.containsKey('default_grams_per_mun')) {
      context.handle(
        _defaultGramsPerMunMeta,
        defaultGramsPerMun.isAcceptableOrUnknown(
          data['default_grams_per_mun']!,
          _defaultGramsPerMunMeta,
        ),
      );
    }
    if (data.containsKey('default_grams_per_bori')) {
      context.handle(
        _defaultGramsPerBoriMeta,
        defaultGramsPerBori.isAcceptableOrUnknown(
          data['default_grams_per_bori']!,
          _defaultGramsPerBoriMeta,
        ),
      );
    }
    if (data.containsKey('default_tare_grams_per_bori')) {
      context.handle(
        _defaultTareGramsPerBoriMeta,
        defaultTareGramsPerBori.isAcceptableOrUnknown(
          data['default_tare_grams_per_bori']!,
          _defaultTareGramsPerBoriMeta,
        ),
      );
    }
    if (data.containsKey('default_commission_bps')) {
      context.handle(
        _defaultCommissionBpsMeta,
        defaultCommissionBps.isAcceptableOrUnknown(
          data['default_commission_bps']!,
          _defaultCommissionBpsMeta,
        ),
      );
    }
    if (data.containsKey('default_rate_per_mun_paisa')) {
      context.handle(
        _defaultRatePerMunPaisaMeta,
        defaultRatePerMunPaisa.isAcceptableOrUnknown(
          data['default_rate_per_mun_paisa']!,
          _defaultRatePerMunPaisaMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Commodity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Commodity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      urduName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}urdu_name'],
      ),
      sku: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sku'],
      ),
      defaultGramsPerMun: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_grams_per_mun'],
      )!,
      defaultGramsPerBori: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_grams_per_bori'],
      )!,
      defaultTareGramsPerBori: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_tare_grams_per_bori'],
      )!,
      defaultCommissionBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_commission_bps'],
      )!,
      defaultRatePerMunPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rate_per_mun_paisa'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $CommoditiesTable createAlias(String alias) {
    return $CommoditiesTable(attachedDatabase, alias);
  }
}

class Commodity extends DataClass implements Insertable<Commodity> {
  final String id;
  final String name;
  final String? urduName;
  final String? sku;

  /// Grams per Mun for this commodity (default `40,000` g = 40 Kg).
  final int defaultGramsPerMun;

  /// Standard Bori (bag) weight in grams (default `50,000` g = 50 Kg).
  final int defaultGramsPerBori;

  /// Standard empty bag tare weight in grams per Bori.
  final int defaultTareGramsPerBori;

  /// Default commission rate in basis points (`100` bps = 1%).
  final int defaultCommissionBps;

  /// Default indicative rate per Mun in integer paisa.
  final int defaultRatePerMunPaisa;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Commodity({
    required this.id,
    required this.name,
    this.urduName,
    this.sku,
    required this.defaultGramsPerMun,
    required this.defaultGramsPerBori,
    required this.defaultTareGramsPerBori,
    required this.defaultCommissionBps,
    required this.defaultRatePerMunPaisa,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || urduName != null) {
      map['urdu_name'] = Variable<String>(urduName);
    }
    if (!nullToAbsent || sku != null) {
      map['sku'] = Variable<String>(sku);
    }
    map['default_grams_per_mun'] = Variable<int>(defaultGramsPerMun);
    map['default_grams_per_bori'] = Variable<int>(defaultGramsPerBori);
    map['default_tare_grams_per_bori'] = Variable<int>(defaultTareGramsPerBori);
    map['default_commission_bps'] = Variable<int>(defaultCommissionBps);
    map['default_rate_per_mun_paisa'] = Variable<int>(defaultRatePerMunPaisa);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CommoditiesCompanion toCompanion(bool nullToAbsent) {
    return CommoditiesCompanion(
      id: Value(id),
      name: Value(name),
      urduName: urduName == null && nullToAbsent
          ? const Value.absent()
          : Value(urduName),
      sku: sku == null && nullToAbsent ? const Value.absent() : Value(sku),
      defaultGramsPerMun: Value(defaultGramsPerMun),
      defaultGramsPerBori: Value(defaultGramsPerBori),
      defaultTareGramsPerBori: Value(defaultTareGramsPerBori),
      defaultCommissionBps: Value(defaultCommissionBps),
      defaultRatePerMunPaisa: Value(defaultRatePerMunPaisa),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Commodity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Commodity(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      urduName: serializer.fromJson<String?>(json['urduName']),
      sku: serializer.fromJson<String?>(json['sku']),
      defaultGramsPerMun: serializer.fromJson<int>(json['defaultGramsPerMun']),
      defaultGramsPerBori: serializer.fromJson<int>(
        json['defaultGramsPerBori'],
      ),
      defaultTareGramsPerBori: serializer.fromJson<int>(
        json['defaultTareGramsPerBori'],
      ),
      defaultCommissionBps: serializer.fromJson<int>(
        json['defaultCommissionBps'],
      ),
      defaultRatePerMunPaisa: serializer.fromJson<int>(
        json['defaultRatePerMunPaisa'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'urduName': serializer.toJson<String?>(urduName),
      'sku': serializer.toJson<String?>(sku),
      'defaultGramsPerMun': serializer.toJson<int>(defaultGramsPerMun),
      'defaultGramsPerBori': serializer.toJson<int>(defaultGramsPerBori),
      'defaultTareGramsPerBori': serializer.toJson<int>(
        defaultTareGramsPerBori,
      ),
      'defaultCommissionBps': serializer.toJson<int>(defaultCommissionBps),
      'defaultRatePerMunPaisa': serializer.toJson<int>(defaultRatePerMunPaisa),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Commodity copyWith({
    String? id,
    String? name,
    Value<String?> urduName = const Value.absent(),
    Value<String?> sku = const Value.absent(),
    int? defaultGramsPerMun,
    int? defaultGramsPerBori,
    int? defaultTareGramsPerBori,
    int? defaultCommissionBps,
    int? defaultRatePerMunPaisa,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Commodity(
    id: id ?? this.id,
    name: name ?? this.name,
    urduName: urduName.present ? urduName.value : this.urduName,
    sku: sku.present ? sku.value : this.sku,
    defaultGramsPerMun: defaultGramsPerMun ?? this.defaultGramsPerMun,
    defaultGramsPerBori: defaultGramsPerBori ?? this.defaultGramsPerBori,
    defaultTareGramsPerBori:
        defaultTareGramsPerBori ?? this.defaultTareGramsPerBori,
    defaultCommissionBps: defaultCommissionBps ?? this.defaultCommissionBps,
    defaultRatePerMunPaisa:
        defaultRatePerMunPaisa ?? this.defaultRatePerMunPaisa,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Commodity copyWithCompanion(CommoditiesCompanion data) {
    return Commodity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      urduName: data.urduName.present ? data.urduName.value : this.urduName,
      sku: data.sku.present ? data.sku.value : this.sku,
      defaultGramsPerMun: data.defaultGramsPerMun.present
          ? data.defaultGramsPerMun.value
          : this.defaultGramsPerMun,
      defaultGramsPerBori: data.defaultGramsPerBori.present
          ? data.defaultGramsPerBori.value
          : this.defaultGramsPerBori,
      defaultTareGramsPerBori: data.defaultTareGramsPerBori.present
          ? data.defaultTareGramsPerBori.value
          : this.defaultTareGramsPerBori,
      defaultCommissionBps: data.defaultCommissionBps.present
          ? data.defaultCommissionBps.value
          : this.defaultCommissionBps,
      defaultRatePerMunPaisa: data.defaultRatePerMunPaisa.present
          ? data.defaultRatePerMunPaisa.value
          : this.defaultRatePerMunPaisa,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Commodity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('urduName: $urduName, ')
          ..write('sku: $sku, ')
          ..write('defaultGramsPerMun: $defaultGramsPerMun, ')
          ..write('defaultGramsPerBori: $defaultGramsPerBori, ')
          ..write('defaultTareGramsPerBori: $defaultTareGramsPerBori, ')
          ..write('defaultCommissionBps: $defaultCommissionBps, ')
          ..write('defaultRatePerMunPaisa: $defaultRatePerMunPaisa, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    urduName,
    sku,
    defaultGramsPerMun,
    defaultGramsPerBori,
    defaultTareGramsPerBori,
    defaultCommissionBps,
    defaultRatePerMunPaisa,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Commodity &&
          other.id == this.id &&
          other.name == this.name &&
          other.urduName == this.urduName &&
          other.sku == this.sku &&
          other.defaultGramsPerMun == this.defaultGramsPerMun &&
          other.defaultGramsPerBori == this.defaultGramsPerBori &&
          other.defaultTareGramsPerBori == this.defaultTareGramsPerBori &&
          other.defaultCommissionBps == this.defaultCommissionBps &&
          other.defaultRatePerMunPaisa == this.defaultRatePerMunPaisa &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CommoditiesCompanion extends UpdateCompanion<Commodity> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> urduName;
  final Value<String?> sku;
  final Value<int> defaultGramsPerMun;
  final Value<int> defaultGramsPerBori;
  final Value<int> defaultTareGramsPerBori;
  final Value<int> defaultCommissionBps;
  final Value<int> defaultRatePerMunPaisa;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CommoditiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.urduName = const Value.absent(),
    this.sku = const Value.absent(),
    this.defaultGramsPerMun = const Value.absent(),
    this.defaultGramsPerBori = const Value.absent(),
    this.defaultTareGramsPerBori = const Value.absent(),
    this.defaultCommissionBps = const Value.absent(),
    this.defaultRatePerMunPaisa = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CommoditiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.urduName = const Value.absent(),
    this.sku = const Value.absent(),
    this.defaultGramsPerMun = const Value.absent(),
    this.defaultGramsPerBori = const Value.absent(),
    this.defaultTareGramsPerBori = const Value.absent(),
    this.defaultCommissionBps = const Value.absent(),
    this.defaultRatePerMunPaisa = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Commodity> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? urduName,
    Expression<String>? sku,
    Expression<int>? defaultGramsPerMun,
    Expression<int>? defaultGramsPerBori,
    Expression<int>? defaultTareGramsPerBori,
    Expression<int>? defaultCommissionBps,
    Expression<int>? defaultRatePerMunPaisa,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (urduName != null) 'urdu_name': urduName,
      if (sku != null) 'sku': sku,
      if (defaultGramsPerMun != null)
        'default_grams_per_mun': defaultGramsPerMun,
      if (defaultGramsPerBori != null)
        'default_grams_per_bori': defaultGramsPerBori,
      if (defaultTareGramsPerBori != null)
        'default_tare_grams_per_bori': defaultTareGramsPerBori,
      if (defaultCommissionBps != null)
        'default_commission_bps': defaultCommissionBps,
      if (defaultRatePerMunPaisa != null)
        'default_rate_per_mun_paisa': defaultRatePerMunPaisa,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CommoditiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? urduName,
    Value<String?>? sku,
    Value<int>? defaultGramsPerMun,
    Value<int>? defaultGramsPerBori,
    Value<int>? defaultTareGramsPerBori,
    Value<int>? defaultCommissionBps,
    Value<int>? defaultRatePerMunPaisa,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CommoditiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      urduName: urduName ?? this.urduName,
      sku: sku ?? this.sku,
      defaultGramsPerMun: defaultGramsPerMun ?? this.defaultGramsPerMun,
      defaultGramsPerBori: defaultGramsPerBori ?? this.defaultGramsPerBori,
      defaultTareGramsPerBori:
          defaultTareGramsPerBori ?? this.defaultTareGramsPerBori,
      defaultCommissionBps: defaultCommissionBps ?? this.defaultCommissionBps,
      defaultRatePerMunPaisa:
          defaultRatePerMunPaisa ?? this.defaultRatePerMunPaisa,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (urduName.present) {
      map['urdu_name'] = Variable<String>(urduName.value);
    }
    if (sku.present) {
      map['sku'] = Variable<String>(sku.value);
    }
    if (defaultGramsPerMun.present) {
      map['default_grams_per_mun'] = Variable<int>(defaultGramsPerMun.value);
    }
    if (defaultGramsPerBori.present) {
      map['default_grams_per_bori'] = Variable<int>(defaultGramsPerBori.value);
    }
    if (defaultTareGramsPerBori.present) {
      map['default_tare_grams_per_bori'] = Variable<int>(
        defaultTareGramsPerBori.value,
      );
    }
    if (defaultCommissionBps.present) {
      map['default_commission_bps'] = Variable<int>(defaultCommissionBps.value);
    }
    if (defaultRatePerMunPaisa.present) {
      map['default_rate_per_mun_paisa'] = Variable<int>(
        defaultRatePerMunPaisa.value,
      );
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CommoditiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('urduName: $urduName, ')
          ..write('sku: $sku, ')
          ..write('defaultGramsPerMun: $defaultGramsPerMun, ')
          ..write('defaultGramsPerBori: $defaultGramsPerBori, ')
          ..write('defaultTareGramsPerBori: $defaultTareGramsPerBori, ')
          ..write('defaultCommissionBps: $defaultCommissionBps, ')
          ..write('defaultRatePerMunPaisa: $defaultRatePerMunPaisa, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductPackingsTable extends ProductPackings
    with TableInfo<$ProductPackingsTable, ProductPacking> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductPackingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _commodityIdMeta = const VerificationMeta(
    'commodityId',
  );
  @override
  late final GeneratedColumn<String> commodityId = GeneratedColumn<String>(
    'commodity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitNameMeta = const VerificationMeta(
    'unitName',
  );
  @override
  late final GeneratedColumn<String> unitName = GeneratedColumn<String>(
    'unit_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urduUnitNameMeta = const VerificationMeta(
    'urduUnitName',
  );
  @override
  late final GeneratedColumn<String> urduUnitName = GeneratedColumn<String>(
    'urdu_unit_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitCodeMeta = const VerificationMeta(
    'unitCode',
  );
  @override
  late final GeneratedColumn<String> unitCode = GeneratedColumn<String>(
    'unit_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('custom'),
  );
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tareGramsMeta = const VerificationMeta(
    'tareGrams',
  );
  @override
  late final GeneratedColumn<int> tareGrams = GeneratedColumn<int>(
    'tare_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ratePaisaMeta = const VerificationMeta(
    'ratePaisa',
  );
  @override
  late final GeneratedColumn<int> ratePaisa = GeneratedColumn<int>(
    'rate_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    commodityId,
    unitName,
    urduUnitName,
    unitCode,
    weightGrams,
    tareGrams,
    ratePaisa,
    isDefault,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_packings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductPacking> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('commodity_id')) {
      context.handle(
        _commodityIdMeta,
        commodityId.isAcceptableOrUnknown(
          data['commodity_id']!,
          _commodityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commodityIdMeta);
    }
    if (data.containsKey('unit_name')) {
      context.handle(
        _unitNameMeta,
        unitName.isAcceptableOrUnknown(data['unit_name']!, _unitNameMeta),
      );
    } else if (isInserting) {
      context.missing(_unitNameMeta);
    }
    if (data.containsKey('urdu_unit_name')) {
      context.handle(
        _urduUnitNameMeta,
        urduUnitName.isAcceptableOrUnknown(
          data['urdu_unit_name']!,
          _urduUnitNameMeta,
        ),
      );
    }
    if (data.containsKey('unit_code')) {
      context.handle(
        _unitCodeMeta,
        unitCode.isAcceptableOrUnknown(data['unit_code']!, _unitCodeMeta),
      );
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightGramsMeta);
    }
    if (data.containsKey('tare_grams')) {
      context.handle(
        _tareGramsMeta,
        tareGrams.isAcceptableOrUnknown(data['tare_grams']!, _tareGramsMeta),
      );
    }
    if (data.containsKey('rate_paisa')) {
      context.handle(
        _ratePaisaMeta,
        ratePaisa.isAcceptableOrUnknown(data['rate_paisa']!, _ratePaisaMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductPacking map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductPacking(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      commodityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commodity_id'],
      )!,
      unitName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_name'],
      )!,
      urduUnitName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}urdu_unit_name'],
      ),
      unitCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_code'],
      )!,
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      )!,
      tareGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tare_grams'],
      )!,
      ratePaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_paisa'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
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
  $ProductPackingsTable createAlias(String alias) {
    return $ProductPackingsTable(attachedDatabase, alias);
  }
}

class ProductPacking extends DataClass implements Insertable<ProductPacking> {
  final String id;
  final String commodityId;
  final String unitName;
  final String? urduUnitName;

  /// `'bori'`, `'katta'`, `'mun'`, `'kg'`, or `'custom'`.
  final String unitCode;

  /// Weight of one unit in integer grams (e.g. `100000` for 100kg Bori).
  final int weightGrams;

  /// Empty bag tare weight per unit in integer grams.
  final int tareGrams;

  /// Default rate per packing unit in integer paisa (`0` = derive from Mun).
  final int ratePaisa;
  final bool isDefault;
  final int sortOrder;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ProductPacking({
    required this.id,
    required this.commodityId,
    required this.unitName,
    this.urduUnitName,
    required this.unitCode,
    required this.weightGrams,
    required this.tareGrams,
    required this.ratePaisa,
    required this.isDefault,
    required this.sortOrder,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['commodity_id'] = Variable<String>(commodityId);
    map['unit_name'] = Variable<String>(unitName);
    if (!nullToAbsent || urduUnitName != null) {
      map['urdu_unit_name'] = Variable<String>(urduUnitName);
    }
    map['unit_code'] = Variable<String>(unitCode);
    map['weight_grams'] = Variable<int>(weightGrams);
    map['tare_grams'] = Variable<int>(tareGrams);
    map['rate_paisa'] = Variable<int>(ratePaisa);
    map['is_default'] = Variable<bool>(isDefault);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProductPackingsCompanion toCompanion(bool nullToAbsent) {
    return ProductPackingsCompanion(
      id: Value(id),
      commodityId: Value(commodityId),
      unitName: Value(unitName),
      urduUnitName: urduUnitName == null && nullToAbsent
          ? const Value.absent()
          : Value(urduUnitName),
      unitCode: Value(unitCode),
      weightGrams: Value(weightGrams),
      tareGrams: Value(tareGrams),
      ratePaisa: Value(ratePaisa),
      isDefault: Value(isDefault),
      sortOrder: Value(sortOrder),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductPacking.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductPacking(
      id: serializer.fromJson<String>(json['id']),
      commodityId: serializer.fromJson<String>(json['commodityId']),
      unitName: serializer.fromJson<String>(json['unitName']),
      urduUnitName: serializer.fromJson<String?>(json['urduUnitName']),
      unitCode: serializer.fromJson<String>(json['unitCode']),
      weightGrams: serializer.fromJson<int>(json['weightGrams']),
      tareGrams: serializer.fromJson<int>(json['tareGrams']),
      ratePaisa: serializer.fromJson<int>(json['ratePaisa']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'commodityId': serializer.toJson<String>(commodityId),
      'unitName': serializer.toJson<String>(unitName),
      'urduUnitName': serializer.toJson<String?>(urduUnitName),
      'unitCode': serializer.toJson<String>(unitCode),
      'weightGrams': serializer.toJson<int>(weightGrams),
      'tareGrams': serializer.toJson<int>(tareGrams),
      'ratePaisa': serializer.toJson<int>(ratePaisa),
      'isDefault': serializer.toJson<bool>(isDefault),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProductPacking copyWith({
    String? id,
    String? commodityId,
    String? unitName,
    Value<String?> urduUnitName = const Value.absent(),
    String? unitCode,
    int? weightGrams,
    int? tareGrams,
    int? ratePaisa,
    bool? isDefault,
    int? sortOrder,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ProductPacking(
    id: id ?? this.id,
    commodityId: commodityId ?? this.commodityId,
    unitName: unitName ?? this.unitName,
    urduUnitName: urduUnitName.present ? urduUnitName.value : this.urduUnitName,
    unitCode: unitCode ?? this.unitCode,
    weightGrams: weightGrams ?? this.weightGrams,
    tareGrams: tareGrams ?? this.tareGrams,
    ratePaisa: ratePaisa ?? this.ratePaisa,
    isDefault: isDefault ?? this.isDefault,
    sortOrder: sortOrder ?? this.sortOrder,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductPacking copyWithCompanion(ProductPackingsCompanion data) {
    return ProductPacking(
      id: data.id.present ? data.id.value : this.id,
      commodityId: data.commodityId.present
          ? data.commodityId.value
          : this.commodityId,
      unitName: data.unitName.present ? data.unitName.value : this.unitName,
      urduUnitName: data.urduUnitName.present
          ? data.urduUnitName.value
          : this.urduUnitName,
      unitCode: data.unitCode.present ? data.unitCode.value : this.unitCode,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      tareGrams: data.tareGrams.present ? data.tareGrams.value : this.tareGrams,
      ratePaisa: data.ratePaisa.present ? data.ratePaisa.value : this.ratePaisa,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductPacking(')
          ..write('id: $id, ')
          ..write('commodityId: $commodityId, ')
          ..write('unitName: $unitName, ')
          ..write('urduUnitName: $urduUnitName, ')
          ..write('unitCode: $unitCode, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('tareGrams: $tareGrams, ')
          ..write('ratePaisa: $ratePaisa, ')
          ..write('isDefault: $isDefault, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    commodityId,
    unitName,
    urduUnitName,
    unitCode,
    weightGrams,
    tareGrams,
    ratePaisa,
    isDefault,
    sortOrder,
    isActive,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductPacking &&
          other.id == this.id &&
          other.commodityId == this.commodityId &&
          other.unitName == this.unitName &&
          other.urduUnitName == this.urduUnitName &&
          other.unitCode == this.unitCode &&
          other.weightGrams == this.weightGrams &&
          other.tareGrams == this.tareGrams &&
          other.ratePaisa == this.ratePaisa &&
          other.isDefault == this.isDefault &&
          other.sortOrder == this.sortOrder &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductPackingsCompanion extends UpdateCompanion<ProductPacking> {
  final Value<String> id;
  final Value<String> commodityId;
  final Value<String> unitName;
  final Value<String?> urduUnitName;
  final Value<String> unitCode;
  final Value<int> weightGrams;
  final Value<int> tareGrams;
  final Value<int> ratePaisa;
  final Value<bool> isDefault;
  final Value<int> sortOrder;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProductPackingsCompanion({
    this.id = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.unitName = const Value.absent(),
    this.urduUnitName = const Value.absent(),
    this.unitCode = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.tareGrams = const Value.absent(),
    this.ratePaisa = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductPackingsCompanion.insert({
    this.id = const Value.absent(),
    required String commodityId,
    required String unitName,
    this.urduUnitName = const Value.absent(),
    this.unitCode = const Value.absent(),
    required int weightGrams,
    this.tareGrams = const Value.absent(),
    this.ratePaisa = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : commodityId = Value(commodityId),
       unitName = Value(unitName),
       weightGrams = Value(weightGrams);
  static Insertable<ProductPacking> custom({
    Expression<String>? id,
    Expression<String>? commodityId,
    Expression<String>? unitName,
    Expression<String>? urduUnitName,
    Expression<String>? unitCode,
    Expression<int>? weightGrams,
    Expression<int>? tareGrams,
    Expression<int>? ratePaisa,
    Expression<bool>? isDefault,
    Expression<int>? sortOrder,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (commodityId != null) 'commodity_id': commodityId,
      if (unitName != null) 'unit_name': unitName,
      if (urduUnitName != null) 'urdu_unit_name': urduUnitName,
      if (unitCode != null) 'unit_code': unitCode,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (tareGrams != null) 'tare_grams': tareGrams,
      if (ratePaisa != null) 'rate_paisa': ratePaisa,
      if (isDefault != null) 'is_default': isDefault,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductPackingsCompanion copyWith({
    Value<String>? id,
    Value<String>? commodityId,
    Value<String>? unitName,
    Value<String?>? urduUnitName,
    Value<String>? unitCode,
    Value<int>? weightGrams,
    Value<int>? tareGrams,
    Value<int>? ratePaisa,
    Value<bool>? isDefault,
    Value<int>? sortOrder,
    Value<bool>? isActive,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProductPackingsCompanion(
      id: id ?? this.id,
      commodityId: commodityId ?? this.commodityId,
      unitName: unitName ?? this.unitName,
      urduUnitName: urduUnitName ?? this.urduUnitName,
      unitCode: unitCode ?? this.unitCode,
      weightGrams: weightGrams ?? this.weightGrams,
      tareGrams: tareGrams ?? this.tareGrams,
      ratePaisa: ratePaisa ?? this.ratePaisa,
      isDefault: isDefault ?? this.isDefault,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (commodityId.present) {
      map['commodity_id'] = Variable<String>(commodityId.value);
    }
    if (unitName.present) {
      map['unit_name'] = Variable<String>(unitName.value);
    }
    if (urduUnitName.present) {
      map['urdu_unit_name'] = Variable<String>(urduUnitName.value);
    }
    if (unitCode.present) {
      map['unit_code'] = Variable<String>(unitCode.value);
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
    }
    if (tareGrams.present) {
      map['tare_grams'] = Variable<int>(tareGrams.value);
    }
    if (ratePaisa.present) {
      map['rate_paisa'] = Variable<int>(ratePaisa.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductPackingsCompanion(')
          ..write('id: $id, ')
          ..write('commodityId: $commodityId, ')
          ..write('unitName: $unitName, ')
          ..write('urduUnitName: $urduUnitName, ')
          ..write('unitCode: $unitCode, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('tareGrams: $tareGrams, ')
          ..write('ratePaisa: $ratePaisa, ')
          ..write('isDefault: $isDefault, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VouchersTable extends Vouchers with TableInfo<$VouchersTable, Voucher> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VouchersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _voucherNumberMeta = const VerificationMeta(
    'voucherNumber',
  );
  @override
  late final GeneratedColumn<String> voucherNumber = GeneratedColumn<String>(
    'voucher_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _voucherTypeMeta = const VerificationMeta(
    'voucherType',
  );
  @override
  late final GeneratedColumn<String> voucherType = GeneratedColumn<String>(
    'voucher_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtotalPaisaMeta = const VerificationMeta(
    'subtotalPaisa',
  );
  @override
  late final GeneratedColumn<int> subtotalPaisa = GeneratedColumn<int>(
    'subtotal_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _commissionPaisaMeta = const VerificationMeta(
    'commissionPaisa',
  );
  @override
  late final GeneratedColumn<int> commissionPaisa = GeneratedColumn<int>(
    'commission_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expensesPaisaMeta = const VerificationMeta(
    'expensesPaisa',
  );
  @override
  late final GeneratedColumn<int> expensesPaisa = GeneratedColumn<int>(
    'expenses_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountPaisaMeta = const VerificationMeta(
    'discountPaisa',
  );
  @override
  late final GeneratedColumn<int> discountPaisa = GeneratedColumn<int>(
    'discount_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalPaisaMeta = const VerificationMeta(
    'totalPaisa',
  );
  @override
  late final GeneratedColumn<int> totalPaisa = GeneratedColumn<int>(
    'total_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paidPaisaMeta = const VerificationMeta(
    'paidPaisa',
  );
  @override
  late final GeneratedColumn<int> paidPaisa = GeneratedColumn<int>(
    'paid_paisa',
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
    defaultValue: const Constant('posted'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voucherDateMeta = const VerificationMeta(
    'voucherDate',
  );
  @override
  late final GeneratedColumn<DateTime> voucherDate = GeneratedColumn<DateTime>(
    'voucher_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voucherNumber,
    voucherType,
    partyId,
    godownId,
    subtotalPaisa,
    commissionPaisa,
    expensesPaisa,
    discountPaisa,
    totalPaisa,
    paidPaisa,
    status,
    notes,
    voucherDate,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vouchers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Voucher> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('voucher_number')) {
      context.handle(
        _voucherNumberMeta,
        voucherNumber.isAcceptableOrUnknown(
          data['voucher_number']!,
          _voucherNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_voucherNumberMeta);
    }
    if (data.containsKey('voucher_type')) {
      context.handle(
        _voucherTypeMeta,
        voucherType.isAcceptableOrUnknown(
          data['voucher_type']!,
          _voucherTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_voucherTypeMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    }
    if (data.containsKey('subtotal_paisa')) {
      context.handle(
        _subtotalPaisaMeta,
        subtotalPaisa.isAcceptableOrUnknown(
          data['subtotal_paisa']!,
          _subtotalPaisaMeta,
        ),
      );
    }
    if (data.containsKey('commission_paisa')) {
      context.handle(
        _commissionPaisaMeta,
        commissionPaisa.isAcceptableOrUnknown(
          data['commission_paisa']!,
          _commissionPaisaMeta,
        ),
      );
    }
    if (data.containsKey('expenses_paisa')) {
      context.handle(
        _expensesPaisaMeta,
        expensesPaisa.isAcceptableOrUnknown(
          data['expenses_paisa']!,
          _expensesPaisaMeta,
        ),
      );
    }
    if (data.containsKey('discount_paisa')) {
      context.handle(
        _discountPaisaMeta,
        discountPaisa.isAcceptableOrUnknown(
          data['discount_paisa']!,
          _discountPaisaMeta,
        ),
      );
    }
    if (data.containsKey('total_paisa')) {
      context.handle(
        _totalPaisaMeta,
        totalPaisa.isAcceptableOrUnknown(data['total_paisa']!, _totalPaisaMeta),
      );
    }
    if (data.containsKey('paid_paisa')) {
      context.handle(
        _paidPaisaMeta,
        paidPaisa.isAcceptableOrUnknown(data['paid_paisa']!, _paidPaisaMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('voucher_date')) {
      context.handle(
        _voucherDateMeta,
        voucherDate.isAcceptableOrUnknown(
          data['voucher_date']!,
          _voucherDateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Voucher map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Voucher(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      voucherNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_number'],
      )!,
      voucherType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_type'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      )!,
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      ),
      subtotalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_paisa'],
      )!,
      commissionPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commission_paisa'],
      )!,
      expensesPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expenses_paisa'],
      )!,
      discountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_paisa'],
      )!,
      totalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_paisa'],
      )!,
      paidPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_paisa'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      voucherDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}voucher_date'],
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
  $VouchersTable createAlias(String alias) {
    return $VouchersTable(attachedDatabase, alias);
  }
}

class Voucher extends DataClass implements Insertable<Voucher> {
  final String id;
  final String voucherNumber;

  /// `'sale'`, `'purchase'`, `'cash_receipt'`, `'cash_payment'`,
  /// `'sale_return'`, `'purchase_return'`, or `'journal'`.
  final String voucherType;
  final String partyId;
  final String? godownId;
  final int subtotalPaisa;
  final int commissionPaisa;
  final int expensesPaisa;
  final int discountPaisa;
  final int totalPaisa;
  final int paidPaisa;

  /// `'draft'`, `'posted'`, or `'void'`.
  final String status;
  final String? notes;
  final DateTime voucherDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Voucher({
    required this.id,
    required this.voucherNumber,
    required this.voucherType,
    required this.partyId,
    this.godownId,
    required this.subtotalPaisa,
    required this.commissionPaisa,
    required this.expensesPaisa,
    required this.discountPaisa,
    required this.totalPaisa,
    required this.paidPaisa,
    required this.status,
    this.notes,
    required this.voucherDate,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['voucher_number'] = Variable<String>(voucherNumber);
    map['voucher_type'] = Variable<String>(voucherType);
    map['party_id'] = Variable<String>(partyId);
    if (!nullToAbsent || godownId != null) {
      map['godown_id'] = Variable<String>(godownId);
    }
    map['subtotal_paisa'] = Variable<int>(subtotalPaisa);
    map['commission_paisa'] = Variable<int>(commissionPaisa);
    map['expenses_paisa'] = Variable<int>(expensesPaisa);
    map['discount_paisa'] = Variable<int>(discountPaisa);
    map['total_paisa'] = Variable<int>(totalPaisa);
    map['paid_paisa'] = Variable<int>(paidPaisa);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['voucher_date'] = Variable<DateTime>(voucherDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VouchersCompanion toCompanion(bool nullToAbsent) {
    return VouchersCompanion(
      id: Value(id),
      voucherNumber: Value(voucherNumber),
      voucherType: Value(voucherType),
      partyId: Value(partyId),
      godownId: godownId == null && nullToAbsent
          ? const Value.absent()
          : Value(godownId),
      subtotalPaisa: Value(subtotalPaisa),
      commissionPaisa: Value(commissionPaisa),
      expensesPaisa: Value(expensesPaisa),
      discountPaisa: Value(discountPaisa),
      totalPaisa: Value(totalPaisa),
      paidPaisa: Value(paidPaisa),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      voucherDate: Value(voucherDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Voucher.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Voucher(
      id: serializer.fromJson<String>(json['id']),
      voucherNumber: serializer.fromJson<String>(json['voucherNumber']),
      voucherType: serializer.fromJson<String>(json['voucherType']),
      partyId: serializer.fromJson<String>(json['partyId']),
      godownId: serializer.fromJson<String?>(json['godownId']),
      subtotalPaisa: serializer.fromJson<int>(json['subtotalPaisa']),
      commissionPaisa: serializer.fromJson<int>(json['commissionPaisa']),
      expensesPaisa: serializer.fromJson<int>(json['expensesPaisa']),
      discountPaisa: serializer.fromJson<int>(json['discountPaisa']),
      totalPaisa: serializer.fromJson<int>(json['totalPaisa']),
      paidPaisa: serializer.fromJson<int>(json['paidPaisa']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      voucherDate: serializer.fromJson<DateTime>(json['voucherDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'voucherNumber': serializer.toJson<String>(voucherNumber),
      'voucherType': serializer.toJson<String>(voucherType),
      'partyId': serializer.toJson<String>(partyId),
      'godownId': serializer.toJson<String?>(godownId),
      'subtotalPaisa': serializer.toJson<int>(subtotalPaisa),
      'commissionPaisa': serializer.toJson<int>(commissionPaisa),
      'expensesPaisa': serializer.toJson<int>(expensesPaisa),
      'discountPaisa': serializer.toJson<int>(discountPaisa),
      'totalPaisa': serializer.toJson<int>(totalPaisa),
      'paidPaisa': serializer.toJson<int>(paidPaisa),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'voucherDate': serializer.toJson<DateTime>(voucherDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Voucher copyWith({
    String? id,
    String? voucherNumber,
    String? voucherType,
    String? partyId,
    Value<String?> godownId = const Value.absent(),
    int? subtotalPaisa,
    int? commissionPaisa,
    int? expensesPaisa,
    int? discountPaisa,
    int? totalPaisa,
    int? paidPaisa,
    String? status,
    Value<String?> notes = const Value.absent(),
    DateTime? voucherDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Voucher(
    id: id ?? this.id,
    voucherNumber: voucherNumber ?? this.voucherNumber,
    voucherType: voucherType ?? this.voucherType,
    partyId: partyId ?? this.partyId,
    godownId: godownId.present ? godownId.value : this.godownId,
    subtotalPaisa: subtotalPaisa ?? this.subtotalPaisa,
    commissionPaisa: commissionPaisa ?? this.commissionPaisa,
    expensesPaisa: expensesPaisa ?? this.expensesPaisa,
    discountPaisa: discountPaisa ?? this.discountPaisa,
    totalPaisa: totalPaisa ?? this.totalPaisa,
    paidPaisa: paidPaisa ?? this.paidPaisa,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    voucherDate: voucherDate ?? this.voucherDate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Voucher copyWithCompanion(VouchersCompanion data) {
    return Voucher(
      id: data.id.present ? data.id.value : this.id,
      voucherNumber: data.voucherNumber.present
          ? data.voucherNumber.value
          : this.voucherNumber,
      voucherType: data.voucherType.present
          ? data.voucherType.value
          : this.voucherType,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      subtotalPaisa: data.subtotalPaisa.present
          ? data.subtotalPaisa.value
          : this.subtotalPaisa,
      commissionPaisa: data.commissionPaisa.present
          ? data.commissionPaisa.value
          : this.commissionPaisa,
      expensesPaisa: data.expensesPaisa.present
          ? data.expensesPaisa.value
          : this.expensesPaisa,
      discountPaisa: data.discountPaisa.present
          ? data.discountPaisa.value
          : this.discountPaisa,
      totalPaisa: data.totalPaisa.present
          ? data.totalPaisa.value
          : this.totalPaisa,
      paidPaisa: data.paidPaisa.present ? data.paidPaisa.value : this.paidPaisa,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      voucherDate: data.voucherDate.present
          ? data.voucherDate.value
          : this.voucherDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Voucher(')
          ..write('id: $id, ')
          ..write('voucherNumber: $voucherNumber, ')
          ..write('voucherType: $voucherType, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('subtotalPaisa: $subtotalPaisa, ')
          ..write('commissionPaisa: $commissionPaisa, ')
          ..write('expensesPaisa: $expensesPaisa, ')
          ..write('discountPaisa: $discountPaisa, ')
          ..write('totalPaisa: $totalPaisa, ')
          ..write('paidPaisa: $paidPaisa, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('voucherDate: $voucherDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voucherNumber,
    voucherType,
    partyId,
    godownId,
    subtotalPaisa,
    commissionPaisa,
    expensesPaisa,
    discountPaisa,
    totalPaisa,
    paidPaisa,
    status,
    notes,
    voucherDate,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Voucher &&
          other.id == this.id &&
          other.voucherNumber == this.voucherNumber &&
          other.voucherType == this.voucherType &&
          other.partyId == this.partyId &&
          other.godownId == this.godownId &&
          other.subtotalPaisa == this.subtotalPaisa &&
          other.commissionPaisa == this.commissionPaisa &&
          other.expensesPaisa == this.expensesPaisa &&
          other.discountPaisa == this.discountPaisa &&
          other.totalPaisa == this.totalPaisa &&
          other.paidPaisa == this.paidPaisa &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.voucherDate == this.voucherDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class VouchersCompanion extends UpdateCompanion<Voucher> {
  final Value<String> id;
  final Value<String> voucherNumber;
  final Value<String> voucherType;
  final Value<String> partyId;
  final Value<String?> godownId;
  final Value<int> subtotalPaisa;
  final Value<int> commissionPaisa;
  final Value<int> expensesPaisa;
  final Value<int> discountPaisa;
  final Value<int> totalPaisa;
  final Value<int> paidPaisa;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> voucherDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VouchersCompanion({
    this.id = const Value.absent(),
    this.voucherNumber = const Value.absent(),
    this.voucherType = const Value.absent(),
    this.partyId = const Value.absent(),
    this.godownId = const Value.absent(),
    this.subtotalPaisa = const Value.absent(),
    this.commissionPaisa = const Value.absent(),
    this.expensesPaisa = const Value.absent(),
    this.discountPaisa = const Value.absent(),
    this.totalPaisa = const Value.absent(),
    this.paidPaisa = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.voucherDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VouchersCompanion.insert({
    this.id = const Value.absent(),
    required String voucherNumber,
    required String voucherType,
    required String partyId,
    this.godownId = const Value.absent(),
    this.subtotalPaisa = const Value.absent(),
    this.commissionPaisa = const Value.absent(),
    this.expensesPaisa = const Value.absent(),
    this.discountPaisa = const Value.absent(),
    this.totalPaisa = const Value.absent(),
    this.paidPaisa = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.voucherDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : voucherNumber = Value(voucherNumber),
       voucherType = Value(voucherType),
       partyId = Value(partyId);
  static Insertable<Voucher> custom({
    Expression<String>? id,
    Expression<String>? voucherNumber,
    Expression<String>? voucherType,
    Expression<String>? partyId,
    Expression<String>? godownId,
    Expression<int>? subtotalPaisa,
    Expression<int>? commissionPaisa,
    Expression<int>? expensesPaisa,
    Expression<int>? discountPaisa,
    Expression<int>? totalPaisa,
    Expression<int>? paidPaisa,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? voucherDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voucherNumber != null) 'voucher_number': voucherNumber,
      if (voucherType != null) 'voucher_type': voucherType,
      if (partyId != null) 'party_id': partyId,
      if (godownId != null) 'godown_id': godownId,
      if (subtotalPaisa != null) 'subtotal_paisa': subtotalPaisa,
      if (commissionPaisa != null) 'commission_paisa': commissionPaisa,
      if (expensesPaisa != null) 'expenses_paisa': expensesPaisa,
      if (discountPaisa != null) 'discount_paisa': discountPaisa,
      if (totalPaisa != null) 'total_paisa': totalPaisa,
      if (paidPaisa != null) 'paid_paisa': paidPaisa,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (voucherDate != null) 'voucher_date': voucherDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VouchersCompanion copyWith({
    Value<String>? id,
    Value<String>? voucherNumber,
    Value<String>? voucherType,
    Value<String>? partyId,
    Value<String?>? godownId,
    Value<int>? subtotalPaisa,
    Value<int>? commissionPaisa,
    Value<int>? expensesPaisa,
    Value<int>? discountPaisa,
    Value<int>? totalPaisa,
    Value<int>? paidPaisa,
    Value<String>? status,
    Value<String?>? notes,
    Value<DateTime>? voucherDate,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VouchersCompanion(
      id: id ?? this.id,
      voucherNumber: voucherNumber ?? this.voucherNumber,
      voucherType: voucherType ?? this.voucherType,
      partyId: partyId ?? this.partyId,
      godownId: godownId ?? this.godownId,
      subtotalPaisa: subtotalPaisa ?? this.subtotalPaisa,
      commissionPaisa: commissionPaisa ?? this.commissionPaisa,
      expensesPaisa: expensesPaisa ?? this.expensesPaisa,
      discountPaisa: discountPaisa ?? this.discountPaisa,
      totalPaisa: totalPaisa ?? this.totalPaisa,
      paidPaisa: paidPaisa ?? this.paidPaisa,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      voucherDate: voucherDate ?? this.voucherDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (voucherNumber.present) {
      map['voucher_number'] = Variable<String>(voucherNumber.value);
    }
    if (voucherType.present) {
      map['voucher_type'] = Variable<String>(voucherType.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (subtotalPaisa.present) {
      map['subtotal_paisa'] = Variable<int>(subtotalPaisa.value);
    }
    if (commissionPaisa.present) {
      map['commission_paisa'] = Variable<int>(commissionPaisa.value);
    }
    if (expensesPaisa.present) {
      map['expenses_paisa'] = Variable<int>(expensesPaisa.value);
    }
    if (discountPaisa.present) {
      map['discount_paisa'] = Variable<int>(discountPaisa.value);
    }
    if (totalPaisa.present) {
      map['total_paisa'] = Variable<int>(totalPaisa.value);
    }
    if (paidPaisa.present) {
      map['paid_paisa'] = Variable<int>(paidPaisa.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (voucherDate.present) {
      map['voucher_date'] = Variable<DateTime>(voucherDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VouchersCompanion(')
          ..write('id: $id, ')
          ..write('voucherNumber: $voucherNumber, ')
          ..write('voucherType: $voucherType, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('subtotalPaisa: $subtotalPaisa, ')
          ..write('commissionPaisa: $commissionPaisa, ')
          ..write('expensesPaisa: $expensesPaisa, ')
          ..write('discountPaisa: $discountPaisa, ')
          ..write('totalPaisa: $totalPaisa, ')
          ..write('paidPaisa: $paidPaisa, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('voucherDate: $voucherDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoucherItemsTable extends VoucherItems
    with TableInfo<$VoucherItemsTable, VoucherItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoucherItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _voucherIdMeta = const VerificationMeta(
    'voucherId',
  );
  @override
  late final GeneratedColumn<String> voucherId = GeneratedColumn<String>(
    'voucher_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commodityIdMeta = const VerificationMeta(
    'commodityId',
  );
  @override
  late final GeneratedColumn<String> commodityId = GeneratedColumn<String>(
    'commodity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boriCountMeta = const VerificationMeta(
    'boriCount',
  );
  @override
  late final GeneratedColumn<int> boriCount = GeneratedColumn<int>(
    'bori_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _gramsPerBoriMeta = const VerificationMeta(
    'gramsPerBori',
  );
  @override
  late final GeneratedColumn<int> gramsPerBori = GeneratedColumn<int>(
    'grams_per_bori',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(MandiMath.defaultGramsPerBori),
  );
  static const VerificationMeta _grossWeightGramsMeta = const VerificationMeta(
    'grossWeightGrams',
  );
  @override
  late final GeneratedColumn<int> grossWeightGrams = GeneratedColumn<int>(
    'gross_weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tareGramsMeta = const VerificationMeta(
    'tareGrams',
  );
  @override
  late final GeneratedColumn<int> tareGrams = GeneratedColumn<int>(
    'tare_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netWeightGramsMeta = const VerificationMeta(
    'netWeightGrams',
  );
  @override
  late final GeneratedColumn<int> netWeightGrams = GeneratedColumn<int>(
    'net_weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratePerMunPaisaMeta = const VerificationMeta(
    'ratePerMunPaisa',
  );
  @override
  late final GeneratedColumn<int> ratePerMunPaisa = GeneratedColumn<int>(
    'rate_per_mun_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsPerMunMeta = const VerificationMeta(
    'gramsPerMun',
  );
  @override
  late final GeneratedColumn<int> gramsPerMun = GeneratedColumn<int>(
    'grams_per_mun',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(MandiMath.defaultGramsPerMun),
  );
  static const VerificationMeta _lineTotalPaisaMeta = const VerificationMeta(
    'lineTotalPaisa',
  );
  @override
  late final GeneratedColumn<int> lineTotalPaisa = GeneratedColumn<int>(
    'line_total_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    voucherId,
    commodityId,
    godownId,
    boriCount,
    gramsPerBori,
    grossWeightGrams,
    tareGrams,
    netWeightGrams,
    ratePerMunPaisa,
    gramsPerMun,
    lineTotalPaisa,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voucher_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoucherItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('voucher_id')) {
      context.handle(
        _voucherIdMeta,
        voucherId.isAcceptableOrUnknown(data['voucher_id']!, _voucherIdMeta),
      );
    } else if (isInserting) {
      context.missing(_voucherIdMeta);
    }
    if (data.containsKey('commodity_id')) {
      context.handle(
        _commodityIdMeta,
        commodityId.isAcceptableOrUnknown(
          data['commodity_id']!,
          _commodityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commodityIdMeta);
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    }
    if (data.containsKey('bori_count')) {
      context.handle(
        _boriCountMeta,
        boriCount.isAcceptableOrUnknown(data['bori_count']!, _boriCountMeta),
      );
    }
    if (data.containsKey('grams_per_bori')) {
      context.handle(
        _gramsPerBoriMeta,
        gramsPerBori.isAcceptableOrUnknown(
          data['grams_per_bori']!,
          _gramsPerBoriMeta,
        ),
      );
    }
    if (data.containsKey('gross_weight_grams')) {
      context.handle(
        _grossWeightGramsMeta,
        grossWeightGrams.isAcceptableOrUnknown(
          data['gross_weight_grams']!,
          _grossWeightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossWeightGramsMeta);
    }
    if (data.containsKey('tare_grams')) {
      context.handle(
        _tareGramsMeta,
        tareGrams.isAcceptableOrUnknown(data['tare_grams']!, _tareGramsMeta),
      );
    }
    if (data.containsKey('net_weight_grams')) {
      context.handle(
        _netWeightGramsMeta,
        netWeightGrams.isAcceptableOrUnknown(
          data['net_weight_grams']!,
          _netWeightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netWeightGramsMeta);
    }
    if (data.containsKey('rate_per_mun_paisa')) {
      context.handle(
        _ratePerMunPaisaMeta,
        ratePerMunPaisa.isAcceptableOrUnknown(
          data['rate_per_mun_paisa']!,
          _ratePerMunPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_ratePerMunPaisaMeta);
    }
    if (data.containsKey('grams_per_mun')) {
      context.handle(
        _gramsPerMunMeta,
        gramsPerMun.isAcceptableOrUnknown(
          data['grams_per_mun']!,
          _gramsPerMunMeta,
        ),
      );
    }
    if (data.containsKey('line_total_paisa')) {
      context.handle(
        _lineTotalPaisaMeta,
        lineTotalPaisa.isAcceptableOrUnknown(
          data['line_total_paisa']!,
          _lineTotalPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineTotalPaisaMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoucherItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoucherItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      voucherId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_id'],
      )!,
      commodityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commodity_id'],
      )!,
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      ),
      boriCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bori_count'],
      )!,
      gramsPerBori: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grams_per_bori'],
      )!,
      grossWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_weight_grams'],
      )!,
      tareGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tare_grams'],
      )!,
      netWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_weight_grams'],
      )!,
      ratePerMunPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_per_mun_paisa'],
      )!,
      gramsPerMun: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grams_per_mun'],
      )!,
      lineTotalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_total_paisa'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $VoucherItemsTable createAlias(String alias) {
    return $VoucherItemsTable(attachedDatabase, alias);
  }
}

class VoucherItem extends DataClass implements Insertable<VoucherItem> {
  final String id;
  final String voucherId;
  final String commodityId;
  final String? godownId;
  final int boriCount;
  final int gramsPerBori;
  final int grossWeightGrams;
  final int tareGrams;
  final int netWeightGrams;
  final int ratePerMunPaisa;
  final int gramsPerMun;
  final int lineTotalPaisa;
  final DateTime createdAt;
  const VoucherItem({
    required this.id,
    required this.voucherId,
    required this.commodityId,
    this.godownId,
    required this.boriCount,
    required this.gramsPerBori,
    required this.grossWeightGrams,
    required this.tareGrams,
    required this.netWeightGrams,
    required this.ratePerMunPaisa,
    required this.gramsPerMun,
    required this.lineTotalPaisa,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['voucher_id'] = Variable<String>(voucherId);
    map['commodity_id'] = Variable<String>(commodityId);
    if (!nullToAbsent || godownId != null) {
      map['godown_id'] = Variable<String>(godownId);
    }
    map['bori_count'] = Variable<int>(boriCount);
    map['grams_per_bori'] = Variable<int>(gramsPerBori);
    map['gross_weight_grams'] = Variable<int>(grossWeightGrams);
    map['tare_grams'] = Variable<int>(tareGrams);
    map['net_weight_grams'] = Variable<int>(netWeightGrams);
    map['rate_per_mun_paisa'] = Variable<int>(ratePerMunPaisa);
    map['grams_per_mun'] = Variable<int>(gramsPerMun);
    map['line_total_paisa'] = Variable<int>(lineTotalPaisa);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VoucherItemsCompanion toCompanion(bool nullToAbsent) {
    return VoucherItemsCompanion(
      id: Value(id),
      voucherId: Value(voucherId),
      commodityId: Value(commodityId),
      godownId: godownId == null && nullToAbsent
          ? const Value.absent()
          : Value(godownId),
      boriCount: Value(boriCount),
      gramsPerBori: Value(gramsPerBori),
      grossWeightGrams: Value(grossWeightGrams),
      tareGrams: Value(tareGrams),
      netWeightGrams: Value(netWeightGrams),
      ratePerMunPaisa: Value(ratePerMunPaisa),
      gramsPerMun: Value(gramsPerMun),
      lineTotalPaisa: Value(lineTotalPaisa),
      createdAt: Value(createdAt),
    );
  }

  factory VoucherItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoucherItem(
      id: serializer.fromJson<String>(json['id']),
      voucherId: serializer.fromJson<String>(json['voucherId']),
      commodityId: serializer.fromJson<String>(json['commodityId']),
      godownId: serializer.fromJson<String?>(json['godownId']),
      boriCount: serializer.fromJson<int>(json['boriCount']),
      gramsPerBori: serializer.fromJson<int>(json['gramsPerBori']),
      grossWeightGrams: serializer.fromJson<int>(json['grossWeightGrams']),
      tareGrams: serializer.fromJson<int>(json['tareGrams']),
      netWeightGrams: serializer.fromJson<int>(json['netWeightGrams']),
      ratePerMunPaisa: serializer.fromJson<int>(json['ratePerMunPaisa']),
      gramsPerMun: serializer.fromJson<int>(json['gramsPerMun']),
      lineTotalPaisa: serializer.fromJson<int>(json['lineTotalPaisa']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'voucherId': serializer.toJson<String>(voucherId),
      'commodityId': serializer.toJson<String>(commodityId),
      'godownId': serializer.toJson<String?>(godownId),
      'boriCount': serializer.toJson<int>(boriCount),
      'gramsPerBori': serializer.toJson<int>(gramsPerBori),
      'grossWeightGrams': serializer.toJson<int>(grossWeightGrams),
      'tareGrams': serializer.toJson<int>(tareGrams),
      'netWeightGrams': serializer.toJson<int>(netWeightGrams),
      'ratePerMunPaisa': serializer.toJson<int>(ratePerMunPaisa),
      'gramsPerMun': serializer.toJson<int>(gramsPerMun),
      'lineTotalPaisa': serializer.toJson<int>(lineTotalPaisa),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  VoucherItem copyWith({
    String? id,
    String? voucherId,
    String? commodityId,
    Value<String?> godownId = const Value.absent(),
    int? boriCount,
    int? gramsPerBori,
    int? grossWeightGrams,
    int? tareGrams,
    int? netWeightGrams,
    int? ratePerMunPaisa,
    int? gramsPerMun,
    int? lineTotalPaisa,
    DateTime? createdAt,
  }) => VoucherItem(
    id: id ?? this.id,
    voucherId: voucherId ?? this.voucherId,
    commodityId: commodityId ?? this.commodityId,
    godownId: godownId.present ? godownId.value : this.godownId,
    boriCount: boriCount ?? this.boriCount,
    gramsPerBori: gramsPerBori ?? this.gramsPerBori,
    grossWeightGrams: grossWeightGrams ?? this.grossWeightGrams,
    tareGrams: tareGrams ?? this.tareGrams,
    netWeightGrams: netWeightGrams ?? this.netWeightGrams,
    ratePerMunPaisa: ratePerMunPaisa ?? this.ratePerMunPaisa,
    gramsPerMun: gramsPerMun ?? this.gramsPerMun,
    lineTotalPaisa: lineTotalPaisa ?? this.lineTotalPaisa,
    createdAt: createdAt ?? this.createdAt,
  );
  VoucherItem copyWithCompanion(VoucherItemsCompanion data) {
    return VoucherItem(
      id: data.id.present ? data.id.value : this.id,
      voucherId: data.voucherId.present ? data.voucherId.value : this.voucherId,
      commodityId: data.commodityId.present
          ? data.commodityId.value
          : this.commodityId,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      boriCount: data.boriCount.present ? data.boriCount.value : this.boriCount,
      gramsPerBori: data.gramsPerBori.present
          ? data.gramsPerBori.value
          : this.gramsPerBori,
      grossWeightGrams: data.grossWeightGrams.present
          ? data.grossWeightGrams.value
          : this.grossWeightGrams,
      tareGrams: data.tareGrams.present ? data.tareGrams.value : this.tareGrams,
      netWeightGrams: data.netWeightGrams.present
          ? data.netWeightGrams.value
          : this.netWeightGrams,
      ratePerMunPaisa: data.ratePerMunPaisa.present
          ? data.ratePerMunPaisa.value
          : this.ratePerMunPaisa,
      gramsPerMun: data.gramsPerMun.present
          ? data.gramsPerMun.value
          : this.gramsPerMun,
      lineTotalPaisa: data.lineTotalPaisa.present
          ? data.lineTotalPaisa.value
          : this.lineTotalPaisa,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoucherItem(')
          ..write('id: $id, ')
          ..write('voucherId: $voucherId, ')
          ..write('commodityId: $commodityId, ')
          ..write('godownId: $godownId, ')
          ..write('boriCount: $boriCount, ')
          ..write('gramsPerBori: $gramsPerBori, ')
          ..write('grossWeightGrams: $grossWeightGrams, ')
          ..write('tareGrams: $tareGrams, ')
          ..write('netWeightGrams: $netWeightGrams, ')
          ..write('ratePerMunPaisa: $ratePerMunPaisa, ')
          ..write('gramsPerMun: $gramsPerMun, ')
          ..write('lineTotalPaisa: $lineTotalPaisa, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    voucherId,
    commodityId,
    godownId,
    boriCount,
    gramsPerBori,
    grossWeightGrams,
    tareGrams,
    netWeightGrams,
    ratePerMunPaisa,
    gramsPerMun,
    lineTotalPaisa,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoucherItem &&
          other.id == this.id &&
          other.voucherId == this.voucherId &&
          other.commodityId == this.commodityId &&
          other.godownId == this.godownId &&
          other.boriCount == this.boriCount &&
          other.gramsPerBori == this.gramsPerBori &&
          other.grossWeightGrams == this.grossWeightGrams &&
          other.tareGrams == this.tareGrams &&
          other.netWeightGrams == this.netWeightGrams &&
          other.ratePerMunPaisa == this.ratePerMunPaisa &&
          other.gramsPerMun == this.gramsPerMun &&
          other.lineTotalPaisa == this.lineTotalPaisa &&
          other.createdAt == this.createdAt);
}

class VoucherItemsCompanion extends UpdateCompanion<VoucherItem> {
  final Value<String> id;
  final Value<String> voucherId;
  final Value<String> commodityId;
  final Value<String?> godownId;
  final Value<int> boriCount;
  final Value<int> gramsPerBori;
  final Value<int> grossWeightGrams;
  final Value<int> tareGrams;
  final Value<int> netWeightGrams;
  final Value<int> ratePerMunPaisa;
  final Value<int> gramsPerMun;
  final Value<int> lineTotalPaisa;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const VoucherItemsCompanion({
    this.id = const Value.absent(),
    this.voucherId = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.godownId = const Value.absent(),
    this.boriCount = const Value.absent(),
    this.gramsPerBori = const Value.absent(),
    this.grossWeightGrams = const Value.absent(),
    this.tareGrams = const Value.absent(),
    this.netWeightGrams = const Value.absent(),
    this.ratePerMunPaisa = const Value.absent(),
    this.gramsPerMun = const Value.absent(),
    this.lineTotalPaisa = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoucherItemsCompanion.insert({
    this.id = const Value.absent(),
    required String voucherId,
    required String commodityId,
    this.godownId = const Value.absent(),
    this.boriCount = const Value.absent(),
    this.gramsPerBori = const Value.absent(),
    required int grossWeightGrams,
    this.tareGrams = const Value.absent(),
    required int netWeightGrams,
    required int ratePerMunPaisa,
    this.gramsPerMun = const Value.absent(),
    required int lineTotalPaisa,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : voucherId = Value(voucherId),
       commodityId = Value(commodityId),
       grossWeightGrams = Value(grossWeightGrams),
       netWeightGrams = Value(netWeightGrams),
       ratePerMunPaisa = Value(ratePerMunPaisa),
       lineTotalPaisa = Value(lineTotalPaisa);
  static Insertable<VoucherItem> custom({
    Expression<String>? id,
    Expression<String>? voucherId,
    Expression<String>? commodityId,
    Expression<String>? godownId,
    Expression<int>? boriCount,
    Expression<int>? gramsPerBori,
    Expression<int>? grossWeightGrams,
    Expression<int>? tareGrams,
    Expression<int>? netWeightGrams,
    Expression<int>? ratePerMunPaisa,
    Expression<int>? gramsPerMun,
    Expression<int>? lineTotalPaisa,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (voucherId != null) 'voucher_id': voucherId,
      if (commodityId != null) 'commodity_id': commodityId,
      if (godownId != null) 'godown_id': godownId,
      if (boriCount != null) 'bori_count': boriCount,
      if (gramsPerBori != null) 'grams_per_bori': gramsPerBori,
      if (grossWeightGrams != null) 'gross_weight_grams': grossWeightGrams,
      if (tareGrams != null) 'tare_grams': tareGrams,
      if (netWeightGrams != null) 'net_weight_grams': netWeightGrams,
      if (ratePerMunPaisa != null) 'rate_per_mun_paisa': ratePerMunPaisa,
      if (gramsPerMun != null) 'grams_per_mun': gramsPerMun,
      if (lineTotalPaisa != null) 'line_total_paisa': lineTotalPaisa,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoucherItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? voucherId,
    Value<String>? commodityId,
    Value<String?>? godownId,
    Value<int>? boriCount,
    Value<int>? gramsPerBori,
    Value<int>? grossWeightGrams,
    Value<int>? tareGrams,
    Value<int>? netWeightGrams,
    Value<int>? ratePerMunPaisa,
    Value<int>? gramsPerMun,
    Value<int>? lineTotalPaisa,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return VoucherItemsCompanion(
      id: id ?? this.id,
      voucherId: voucherId ?? this.voucherId,
      commodityId: commodityId ?? this.commodityId,
      godownId: godownId ?? this.godownId,
      boriCount: boriCount ?? this.boriCount,
      gramsPerBori: gramsPerBori ?? this.gramsPerBori,
      grossWeightGrams: grossWeightGrams ?? this.grossWeightGrams,
      tareGrams: tareGrams ?? this.tareGrams,
      netWeightGrams: netWeightGrams ?? this.netWeightGrams,
      ratePerMunPaisa: ratePerMunPaisa ?? this.ratePerMunPaisa,
      gramsPerMun: gramsPerMun ?? this.gramsPerMun,
      lineTotalPaisa: lineTotalPaisa ?? this.lineTotalPaisa,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (voucherId.present) {
      map['voucher_id'] = Variable<String>(voucherId.value);
    }
    if (commodityId.present) {
      map['commodity_id'] = Variable<String>(commodityId.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (boriCount.present) {
      map['bori_count'] = Variable<int>(boriCount.value);
    }
    if (gramsPerBori.present) {
      map['grams_per_bori'] = Variable<int>(gramsPerBori.value);
    }
    if (grossWeightGrams.present) {
      map['gross_weight_grams'] = Variable<int>(grossWeightGrams.value);
    }
    if (tareGrams.present) {
      map['tare_grams'] = Variable<int>(tareGrams.value);
    }
    if (netWeightGrams.present) {
      map['net_weight_grams'] = Variable<int>(netWeightGrams.value);
    }
    if (ratePerMunPaisa.present) {
      map['rate_per_mun_paisa'] = Variable<int>(ratePerMunPaisa.value);
    }
    if (gramsPerMun.present) {
      map['grams_per_mun'] = Variable<int>(gramsPerMun.value);
    }
    if (lineTotalPaisa.present) {
      map['line_total_paisa'] = Variable<int>(lineTotalPaisa.value);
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
    return (StringBuffer('VoucherItemsCompanion(')
          ..write('id: $id, ')
          ..write('voucherId: $voucherId, ')
          ..write('commodityId: $commodityId, ')
          ..write('godownId: $godownId, ')
          ..write('boriCount: $boriCount, ')
          ..write('gramsPerBori: $gramsPerBori, ')
          ..write('grossWeightGrams: $grossWeightGrams, ')
          ..write('tareGrams: $tareGrams, ')
          ..write('netWeightGrams: $netWeightGrams, ')
          ..write('ratePerMunPaisa: $ratePerMunPaisa, ')
          ..write('gramsPerMun: $gramsPerMun, ')
          ..write('lineTotalPaisa: $lineTotalPaisa, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockMovementsTable extends StockMovements
    with TableInfo<$StockMovementsTable, StockMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockMovementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commodityIdMeta = const VerificationMeta(
    'commodityId',
  );
  @override
  late final GeneratedColumn<String> commodityId = GeneratedColumn<String>(
    'commodity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voucherIdMeta = const VerificationMeta(
    'voucherId',
  );
  @override
  late final GeneratedColumn<String> voucherId = GeneratedColumn<String>(
    'voucher_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _movementTypeMeta = const VerificationMeta(
    'movementType',
  );
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boriDeltaMeta = const VerificationMeta(
    'boriDelta',
  );
  @override
  late final GeneratedColumn<int> boriDelta = GeneratedColumn<int>(
    'bori_delta',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _weightGramsDeltaMeta = const VerificationMeta(
    'weightGramsDelta',
  );
  @override
  late final GeneratedColumn<int> weightGramsDelta = GeneratedColumn<int>(
    'weight_grams_delta',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratePerMunPaisaMeta = const VerificationMeta(
    'ratePerMunPaisa',
  );
  @override
  late final GeneratedColumn<int> ratePerMunPaisa = GeneratedColumn<int>(
    'rate_per_mun_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    godownId,
    commodityId,
    partyId,
    voucherId,
    movementType,
    boriDelta,
    weightGramsDelta,
    ratePerMunPaisa,
    notes,
    occurredAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    } else if (isInserting) {
      context.missing(_godownIdMeta);
    }
    if (data.containsKey('commodity_id')) {
      context.handle(
        _commodityIdMeta,
        commodityId.isAcceptableOrUnknown(
          data['commodity_id']!,
          _commodityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commodityIdMeta);
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    }
    if (data.containsKey('voucher_id')) {
      context.handle(
        _voucherIdMeta,
        voucherId.isAcceptableOrUnknown(data['voucher_id']!, _voucherIdMeta),
      );
    }
    if (data.containsKey('movement_type')) {
      context.handle(
        _movementTypeMeta,
        movementType.isAcceptableOrUnknown(
          data['movement_type']!,
          _movementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
    }
    if (data.containsKey('bori_delta')) {
      context.handle(
        _boriDeltaMeta,
        boriDelta.isAcceptableOrUnknown(data['bori_delta']!, _boriDeltaMeta),
      );
    }
    if (data.containsKey('weight_grams_delta')) {
      context.handle(
        _weightGramsDeltaMeta,
        weightGramsDelta.isAcceptableOrUnknown(
          data['weight_grams_delta']!,
          _weightGramsDeltaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightGramsDeltaMeta);
    }
    if (data.containsKey('rate_per_mun_paisa')) {
      context.handle(
        _ratePerMunPaisaMeta,
        ratePerMunPaisa.isAcceptableOrUnknown(
          data['rate_per_mun_paisa']!,
          _ratePerMunPaisaMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      )!,
      commodityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commodity_id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      ),
      voucherId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_id'],
      ),
      movementType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_type'],
      )!,
      boriDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bori_delta'],
      )!,
      weightGramsDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams_delta'],
      )!,
      ratePerMunPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_per_mun_paisa'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $StockMovementsTable createAlias(String alias) {
    return $StockMovementsTable(attachedDatabase, alias);
  }
}

class StockMovement extends DataClass implements Insertable<StockMovement> {
  final String id;
  final String godownId;
  final String commodityId;
  final String? partyId;
  final String? voucherId;

  /// `'opening'`, `'purchase_in'`, `'sale_out'`, `'transfer_in'`,
  /// `'transfer_out'`, `'adjustment_in'`, or `'adjustment_out'`.
  final String movementType;

  /// Signed change in bag count (`+` inward, `-` outward).
  final int boriDelta;

  /// Signed change in net weight in grams (`+` inward, `-` outward).
  final int weightGramsDelta;

  /// Rate per Mun in paisa at the time of movement (for stock valuation).
  final int ratePerMunPaisa;
  final String? notes;
  final DateTime occurredAt;
  final DateTime createdAt;
  const StockMovement({
    required this.id,
    required this.godownId,
    required this.commodityId,
    this.partyId,
    this.voucherId,
    required this.movementType,
    required this.boriDelta,
    required this.weightGramsDelta,
    required this.ratePerMunPaisa,
    this.notes,
    required this.occurredAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['godown_id'] = Variable<String>(godownId);
    map['commodity_id'] = Variable<String>(commodityId);
    if (!nullToAbsent || partyId != null) {
      map['party_id'] = Variable<String>(partyId);
    }
    if (!nullToAbsent || voucherId != null) {
      map['voucher_id'] = Variable<String>(voucherId);
    }
    map['movement_type'] = Variable<String>(movementType);
    map['bori_delta'] = Variable<int>(boriDelta);
    map['weight_grams_delta'] = Variable<int>(weightGramsDelta);
    map['rate_per_mun_paisa'] = Variable<int>(ratePerMunPaisa);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StockMovementsCompanion toCompanion(bool nullToAbsent) {
    return StockMovementsCompanion(
      id: Value(id),
      godownId: Value(godownId),
      commodityId: Value(commodityId),
      partyId: partyId == null && nullToAbsent
          ? const Value.absent()
          : Value(partyId),
      voucherId: voucherId == null && nullToAbsent
          ? const Value.absent()
          : Value(voucherId),
      movementType: Value(movementType),
      boriDelta: Value(boriDelta),
      weightGramsDelta: Value(weightGramsDelta),
      ratePerMunPaisa: Value(ratePerMunPaisa),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      occurredAt: Value(occurredAt),
      createdAt: Value(createdAt),
    );
  }

  factory StockMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockMovement(
      id: serializer.fromJson<String>(json['id']),
      godownId: serializer.fromJson<String>(json['godownId']),
      commodityId: serializer.fromJson<String>(json['commodityId']),
      partyId: serializer.fromJson<String?>(json['partyId']),
      voucherId: serializer.fromJson<String?>(json['voucherId']),
      movementType: serializer.fromJson<String>(json['movementType']),
      boriDelta: serializer.fromJson<int>(json['boriDelta']),
      weightGramsDelta: serializer.fromJson<int>(json['weightGramsDelta']),
      ratePerMunPaisa: serializer.fromJson<int>(json['ratePerMunPaisa']),
      notes: serializer.fromJson<String?>(json['notes']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'godownId': serializer.toJson<String>(godownId),
      'commodityId': serializer.toJson<String>(commodityId),
      'partyId': serializer.toJson<String?>(partyId),
      'voucherId': serializer.toJson<String?>(voucherId),
      'movementType': serializer.toJson<String>(movementType),
      'boriDelta': serializer.toJson<int>(boriDelta),
      'weightGramsDelta': serializer.toJson<int>(weightGramsDelta),
      'ratePerMunPaisa': serializer.toJson<int>(ratePerMunPaisa),
      'notes': serializer.toJson<String?>(notes),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StockMovement copyWith({
    String? id,
    String? godownId,
    String? commodityId,
    Value<String?> partyId = const Value.absent(),
    Value<String?> voucherId = const Value.absent(),
    String? movementType,
    int? boriDelta,
    int? weightGramsDelta,
    int? ratePerMunPaisa,
    Value<String?> notes = const Value.absent(),
    DateTime? occurredAt,
    DateTime? createdAt,
  }) => StockMovement(
    id: id ?? this.id,
    godownId: godownId ?? this.godownId,
    commodityId: commodityId ?? this.commodityId,
    partyId: partyId.present ? partyId.value : this.partyId,
    voucherId: voucherId.present ? voucherId.value : this.voucherId,
    movementType: movementType ?? this.movementType,
    boriDelta: boriDelta ?? this.boriDelta,
    weightGramsDelta: weightGramsDelta ?? this.weightGramsDelta,
    ratePerMunPaisa: ratePerMunPaisa ?? this.ratePerMunPaisa,
    notes: notes.present ? notes.value : this.notes,
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt ?? this.createdAt,
  );
  StockMovement copyWithCompanion(StockMovementsCompanion data) {
    return StockMovement(
      id: data.id.present ? data.id.value : this.id,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      commodityId: data.commodityId.present
          ? data.commodityId.value
          : this.commodityId,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      voucherId: data.voucherId.present ? data.voucherId.value : this.voucherId,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      boriDelta: data.boriDelta.present ? data.boriDelta.value : this.boriDelta,
      weightGramsDelta: data.weightGramsDelta.present
          ? data.weightGramsDelta.value
          : this.weightGramsDelta,
      ratePerMunPaisa: data.ratePerMunPaisa.present
          ? data.ratePerMunPaisa.value
          : this.ratePerMunPaisa,
      notes: data.notes.present ? data.notes.value : this.notes,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockMovement(')
          ..write('id: $id, ')
          ..write('godownId: $godownId, ')
          ..write('commodityId: $commodityId, ')
          ..write('partyId: $partyId, ')
          ..write('voucherId: $voucherId, ')
          ..write('movementType: $movementType, ')
          ..write('boriDelta: $boriDelta, ')
          ..write('weightGramsDelta: $weightGramsDelta, ')
          ..write('ratePerMunPaisa: $ratePerMunPaisa, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    godownId,
    commodityId,
    partyId,
    voucherId,
    movementType,
    boriDelta,
    weightGramsDelta,
    ratePerMunPaisa,
    notes,
    occurredAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockMovement &&
          other.id == this.id &&
          other.godownId == this.godownId &&
          other.commodityId == this.commodityId &&
          other.partyId == this.partyId &&
          other.voucherId == this.voucherId &&
          other.movementType == this.movementType &&
          other.boriDelta == this.boriDelta &&
          other.weightGramsDelta == this.weightGramsDelta &&
          other.ratePerMunPaisa == this.ratePerMunPaisa &&
          other.notes == this.notes &&
          other.occurredAt == this.occurredAt &&
          other.createdAt == this.createdAt);
}

class StockMovementsCompanion extends UpdateCompanion<StockMovement> {
  final Value<String> id;
  final Value<String> godownId;
  final Value<String> commodityId;
  final Value<String?> partyId;
  final Value<String?> voucherId;
  final Value<String> movementType;
  final Value<int> boriDelta;
  final Value<int> weightGramsDelta;
  final Value<int> ratePerMunPaisa;
  final Value<String?> notes;
  final Value<DateTime> occurredAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const StockMovementsCompanion({
    this.id = const Value.absent(),
    this.godownId = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.partyId = const Value.absent(),
    this.voucherId = const Value.absent(),
    this.movementType = const Value.absent(),
    this.boriDelta = const Value.absent(),
    this.weightGramsDelta = const Value.absent(),
    this.ratePerMunPaisa = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockMovementsCompanion.insert({
    this.id = const Value.absent(),
    required String godownId,
    required String commodityId,
    this.partyId = const Value.absent(),
    this.voucherId = const Value.absent(),
    required String movementType,
    this.boriDelta = const Value.absent(),
    required int weightGramsDelta,
    this.ratePerMunPaisa = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : godownId = Value(godownId),
       commodityId = Value(commodityId),
       movementType = Value(movementType),
       weightGramsDelta = Value(weightGramsDelta);
  static Insertable<StockMovement> custom({
    Expression<String>? id,
    Expression<String>? godownId,
    Expression<String>? commodityId,
    Expression<String>? partyId,
    Expression<String>? voucherId,
    Expression<String>? movementType,
    Expression<int>? boriDelta,
    Expression<int>? weightGramsDelta,
    Expression<int>? ratePerMunPaisa,
    Expression<String>? notes,
    Expression<DateTime>? occurredAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (godownId != null) 'godown_id': godownId,
      if (commodityId != null) 'commodity_id': commodityId,
      if (partyId != null) 'party_id': partyId,
      if (voucherId != null) 'voucher_id': voucherId,
      if (movementType != null) 'movement_type': movementType,
      if (boriDelta != null) 'bori_delta': boriDelta,
      if (weightGramsDelta != null) 'weight_grams_delta': weightGramsDelta,
      if (ratePerMunPaisa != null) 'rate_per_mun_paisa': ratePerMunPaisa,
      if (notes != null) 'notes': notes,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockMovementsCompanion copyWith({
    Value<String>? id,
    Value<String>? godownId,
    Value<String>? commodityId,
    Value<String?>? partyId,
    Value<String?>? voucherId,
    Value<String>? movementType,
    Value<int>? boriDelta,
    Value<int>? weightGramsDelta,
    Value<int>? ratePerMunPaisa,
    Value<String?>? notes,
    Value<DateTime>? occurredAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return StockMovementsCompanion(
      id: id ?? this.id,
      godownId: godownId ?? this.godownId,
      commodityId: commodityId ?? this.commodityId,
      partyId: partyId ?? this.partyId,
      voucherId: voucherId ?? this.voucherId,
      movementType: movementType ?? this.movementType,
      boriDelta: boriDelta ?? this.boriDelta,
      weightGramsDelta: weightGramsDelta ?? this.weightGramsDelta,
      ratePerMunPaisa: ratePerMunPaisa ?? this.ratePerMunPaisa,
      notes: notes ?? this.notes,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (commodityId.present) {
      map['commodity_id'] = Variable<String>(commodityId.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (voucherId.present) {
      map['voucher_id'] = Variable<String>(voucherId.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (boriDelta.present) {
      map['bori_delta'] = Variable<int>(boriDelta.value);
    }
    if (weightGramsDelta.present) {
      map['weight_grams_delta'] = Variable<int>(weightGramsDelta.value);
    }
    if (ratePerMunPaisa.present) {
      map['rate_per_mun_paisa'] = Variable<int>(ratePerMunPaisa.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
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
    return (StringBuffer('StockMovementsCompanion(')
          ..write('id: $id, ')
          ..write('godownId: $godownId, ')
          ..write('commodityId: $commodityId, ')
          ..write('partyId: $partyId, ')
          ..write('voucherId: $voucherId, ')
          ..write('movementType: $movementType, ')
          ..write('boriDelta: $boriDelta, ')
          ..write('weightGramsDelta: $weightGramsDelta, ')
          ..write('ratePerMunPaisa: $ratePerMunPaisa, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LedgerEntriesTable extends LedgerEntries
    with TableInfo<$LedgerEntriesTable, LedgerEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LedgerEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _voucherIdMeta = const VerificationMeta(
    'voucherId',
  );
  @override
  late final GeneratedColumn<String> voucherId = GeneratedColumn<String>(
    'voucher_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _debitPaisaMeta = const VerificationMeta(
    'debitPaisa',
  );
  @override
  late final GeneratedColumn<int> debitPaisa = GeneratedColumn<int>(
    'debit_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditPaisaMeta = const VerificationMeta(
    'creditPaisa',
  );
  @override
  late final GeneratedColumn<int> creditPaisa = GeneratedColumn<int>(
    'credit_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryDateMeta = const VerificationMeta(
    'entryDate',
  );
  @override
  late final GeneratedColumn<DateTime> entryDate = GeneratedColumn<DateTime>(
    'entry_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    partyId,
    voucherId,
    entryType,
    debitPaisa,
    creditPaisa,
    paymentMethod,
    description,
    entryDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ledger_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LedgerEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('voucher_id')) {
      context.handle(
        _voucherIdMeta,
        voucherId.isAcceptableOrUnknown(data['voucher_id']!, _voucherIdMeta),
      );
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('debit_paisa')) {
      context.handle(
        _debitPaisaMeta,
        debitPaisa.isAcceptableOrUnknown(data['debit_paisa']!, _debitPaisaMeta),
      );
    }
    if (data.containsKey('credit_paisa')) {
      context.handle(
        _creditPaisaMeta,
        creditPaisa.isAcceptableOrUnknown(
          data['credit_paisa']!,
          _creditPaisaMeta,
        ),
      );
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('entry_date')) {
      context.handle(
        _entryDateMeta,
        entryDate.isAcceptableOrUnknown(data['entry_date']!, _entryDateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LedgerEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LedgerEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      )!,
      voucherId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_id'],
      ),
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      debitPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debit_paisa'],
      )!,
      creditPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_paisa'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      entryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}entry_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LedgerEntriesTable createAlias(String alias) {
    return $LedgerEntriesTable(attachedDatabase, alias);
  }
}

class LedgerEntry extends DataClass implements Insertable<LedgerEntry> {
  final String id;
  final String partyId;
  final String? voucherId;

  /// `'sale_debit'`, `'purchase_credit'`, `'receipt_credit'`,
  /// `'payment_debit'`, `'commission'`, or `'adjustment'`.
  final String entryType;

  /// Increases receivable / reduces payable (in integer paisa).
  final int debitPaisa;

  /// Reduces receivable / increases payable (in integer paisa).
  final int creditPaisa;
  final String? paymentMethod;
  final String? description;
  final DateTime entryDate;
  final DateTime createdAt;
  const LedgerEntry({
    required this.id,
    required this.partyId,
    this.voucherId,
    required this.entryType,
    required this.debitPaisa,
    required this.creditPaisa,
    this.paymentMethod,
    this.description,
    required this.entryDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['party_id'] = Variable<String>(partyId);
    if (!nullToAbsent || voucherId != null) {
      map['voucher_id'] = Variable<String>(voucherId);
    }
    map['entry_type'] = Variable<String>(entryType);
    map['debit_paisa'] = Variable<int>(debitPaisa);
    map['credit_paisa'] = Variable<int>(creditPaisa);
    if (!nullToAbsent || paymentMethod != null) {
      map['payment_method'] = Variable<String>(paymentMethod);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['entry_date'] = Variable<DateTime>(entryDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LedgerEntriesCompanion toCompanion(bool nullToAbsent) {
    return LedgerEntriesCompanion(
      id: Value(id),
      partyId: Value(partyId),
      voucherId: voucherId == null && nullToAbsent
          ? const Value.absent()
          : Value(voucherId),
      entryType: Value(entryType),
      debitPaisa: Value(debitPaisa),
      creditPaisa: Value(creditPaisa),
      paymentMethod: paymentMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethod),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      entryDate: Value(entryDate),
      createdAt: Value(createdAt),
    );
  }

  factory LedgerEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LedgerEntry(
      id: serializer.fromJson<String>(json['id']),
      partyId: serializer.fromJson<String>(json['partyId']),
      voucherId: serializer.fromJson<String?>(json['voucherId']),
      entryType: serializer.fromJson<String>(json['entryType']),
      debitPaisa: serializer.fromJson<int>(json['debitPaisa']),
      creditPaisa: serializer.fromJson<int>(json['creditPaisa']),
      paymentMethod: serializer.fromJson<String?>(json['paymentMethod']),
      description: serializer.fromJson<String?>(json['description']),
      entryDate: serializer.fromJson<DateTime>(json['entryDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'partyId': serializer.toJson<String>(partyId),
      'voucherId': serializer.toJson<String?>(voucherId),
      'entryType': serializer.toJson<String>(entryType),
      'debitPaisa': serializer.toJson<int>(debitPaisa),
      'creditPaisa': serializer.toJson<int>(creditPaisa),
      'paymentMethod': serializer.toJson<String?>(paymentMethod),
      'description': serializer.toJson<String?>(description),
      'entryDate': serializer.toJson<DateTime>(entryDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LedgerEntry copyWith({
    String? id,
    String? partyId,
    Value<String?> voucherId = const Value.absent(),
    String? entryType,
    int? debitPaisa,
    int? creditPaisa,
    Value<String?> paymentMethod = const Value.absent(),
    Value<String?> description = const Value.absent(),
    DateTime? entryDate,
    DateTime? createdAt,
  }) => LedgerEntry(
    id: id ?? this.id,
    partyId: partyId ?? this.partyId,
    voucherId: voucherId.present ? voucherId.value : this.voucherId,
    entryType: entryType ?? this.entryType,
    debitPaisa: debitPaisa ?? this.debitPaisa,
    creditPaisa: creditPaisa ?? this.creditPaisa,
    paymentMethod: paymentMethod.present
        ? paymentMethod.value
        : this.paymentMethod,
    description: description.present ? description.value : this.description,
    entryDate: entryDate ?? this.entryDate,
    createdAt: createdAt ?? this.createdAt,
  );
  LedgerEntry copyWithCompanion(LedgerEntriesCompanion data) {
    return LedgerEntry(
      id: data.id.present ? data.id.value : this.id,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      voucherId: data.voucherId.present ? data.voucherId.value : this.voucherId,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      debitPaisa: data.debitPaisa.present
          ? data.debitPaisa.value
          : this.debitPaisa,
      creditPaisa: data.creditPaisa.present
          ? data.creditPaisa.value
          : this.creditPaisa,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      description: data.description.present
          ? data.description.value
          : this.description,
      entryDate: data.entryDate.present ? data.entryDate.value : this.entryDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LedgerEntry(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('voucherId: $voucherId, ')
          ..write('entryType: $entryType, ')
          ..write('debitPaisa: $debitPaisa, ')
          ..write('creditPaisa: $creditPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('description: $description, ')
          ..write('entryDate: $entryDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    partyId,
    voucherId,
    entryType,
    debitPaisa,
    creditPaisa,
    paymentMethod,
    description,
    entryDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LedgerEntry &&
          other.id == this.id &&
          other.partyId == this.partyId &&
          other.voucherId == this.voucherId &&
          other.entryType == this.entryType &&
          other.debitPaisa == this.debitPaisa &&
          other.creditPaisa == this.creditPaisa &&
          other.paymentMethod == this.paymentMethod &&
          other.description == this.description &&
          other.entryDate == this.entryDate &&
          other.createdAt == this.createdAt);
}

class LedgerEntriesCompanion extends UpdateCompanion<LedgerEntry> {
  final Value<String> id;
  final Value<String> partyId;
  final Value<String?> voucherId;
  final Value<String> entryType;
  final Value<int> debitPaisa;
  final Value<int> creditPaisa;
  final Value<String?> paymentMethod;
  final Value<String?> description;
  final Value<DateTime> entryDate;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LedgerEntriesCompanion({
    this.id = const Value.absent(),
    this.partyId = const Value.absent(),
    this.voucherId = const Value.absent(),
    this.entryType = const Value.absent(),
    this.debitPaisa = const Value.absent(),
    this.creditPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.description = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LedgerEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String partyId,
    this.voucherId = const Value.absent(),
    required String entryType,
    this.debitPaisa = const Value.absent(),
    this.creditPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.description = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : partyId = Value(partyId),
       entryType = Value(entryType);
  static Insertable<LedgerEntry> custom({
    Expression<String>? id,
    Expression<String>? partyId,
    Expression<String>? voucherId,
    Expression<String>? entryType,
    Expression<int>? debitPaisa,
    Expression<int>? creditPaisa,
    Expression<String>? paymentMethod,
    Expression<String>? description,
    Expression<DateTime>? entryDate,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (partyId != null) 'party_id': partyId,
      if (voucherId != null) 'voucher_id': voucherId,
      if (entryType != null) 'entry_type': entryType,
      if (debitPaisa != null) 'debit_paisa': debitPaisa,
      if (creditPaisa != null) 'credit_paisa': creditPaisa,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (description != null) 'description': description,
      if (entryDate != null) 'entry_date': entryDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LedgerEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? partyId,
    Value<String?>? voucherId,
    Value<String>? entryType,
    Value<int>? debitPaisa,
    Value<int>? creditPaisa,
    Value<String?>? paymentMethod,
    Value<String?>? description,
    Value<DateTime>? entryDate,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LedgerEntriesCompanion(
      id: id ?? this.id,
      partyId: partyId ?? this.partyId,
      voucherId: voucherId ?? this.voucherId,
      entryType: entryType ?? this.entryType,
      debitPaisa: debitPaisa ?? this.debitPaisa,
      creditPaisa: creditPaisa ?? this.creditPaisa,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      description: description ?? this.description,
      entryDate: entryDate ?? this.entryDate,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (voucherId.present) {
      map['voucher_id'] = Variable<String>(voucherId.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (debitPaisa.present) {
      map['debit_paisa'] = Variable<int>(debitPaisa.value);
    }
    if (creditPaisa.present) {
      map['credit_paisa'] = Variable<int>(creditPaisa.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (entryDate.present) {
      map['entry_date'] = Variable<DateTime>(entryDate.value);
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
    return (StringBuffer('LedgerEntriesCompanion(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('voucherId: $voucherId, ')
          ..write('entryType: $entryType, ')
          ..write('debitPaisa: $debitPaisa, ')
          ..write('creditPaisa: $creditPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('description: $description, ')
          ..write('entryDate: $entryDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvoicesTable extends Invoices with TableInfo<$InvoicesTable, Invoice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _invoiceNumberMeta = const VerificationMeta(
    'invoiceNumber',
  );
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
    'invoice_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceModeMeta = const VerificationMeta(
    'invoiceMode',
  );
  @override
  late final GeneratedColumn<String> invoiceMode = GeneratedColumn<String>(
    'invoice_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('wholesale'),
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sale'),
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtotalPaisaMeta = const VerificationMeta(
    'subtotalPaisa',
  );
  @override
  late final GeneratedColumn<int> subtotalPaisa = GeneratedColumn<int>(
    'subtotal_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _arhatCommissionBpsMeta =
      const VerificationMeta('arhatCommissionBps');
  @override
  late final GeneratedColumn<int> arhatCommissionBps = GeneratedColumn<int>(
    'arhat_commission_bps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _arhatCommissionPaisaMeta =
      const VerificationMeta('arhatCommissionPaisa');
  @override
  late final GeneratedColumn<int> arhatCommissionPaisa = GeneratedColumn<int>(
    'arhat_commission_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _mazdooriPaisaMeta = const VerificationMeta(
    'mazdooriPaisa',
  );
  @override
  late final GeneratedColumn<int> mazdooriPaisa = GeneratedColumn<int>(
    'mazdoori_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _kirayaPaisaMeta = const VerificationMeta(
    'kirayaPaisa',
  );
  @override
  late final GeneratedColumn<int> kirayaPaisa = GeneratedColumn<int>(
    'kiraya_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountPaisaMeta = const VerificationMeta(
    'discountPaisa',
  );
  @override
  late final GeneratedColumn<int> discountPaisa = GeneratedColumn<int>(
    'discount_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netTotalPaisaMeta = const VerificationMeta(
    'netTotalPaisa',
  );
  @override
  late final GeneratedColumn<int> netTotalPaisa = GeneratedColumn<int>(
    'net_total_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paidPaisaMeta = const VerificationMeta(
    'paidPaisa',
  );
  @override
  late final GeneratedColumn<int> paidPaisa = GeneratedColumn<int>(
    'paid_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('posted'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _invoiceDateMeta = const VerificationMeta(
    'invoiceDate',
  );
  @override
  late final GeneratedColumn<DateTime> invoiceDate = GeneratedColumn<DateTime>(
    'invoice_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    invoiceNumber,
    invoiceMode,
    transactionType,
    partyId,
    godownId,
    subtotalPaisa,
    arhatCommissionBps,
    arhatCommissionPaisa,
    mazdooriPaisa,
    kirayaPaisa,
    discountPaisa,
    netTotalPaisa,
    paidPaisa,
    paymentMethod,
    status,
    notes,
    invoiceDate,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoices';
  @override
  VerificationContext validateIntegrity(
    Insertable<Invoice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
        _invoiceNumberMeta,
        invoiceNumber.isAcceptableOrUnknown(
          data['invoice_number']!,
          _invoiceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invoiceNumberMeta);
    }
    if (data.containsKey('invoice_mode')) {
      context.handle(
        _invoiceModeMeta,
        invoiceMode.isAcceptableOrUnknown(
          data['invoice_mode']!,
          _invoiceModeMeta,
        ),
      );
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    }
    if (data.containsKey('subtotal_paisa')) {
      context.handle(
        _subtotalPaisaMeta,
        subtotalPaisa.isAcceptableOrUnknown(
          data['subtotal_paisa']!,
          _subtotalPaisaMeta,
        ),
      );
    }
    if (data.containsKey('arhat_commission_bps')) {
      context.handle(
        _arhatCommissionBpsMeta,
        arhatCommissionBps.isAcceptableOrUnknown(
          data['arhat_commission_bps']!,
          _arhatCommissionBpsMeta,
        ),
      );
    }
    if (data.containsKey('arhat_commission_paisa')) {
      context.handle(
        _arhatCommissionPaisaMeta,
        arhatCommissionPaisa.isAcceptableOrUnknown(
          data['arhat_commission_paisa']!,
          _arhatCommissionPaisaMeta,
        ),
      );
    }
    if (data.containsKey('mazdoori_paisa')) {
      context.handle(
        _mazdooriPaisaMeta,
        mazdooriPaisa.isAcceptableOrUnknown(
          data['mazdoori_paisa']!,
          _mazdooriPaisaMeta,
        ),
      );
    }
    if (data.containsKey('kiraya_paisa')) {
      context.handle(
        _kirayaPaisaMeta,
        kirayaPaisa.isAcceptableOrUnknown(
          data['kiraya_paisa']!,
          _kirayaPaisaMeta,
        ),
      );
    }
    if (data.containsKey('discount_paisa')) {
      context.handle(
        _discountPaisaMeta,
        discountPaisa.isAcceptableOrUnknown(
          data['discount_paisa']!,
          _discountPaisaMeta,
        ),
      );
    }
    if (data.containsKey('net_total_paisa')) {
      context.handle(
        _netTotalPaisaMeta,
        netTotalPaisa.isAcceptableOrUnknown(
          data['net_total_paisa']!,
          _netTotalPaisaMeta,
        ),
      );
    }
    if (data.containsKey('paid_paisa')) {
      context.handle(
        _paidPaisaMeta,
        paidPaisa.isAcceptableOrUnknown(data['paid_paisa']!, _paidPaisaMeta),
      );
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('invoice_date')) {
      context.handle(
        _invoiceDateMeta,
        invoiceDate.isAcceptableOrUnknown(
          data['invoice_date']!,
          _invoiceDateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Invoice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Invoice(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      invoiceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_number'],
      )!,
      invoiceMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_mode'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      )!,
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      ),
      subtotalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_paisa'],
      )!,
      arhatCommissionBps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}arhat_commission_bps'],
      )!,
      arhatCommissionPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}arhat_commission_paisa'],
      )!,
      mazdooriPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mazdoori_paisa'],
      )!,
      kirayaPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kiraya_paisa'],
      )!,
      discountPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_paisa'],
      )!,
      netTotalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_total_paisa'],
      )!,
      paidPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_paisa'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      invoiceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}invoice_date'],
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
  $InvoicesTable createAlias(String alias) {
    return $InvoicesTable(attachedDatabase, alias);
  }
}

class Invoice extends DataClass implements Insertable<Invoice> {
  final String id;
  final String invoiceNumber;

  /// `'wholesale'` or `'retail'`.
  final String invoiceMode;

  /// `'sale'` or `'purchase'`.
  final String transactionType;
  final String partyId;
  final String? godownId;
  final int subtotalPaisa;
  final int arhatCommissionBps;
  final int arhatCommissionPaisa;
  final int mazdooriPaisa;
  final int kirayaPaisa;
  final int discountPaisa;
  final int netTotalPaisa;
  final int paidPaisa;
  final String paymentMethod;
  final String status;
  final String? notes;
  final DateTime invoiceDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.invoiceMode,
    required this.transactionType,
    required this.partyId,
    this.godownId,
    required this.subtotalPaisa,
    required this.arhatCommissionBps,
    required this.arhatCommissionPaisa,
    required this.mazdooriPaisa,
    required this.kirayaPaisa,
    required this.discountPaisa,
    required this.netTotalPaisa,
    required this.paidPaisa,
    required this.paymentMethod,
    required this.status,
    this.notes,
    required this.invoiceDate,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['invoice_number'] = Variable<String>(invoiceNumber);
    map['invoice_mode'] = Variable<String>(invoiceMode);
    map['transaction_type'] = Variable<String>(transactionType);
    map['party_id'] = Variable<String>(partyId);
    if (!nullToAbsent || godownId != null) {
      map['godown_id'] = Variable<String>(godownId);
    }
    map['subtotal_paisa'] = Variable<int>(subtotalPaisa);
    map['arhat_commission_bps'] = Variable<int>(arhatCommissionBps);
    map['arhat_commission_paisa'] = Variable<int>(arhatCommissionPaisa);
    map['mazdoori_paisa'] = Variable<int>(mazdooriPaisa);
    map['kiraya_paisa'] = Variable<int>(kirayaPaisa);
    map['discount_paisa'] = Variable<int>(discountPaisa);
    map['net_total_paisa'] = Variable<int>(netTotalPaisa);
    map['paid_paisa'] = Variable<int>(paidPaisa);
    map['payment_method'] = Variable<String>(paymentMethod);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['invoice_date'] = Variable<DateTime>(invoiceDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  InvoicesCompanion toCompanion(bool nullToAbsent) {
    return InvoicesCompanion(
      id: Value(id),
      invoiceNumber: Value(invoiceNumber),
      invoiceMode: Value(invoiceMode),
      transactionType: Value(transactionType),
      partyId: Value(partyId),
      godownId: godownId == null && nullToAbsent
          ? const Value.absent()
          : Value(godownId),
      subtotalPaisa: Value(subtotalPaisa),
      arhatCommissionBps: Value(arhatCommissionBps),
      arhatCommissionPaisa: Value(arhatCommissionPaisa),
      mazdooriPaisa: Value(mazdooriPaisa),
      kirayaPaisa: Value(kirayaPaisa),
      discountPaisa: Value(discountPaisa),
      netTotalPaisa: Value(netTotalPaisa),
      paidPaisa: Value(paidPaisa),
      paymentMethod: Value(paymentMethod),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      invoiceDate: Value(invoiceDate),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Invoice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Invoice(
      id: serializer.fromJson<String>(json['id']),
      invoiceNumber: serializer.fromJson<String>(json['invoiceNumber']),
      invoiceMode: serializer.fromJson<String>(json['invoiceMode']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      partyId: serializer.fromJson<String>(json['partyId']),
      godownId: serializer.fromJson<String?>(json['godownId']),
      subtotalPaisa: serializer.fromJson<int>(json['subtotalPaisa']),
      arhatCommissionBps: serializer.fromJson<int>(json['arhatCommissionBps']),
      arhatCommissionPaisa: serializer.fromJson<int>(
        json['arhatCommissionPaisa'],
      ),
      mazdooriPaisa: serializer.fromJson<int>(json['mazdooriPaisa']),
      kirayaPaisa: serializer.fromJson<int>(json['kirayaPaisa']),
      discountPaisa: serializer.fromJson<int>(json['discountPaisa']),
      netTotalPaisa: serializer.fromJson<int>(json['netTotalPaisa']),
      paidPaisa: serializer.fromJson<int>(json['paidPaisa']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      invoiceDate: serializer.fromJson<DateTime>(json['invoiceDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'invoiceNumber': serializer.toJson<String>(invoiceNumber),
      'invoiceMode': serializer.toJson<String>(invoiceMode),
      'transactionType': serializer.toJson<String>(transactionType),
      'partyId': serializer.toJson<String>(partyId),
      'godownId': serializer.toJson<String?>(godownId),
      'subtotalPaisa': serializer.toJson<int>(subtotalPaisa),
      'arhatCommissionBps': serializer.toJson<int>(arhatCommissionBps),
      'arhatCommissionPaisa': serializer.toJson<int>(arhatCommissionPaisa),
      'mazdooriPaisa': serializer.toJson<int>(mazdooriPaisa),
      'kirayaPaisa': serializer.toJson<int>(kirayaPaisa),
      'discountPaisa': serializer.toJson<int>(discountPaisa),
      'netTotalPaisa': serializer.toJson<int>(netTotalPaisa),
      'paidPaisa': serializer.toJson<int>(paidPaisa),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'invoiceDate': serializer.toJson<DateTime>(invoiceDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Invoice copyWith({
    String? id,
    String? invoiceNumber,
    String? invoiceMode,
    String? transactionType,
    String? partyId,
    Value<String?> godownId = const Value.absent(),
    int? subtotalPaisa,
    int? arhatCommissionBps,
    int? arhatCommissionPaisa,
    int? mazdooriPaisa,
    int? kirayaPaisa,
    int? discountPaisa,
    int? netTotalPaisa,
    int? paidPaisa,
    String? paymentMethod,
    String? status,
    Value<String?> notes = const Value.absent(),
    DateTime? invoiceDate,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Invoice(
    id: id ?? this.id,
    invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    invoiceMode: invoiceMode ?? this.invoiceMode,
    transactionType: transactionType ?? this.transactionType,
    partyId: partyId ?? this.partyId,
    godownId: godownId.present ? godownId.value : this.godownId,
    subtotalPaisa: subtotalPaisa ?? this.subtotalPaisa,
    arhatCommissionBps: arhatCommissionBps ?? this.arhatCommissionBps,
    arhatCommissionPaisa: arhatCommissionPaisa ?? this.arhatCommissionPaisa,
    mazdooriPaisa: mazdooriPaisa ?? this.mazdooriPaisa,
    kirayaPaisa: kirayaPaisa ?? this.kirayaPaisa,
    discountPaisa: discountPaisa ?? this.discountPaisa,
    netTotalPaisa: netTotalPaisa ?? this.netTotalPaisa,
    paidPaisa: paidPaisa ?? this.paidPaisa,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    invoiceDate: invoiceDate ?? this.invoiceDate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Invoice copyWithCompanion(InvoicesCompanion data) {
    return Invoice(
      id: data.id.present ? data.id.value : this.id,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
      invoiceMode: data.invoiceMode.present
          ? data.invoiceMode.value
          : this.invoiceMode,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      subtotalPaisa: data.subtotalPaisa.present
          ? data.subtotalPaisa.value
          : this.subtotalPaisa,
      arhatCommissionBps: data.arhatCommissionBps.present
          ? data.arhatCommissionBps.value
          : this.arhatCommissionBps,
      arhatCommissionPaisa: data.arhatCommissionPaisa.present
          ? data.arhatCommissionPaisa.value
          : this.arhatCommissionPaisa,
      mazdooriPaisa: data.mazdooriPaisa.present
          ? data.mazdooriPaisa.value
          : this.mazdooriPaisa,
      kirayaPaisa: data.kirayaPaisa.present
          ? data.kirayaPaisa.value
          : this.kirayaPaisa,
      discountPaisa: data.discountPaisa.present
          ? data.discountPaisa.value
          : this.discountPaisa,
      netTotalPaisa: data.netTotalPaisa.present
          ? data.netTotalPaisa.value
          : this.netTotalPaisa,
      paidPaisa: data.paidPaisa.present ? data.paidPaisa.value : this.paidPaisa,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      invoiceDate: data.invoiceDate.present
          ? data.invoiceDate.value
          : this.invoiceDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Invoice(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('invoiceMode: $invoiceMode, ')
          ..write('transactionType: $transactionType, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('subtotalPaisa: $subtotalPaisa, ')
          ..write('arhatCommissionBps: $arhatCommissionBps, ')
          ..write('arhatCommissionPaisa: $arhatCommissionPaisa, ')
          ..write('mazdooriPaisa: $mazdooriPaisa, ')
          ..write('kirayaPaisa: $kirayaPaisa, ')
          ..write('discountPaisa: $discountPaisa, ')
          ..write('netTotalPaisa: $netTotalPaisa, ')
          ..write('paidPaisa: $paidPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('invoiceDate: $invoiceDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    invoiceNumber,
    invoiceMode,
    transactionType,
    partyId,
    godownId,
    subtotalPaisa,
    arhatCommissionBps,
    arhatCommissionPaisa,
    mazdooriPaisa,
    kirayaPaisa,
    discountPaisa,
    netTotalPaisa,
    paidPaisa,
    paymentMethod,
    status,
    notes,
    invoiceDate,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Invoice &&
          other.id == this.id &&
          other.invoiceNumber == this.invoiceNumber &&
          other.invoiceMode == this.invoiceMode &&
          other.transactionType == this.transactionType &&
          other.partyId == this.partyId &&
          other.godownId == this.godownId &&
          other.subtotalPaisa == this.subtotalPaisa &&
          other.arhatCommissionBps == this.arhatCommissionBps &&
          other.arhatCommissionPaisa == this.arhatCommissionPaisa &&
          other.mazdooriPaisa == this.mazdooriPaisa &&
          other.kirayaPaisa == this.kirayaPaisa &&
          other.discountPaisa == this.discountPaisa &&
          other.netTotalPaisa == this.netTotalPaisa &&
          other.paidPaisa == this.paidPaisa &&
          other.paymentMethod == this.paymentMethod &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.invoiceDate == this.invoiceDate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InvoicesCompanion extends UpdateCompanion<Invoice> {
  final Value<String> id;
  final Value<String> invoiceNumber;
  final Value<String> invoiceMode;
  final Value<String> transactionType;
  final Value<String> partyId;
  final Value<String?> godownId;
  final Value<int> subtotalPaisa;
  final Value<int> arhatCommissionBps;
  final Value<int> arhatCommissionPaisa;
  final Value<int> mazdooriPaisa;
  final Value<int> kirayaPaisa;
  final Value<int> discountPaisa;
  final Value<int> netTotalPaisa;
  final Value<int> paidPaisa;
  final Value<String> paymentMethod;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime> invoiceDate;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const InvoicesCompanion({
    this.id = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
    this.invoiceMode = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.partyId = const Value.absent(),
    this.godownId = const Value.absent(),
    this.subtotalPaisa = const Value.absent(),
    this.arhatCommissionBps = const Value.absent(),
    this.arhatCommissionPaisa = const Value.absent(),
    this.mazdooriPaisa = const Value.absent(),
    this.kirayaPaisa = const Value.absent(),
    this.discountPaisa = const Value.absent(),
    this.netTotalPaisa = const Value.absent(),
    this.paidPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.invoiceDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvoicesCompanion.insert({
    this.id = const Value.absent(),
    required String invoiceNumber,
    this.invoiceMode = const Value.absent(),
    this.transactionType = const Value.absent(),
    required String partyId,
    this.godownId = const Value.absent(),
    this.subtotalPaisa = const Value.absent(),
    this.arhatCommissionBps = const Value.absent(),
    this.arhatCommissionPaisa = const Value.absent(),
    this.mazdooriPaisa = const Value.absent(),
    this.kirayaPaisa = const Value.absent(),
    this.discountPaisa = const Value.absent(),
    this.netTotalPaisa = const Value.absent(),
    this.paidPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.invoiceDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : invoiceNumber = Value(invoiceNumber),
       partyId = Value(partyId);
  static Insertable<Invoice> custom({
    Expression<String>? id,
    Expression<String>? invoiceNumber,
    Expression<String>? invoiceMode,
    Expression<String>? transactionType,
    Expression<String>? partyId,
    Expression<String>? godownId,
    Expression<int>? subtotalPaisa,
    Expression<int>? arhatCommissionBps,
    Expression<int>? arhatCommissionPaisa,
    Expression<int>? mazdooriPaisa,
    Expression<int>? kirayaPaisa,
    Expression<int>? discountPaisa,
    Expression<int>? netTotalPaisa,
    Expression<int>? paidPaisa,
    Expression<String>? paymentMethod,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? invoiceDate,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
      if (invoiceMode != null) 'invoice_mode': invoiceMode,
      if (transactionType != null) 'transaction_type': transactionType,
      if (partyId != null) 'party_id': partyId,
      if (godownId != null) 'godown_id': godownId,
      if (subtotalPaisa != null) 'subtotal_paisa': subtotalPaisa,
      if (arhatCommissionBps != null)
        'arhat_commission_bps': arhatCommissionBps,
      if (arhatCommissionPaisa != null)
        'arhat_commission_paisa': arhatCommissionPaisa,
      if (mazdooriPaisa != null) 'mazdoori_paisa': mazdooriPaisa,
      if (kirayaPaisa != null) 'kiraya_paisa': kirayaPaisa,
      if (discountPaisa != null) 'discount_paisa': discountPaisa,
      if (netTotalPaisa != null) 'net_total_paisa': netTotalPaisa,
      if (paidPaisa != null) 'paid_paisa': paidPaisa,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (invoiceDate != null) 'invoice_date': invoiceDate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvoicesCompanion copyWith({
    Value<String>? id,
    Value<String>? invoiceNumber,
    Value<String>? invoiceMode,
    Value<String>? transactionType,
    Value<String>? partyId,
    Value<String?>? godownId,
    Value<int>? subtotalPaisa,
    Value<int>? arhatCommissionBps,
    Value<int>? arhatCommissionPaisa,
    Value<int>? mazdooriPaisa,
    Value<int>? kirayaPaisa,
    Value<int>? discountPaisa,
    Value<int>? netTotalPaisa,
    Value<int>? paidPaisa,
    Value<String>? paymentMethod,
    Value<String>? status,
    Value<String?>? notes,
    Value<DateTime>? invoiceDate,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return InvoicesCompanion(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      invoiceMode: invoiceMode ?? this.invoiceMode,
      transactionType: transactionType ?? this.transactionType,
      partyId: partyId ?? this.partyId,
      godownId: godownId ?? this.godownId,
      subtotalPaisa: subtotalPaisa ?? this.subtotalPaisa,
      arhatCommissionBps: arhatCommissionBps ?? this.arhatCommissionBps,
      arhatCommissionPaisa: arhatCommissionPaisa ?? this.arhatCommissionPaisa,
      mazdooriPaisa: mazdooriPaisa ?? this.mazdooriPaisa,
      kirayaPaisa: kirayaPaisa ?? this.kirayaPaisa,
      discountPaisa: discountPaisa ?? this.discountPaisa,
      netTotalPaisa: netTotalPaisa ?? this.netTotalPaisa,
      paidPaisa: paidPaisa ?? this.paidPaisa,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    if (invoiceMode.present) {
      map['invoice_mode'] = Variable<String>(invoiceMode.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (subtotalPaisa.present) {
      map['subtotal_paisa'] = Variable<int>(subtotalPaisa.value);
    }
    if (arhatCommissionBps.present) {
      map['arhat_commission_bps'] = Variable<int>(arhatCommissionBps.value);
    }
    if (arhatCommissionPaisa.present) {
      map['arhat_commission_paisa'] = Variable<int>(arhatCommissionPaisa.value);
    }
    if (mazdooriPaisa.present) {
      map['mazdoori_paisa'] = Variable<int>(mazdooriPaisa.value);
    }
    if (kirayaPaisa.present) {
      map['kiraya_paisa'] = Variable<int>(kirayaPaisa.value);
    }
    if (discountPaisa.present) {
      map['discount_paisa'] = Variable<int>(discountPaisa.value);
    }
    if (netTotalPaisa.present) {
      map['net_total_paisa'] = Variable<int>(netTotalPaisa.value);
    }
    if (paidPaisa.present) {
      map['paid_paisa'] = Variable<int>(paidPaisa.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (invoiceDate.present) {
      map['invoice_date'] = Variable<DateTime>(invoiceDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoicesCompanion(')
          ..write('id: $id, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('invoiceMode: $invoiceMode, ')
          ..write('transactionType: $transactionType, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('subtotalPaisa: $subtotalPaisa, ')
          ..write('arhatCommissionBps: $arhatCommissionBps, ')
          ..write('arhatCommissionPaisa: $arhatCommissionPaisa, ')
          ..write('mazdooriPaisa: $mazdooriPaisa, ')
          ..write('kirayaPaisa: $kirayaPaisa, ')
          ..write('discountPaisa: $discountPaisa, ')
          ..write('netTotalPaisa: $netTotalPaisa, ')
          ..write('paidPaisa: $paidPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('invoiceDate: $invoiceDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvoiceItemsTable extends InvoiceItems
    with TableInfo<$InvoiceItemsTable, InvoiceItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoiceItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<String> invoiceId = GeneratedColumn<String>(
    'invoice_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commodityIdMeta = const VerificationMeta(
    'commodityId',
  );
  @override
  late final GeneratedColumn<String> commodityId = GeneratedColumn<String>(
    'commodity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _packingIdMeta = const VerificationMeta(
    'packingId',
  );
  @override
  late final GeneratedColumn<String> packingId = GeneratedColumn<String>(
    'packing_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitModeMeta = const VerificationMeta(
    'unitMode',
  );
  @override
  late final GeneratedColumn<String> unitMode = GeneratedColumn<String>(
    'unit_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('wholesale'),
  );
  static const VerificationMeta _unitLabelMeta = const VerificationMeta(
    'unitLabel',
  );
  @override
  late final GeneratedColumn<String> unitLabel = GeneratedColumn<String>(
    'unit_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _boriCountMeta = const VerificationMeta(
    'boriCount',
  );
  @override
  late final GeneratedColumn<int> boriCount = GeneratedColumn<int>(
    'bori_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _quantityMilliMeta = const VerificationMeta(
    'quantityMilli',
  );
  @override
  late final GeneratedColumn<int> quantityMilli = GeneratedColumn<int>(
    'quantity_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _grossWeightGramsMeta = const VerificationMeta(
    'grossWeightGrams',
  );
  @override
  late final GeneratedColumn<int> grossWeightGrams = GeneratedColumn<int>(
    'gross_weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kaatTareGramsMeta = const VerificationMeta(
    'kaatTareGrams',
  );
  @override
  late final GeneratedColumn<int> kaatTareGrams = GeneratedColumn<int>(
    'kaat_tare_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _netWeightGramsMeta = const VerificationMeta(
    'netWeightGrams',
  );
  @override
  late final GeneratedColumn<int> netWeightGrams = GeneratedColumn<int>(
    'net_weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratePaisaMeta = const VerificationMeta(
    'ratePaisa',
  );
  @override
  late final GeneratedColumn<int> ratePaisa = GeneratedColumn<int>(
    'rate_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateUnitGramsMeta = const VerificationMeta(
    'rateUnitGrams',
  );
  @override
  late final GeneratedColumn<int> rateUnitGrams = GeneratedColumn<int>(
    'rate_unit_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(MandiMath.defaultGramsPerMun),
  );
  static const VerificationMeta _lineTotalPaisaMeta = const VerificationMeta(
    'lineTotalPaisa',
  );
  @override
  late final GeneratedColumn<int> lineTotalPaisa = GeneratedColumn<int>(
    'line_total_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    invoiceId,
    commodityId,
    packingId,
    godownId,
    unitMode,
    unitLabel,
    boriCount,
    quantityMilli,
    grossWeightGrams,
    kaatTareGrams,
    netWeightGrams,
    ratePaisa,
    rateUnitGrams,
    lineTotalPaisa,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoice_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<InvoiceItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_invoiceIdMeta);
    }
    if (data.containsKey('commodity_id')) {
      context.handle(
        _commodityIdMeta,
        commodityId.isAcceptableOrUnknown(
          data['commodity_id']!,
          _commodityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_commodityIdMeta);
    }
    if (data.containsKey('packing_id')) {
      context.handle(
        _packingIdMeta,
        packingId.isAcceptableOrUnknown(data['packing_id']!, _packingIdMeta),
      );
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    } else if (isInserting) {
      context.missing(_godownIdMeta);
    }
    if (data.containsKey('unit_mode')) {
      context.handle(
        _unitModeMeta,
        unitMode.isAcceptableOrUnknown(data['unit_mode']!, _unitModeMeta),
      );
    }
    if (data.containsKey('unit_label')) {
      context.handle(
        _unitLabelMeta,
        unitLabel.isAcceptableOrUnknown(data['unit_label']!, _unitLabelMeta),
      );
    } else if (isInserting) {
      context.missing(_unitLabelMeta);
    }
    if (data.containsKey('bori_count')) {
      context.handle(
        _boriCountMeta,
        boriCount.isAcceptableOrUnknown(data['bori_count']!, _boriCountMeta),
      );
    }
    if (data.containsKey('quantity_milli')) {
      context.handle(
        _quantityMilliMeta,
        quantityMilli.isAcceptableOrUnknown(
          data['quantity_milli']!,
          _quantityMilliMeta,
        ),
      );
    }
    if (data.containsKey('gross_weight_grams')) {
      context.handle(
        _grossWeightGramsMeta,
        grossWeightGrams.isAcceptableOrUnknown(
          data['gross_weight_grams']!,
          _grossWeightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossWeightGramsMeta);
    }
    if (data.containsKey('kaat_tare_grams')) {
      context.handle(
        _kaatTareGramsMeta,
        kaatTareGrams.isAcceptableOrUnknown(
          data['kaat_tare_grams']!,
          _kaatTareGramsMeta,
        ),
      );
    }
    if (data.containsKey('net_weight_grams')) {
      context.handle(
        _netWeightGramsMeta,
        netWeightGrams.isAcceptableOrUnknown(
          data['net_weight_grams']!,
          _netWeightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netWeightGramsMeta);
    }
    if (data.containsKey('rate_paisa')) {
      context.handle(
        _ratePaisaMeta,
        ratePaisa.isAcceptableOrUnknown(data['rate_paisa']!, _ratePaisaMeta),
      );
    } else if (isInserting) {
      context.missing(_ratePaisaMeta);
    }
    if (data.containsKey('rate_unit_grams')) {
      context.handle(
        _rateUnitGramsMeta,
        rateUnitGrams.isAcceptableOrUnknown(
          data['rate_unit_grams']!,
          _rateUnitGramsMeta,
        ),
      );
    }
    if (data.containsKey('line_total_paisa')) {
      context.handle(
        _lineTotalPaisaMeta,
        lineTotalPaisa.isAcceptableOrUnknown(
          data['line_total_paisa']!,
          _lineTotalPaisaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineTotalPaisaMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InvoiceItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvoiceItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_id'],
      )!,
      commodityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commodity_id'],
      )!,
      packingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}packing_id'],
      ),
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      )!,
      unitMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_mode'],
      )!,
      unitLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_label'],
      )!,
      boriCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bori_count'],
      )!,
      quantityMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_milli'],
      )!,
      grossWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_weight_grams'],
      )!,
      kaatTareGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kaat_tare_grams'],
      )!,
      netWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_weight_grams'],
      )!,
      ratePaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_paisa'],
      )!,
      rateUnitGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_unit_grams'],
      )!,
      lineTotalPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_total_paisa'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InvoiceItemsTable createAlias(String alias) {
    return $InvoiceItemsTable(attachedDatabase, alias);
  }
}

class InvoiceItem extends DataClass implements Insertable<InvoiceItem> {
  final String id;
  final String invoiceId;
  final String commodityId;
  final String? packingId;
  final String godownId;

  /// `'wholesale'` or `'retail'`.
  final String unitMode;
  final String unitLabel;

  /// Whole bori/bag count (wholesale) or integer packet count (retail).
  final int boriCount;

  /// Quantity in thousandths of a unit (e.g. `2500` = `2.5` units in retail).
  final int quantityMilli;
  final int grossWeightGrams;
  final int kaatTareGrams;
  final int netWeightGrams;

  /// Rate in integer paisa per [rateUnitGrams] (e.g. per 40kg Mun or per packing).
  final int ratePaisa;
  final int rateUnitGrams;
  final int lineTotalPaisa;
  final DateTime createdAt;
  const InvoiceItem({
    required this.id,
    required this.invoiceId,
    required this.commodityId,
    this.packingId,
    required this.godownId,
    required this.unitMode,
    required this.unitLabel,
    required this.boriCount,
    required this.quantityMilli,
    required this.grossWeightGrams,
    required this.kaatTareGrams,
    required this.netWeightGrams,
    required this.ratePaisa,
    required this.rateUnitGrams,
    required this.lineTotalPaisa,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['invoice_id'] = Variable<String>(invoiceId);
    map['commodity_id'] = Variable<String>(commodityId);
    if (!nullToAbsent || packingId != null) {
      map['packing_id'] = Variable<String>(packingId);
    }
    map['godown_id'] = Variable<String>(godownId);
    map['unit_mode'] = Variable<String>(unitMode);
    map['unit_label'] = Variable<String>(unitLabel);
    map['bori_count'] = Variable<int>(boriCount);
    map['quantity_milli'] = Variable<int>(quantityMilli);
    map['gross_weight_grams'] = Variable<int>(grossWeightGrams);
    map['kaat_tare_grams'] = Variable<int>(kaatTareGrams);
    map['net_weight_grams'] = Variable<int>(netWeightGrams);
    map['rate_paisa'] = Variable<int>(ratePaisa);
    map['rate_unit_grams'] = Variable<int>(rateUnitGrams);
    map['line_total_paisa'] = Variable<int>(lineTotalPaisa);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InvoiceItemsCompanion toCompanion(bool nullToAbsent) {
    return InvoiceItemsCompanion(
      id: Value(id),
      invoiceId: Value(invoiceId),
      commodityId: Value(commodityId),
      packingId: packingId == null && nullToAbsent
          ? const Value.absent()
          : Value(packingId),
      godownId: Value(godownId),
      unitMode: Value(unitMode),
      unitLabel: Value(unitLabel),
      boriCount: Value(boriCount),
      quantityMilli: Value(quantityMilli),
      grossWeightGrams: Value(grossWeightGrams),
      kaatTareGrams: Value(kaatTareGrams),
      netWeightGrams: Value(netWeightGrams),
      ratePaisa: Value(ratePaisa),
      rateUnitGrams: Value(rateUnitGrams),
      lineTotalPaisa: Value(lineTotalPaisa),
      createdAt: Value(createdAt),
    );
  }

  factory InvoiceItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvoiceItem(
      id: serializer.fromJson<String>(json['id']),
      invoiceId: serializer.fromJson<String>(json['invoiceId']),
      commodityId: serializer.fromJson<String>(json['commodityId']),
      packingId: serializer.fromJson<String?>(json['packingId']),
      godownId: serializer.fromJson<String>(json['godownId']),
      unitMode: serializer.fromJson<String>(json['unitMode']),
      unitLabel: serializer.fromJson<String>(json['unitLabel']),
      boriCount: serializer.fromJson<int>(json['boriCount']),
      quantityMilli: serializer.fromJson<int>(json['quantityMilli']),
      grossWeightGrams: serializer.fromJson<int>(json['grossWeightGrams']),
      kaatTareGrams: serializer.fromJson<int>(json['kaatTareGrams']),
      netWeightGrams: serializer.fromJson<int>(json['netWeightGrams']),
      ratePaisa: serializer.fromJson<int>(json['ratePaisa']),
      rateUnitGrams: serializer.fromJson<int>(json['rateUnitGrams']),
      lineTotalPaisa: serializer.fromJson<int>(json['lineTotalPaisa']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'invoiceId': serializer.toJson<String>(invoiceId),
      'commodityId': serializer.toJson<String>(commodityId),
      'packingId': serializer.toJson<String?>(packingId),
      'godownId': serializer.toJson<String>(godownId),
      'unitMode': serializer.toJson<String>(unitMode),
      'unitLabel': serializer.toJson<String>(unitLabel),
      'boriCount': serializer.toJson<int>(boriCount),
      'quantityMilli': serializer.toJson<int>(quantityMilli),
      'grossWeightGrams': serializer.toJson<int>(grossWeightGrams),
      'kaatTareGrams': serializer.toJson<int>(kaatTareGrams),
      'netWeightGrams': serializer.toJson<int>(netWeightGrams),
      'ratePaisa': serializer.toJson<int>(ratePaisa),
      'rateUnitGrams': serializer.toJson<int>(rateUnitGrams),
      'lineTotalPaisa': serializer.toJson<int>(lineTotalPaisa),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InvoiceItem copyWith({
    String? id,
    String? invoiceId,
    String? commodityId,
    Value<String?> packingId = const Value.absent(),
    String? godownId,
    String? unitMode,
    String? unitLabel,
    int? boriCount,
    int? quantityMilli,
    int? grossWeightGrams,
    int? kaatTareGrams,
    int? netWeightGrams,
    int? ratePaisa,
    int? rateUnitGrams,
    int? lineTotalPaisa,
    DateTime? createdAt,
  }) => InvoiceItem(
    id: id ?? this.id,
    invoiceId: invoiceId ?? this.invoiceId,
    commodityId: commodityId ?? this.commodityId,
    packingId: packingId.present ? packingId.value : this.packingId,
    godownId: godownId ?? this.godownId,
    unitMode: unitMode ?? this.unitMode,
    unitLabel: unitLabel ?? this.unitLabel,
    boriCount: boriCount ?? this.boriCount,
    quantityMilli: quantityMilli ?? this.quantityMilli,
    grossWeightGrams: grossWeightGrams ?? this.grossWeightGrams,
    kaatTareGrams: kaatTareGrams ?? this.kaatTareGrams,
    netWeightGrams: netWeightGrams ?? this.netWeightGrams,
    ratePaisa: ratePaisa ?? this.ratePaisa,
    rateUnitGrams: rateUnitGrams ?? this.rateUnitGrams,
    lineTotalPaisa: lineTotalPaisa ?? this.lineTotalPaisa,
    createdAt: createdAt ?? this.createdAt,
  );
  InvoiceItem copyWithCompanion(InvoiceItemsCompanion data) {
    return InvoiceItem(
      id: data.id.present ? data.id.value : this.id,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      commodityId: data.commodityId.present
          ? data.commodityId.value
          : this.commodityId,
      packingId: data.packingId.present ? data.packingId.value : this.packingId,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      unitMode: data.unitMode.present ? data.unitMode.value : this.unitMode,
      unitLabel: data.unitLabel.present ? data.unitLabel.value : this.unitLabel,
      boriCount: data.boriCount.present ? data.boriCount.value : this.boriCount,
      quantityMilli: data.quantityMilli.present
          ? data.quantityMilli.value
          : this.quantityMilli,
      grossWeightGrams: data.grossWeightGrams.present
          ? data.grossWeightGrams.value
          : this.grossWeightGrams,
      kaatTareGrams: data.kaatTareGrams.present
          ? data.kaatTareGrams.value
          : this.kaatTareGrams,
      netWeightGrams: data.netWeightGrams.present
          ? data.netWeightGrams.value
          : this.netWeightGrams,
      ratePaisa: data.ratePaisa.present ? data.ratePaisa.value : this.ratePaisa,
      rateUnitGrams: data.rateUnitGrams.present
          ? data.rateUnitGrams.value
          : this.rateUnitGrams,
      lineTotalPaisa: data.lineTotalPaisa.present
          ? data.lineTotalPaisa.value
          : this.lineTotalPaisa,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceItem(')
          ..write('id: $id, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('commodityId: $commodityId, ')
          ..write('packingId: $packingId, ')
          ..write('godownId: $godownId, ')
          ..write('unitMode: $unitMode, ')
          ..write('unitLabel: $unitLabel, ')
          ..write('boriCount: $boriCount, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('grossWeightGrams: $grossWeightGrams, ')
          ..write('kaatTareGrams: $kaatTareGrams, ')
          ..write('netWeightGrams: $netWeightGrams, ')
          ..write('ratePaisa: $ratePaisa, ')
          ..write('rateUnitGrams: $rateUnitGrams, ')
          ..write('lineTotalPaisa: $lineTotalPaisa, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    invoiceId,
    commodityId,
    packingId,
    godownId,
    unitMode,
    unitLabel,
    boriCount,
    quantityMilli,
    grossWeightGrams,
    kaatTareGrams,
    netWeightGrams,
    ratePaisa,
    rateUnitGrams,
    lineTotalPaisa,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvoiceItem &&
          other.id == this.id &&
          other.invoiceId == this.invoiceId &&
          other.commodityId == this.commodityId &&
          other.packingId == this.packingId &&
          other.godownId == this.godownId &&
          other.unitMode == this.unitMode &&
          other.unitLabel == this.unitLabel &&
          other.boriCount == this.boriCount &&
          other.quantityMilli == this.quantityMilli &&
          other.grossWeightGrams == this.grossWeightGrams &&
          other.kaatTareGrams == this.kaatTareGrams &&
          other.netWeightGrams == this.netWeightGrams &&
          other.ratePaisa == this.ratePaisa &&
          other.rateUnitGrams == this.rateUnitGrams &&
          other.lineTotalPaisa == this.lineTotalPaisa &&
          other.createdAt == this.createdAt);
}

class InvoiceItemsCompanion extends UpdateCompanion<InvoiceItem> {
  final Value<String> id;
  final Value<String> invoiceId;
  final Value<String> commodityId;
  final Value<String?> packingId;
  final Value<String> godownId;
  final Value<String> unitMode;
  final Value<String> unitLabel;
  final Value<int> boriCount;
  final Value<int> quantityMilli;
  final Value<int> grossWeightGrams;
  final Value<int> kaatTareGrams;
  final Value<int> netWeightGrams;
  final Value<int> ratePaisa;
  final Value<int> rateUnitGrams;
  final Value<int> lineTotalPaisa;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const InvoiceItemsCompanion({
    this.id = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.packingId = const Value.absent(),
    this.godownId = const Value.absent(),
    this.unitMode = const Value.absent(),
    this.unitLabel = const Value.absent(),
    this.boriCount = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    this.grossWeightGrams = const Value.absent(),
    this.kaatTareGrams = const Value.absent(),
    this.netWeightGrams = const Value.absent(),
    this.ratePaisa = const Value.absent(),
    this.rateUnitGrams = const Value.absent(),
    this.lineTotalPaisa = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvoiceItemsCompanion.insert({
    this.id = const Value.absent(),
    required String invoiceId,
    required String commodityId,
    this.packingId = const Value.absent(),
    required String godownId,
    this.unitMode = const Value.absent(),
    required String unitLabel,
    this.boriCount = const Value.absent(),
    this.quantityMilli = const Value.absent(),
    required int grossWeightGrams,
    this.kaatTareGrams = const Value.absent(),
    required int netWeightGrams,
    required int ratePaisa,
    this.rateUnitGrams = const Value.absent(),
    required int lineTotalPaisa,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : invoiceId = Value(invoiceId),
       commodityId = Value(commodityId),
       godownId = Value(godownId),
       unitLabel = Value(unitLabel),
       grossWeightGrams = Value(grossWeightGrams),
       netWeightGrams = Value(netWeightGrams),
       ratePaisa = Value(ratePaisa),
       lineTotalPaisa = Value(lineTotalPaisa);
  static Insertable<InvoiceItem> custom({
    Expression<String>? id,
    Expression<String>? invoiceId,
    Expression<String>? commodityId,
    Expression<String>? packingId,
    Expression<String>? godownId,
    Expression<String>? unitMode,
    Expression<String>? unitLabel,
    Expression<int>? boriCount,
    Expression<int>? quantityMilli,
    Expression<int>? grossWeightGrams,
    Expression<int>? kaatTareGrams,
    Expression<int>? netWeightGrams,
    Expression<int>? ratePaisa,
    Expression<int>? rateUnitGrams,
    Expression<int>? lineTotalPaisa,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (commodityId != null) 'commodity_id': commodityId,
      if (packingId != null) 'packing_id': packingId,
      if (godownId != null) 'godown_id': godownId,
      if (unitMode != null) 'unit_mode': unitMode,
      if (unitLabel != null) 'unit_label': unitLabel,
      if (boriCount != null) 'bori_count': boriCount,
      if (quantityMilli != null) 'quantity_milli': quantityMilli,
      if (grossWeightGrams != null) 'gross_weight_grams': grossWeightGrams,
      if (kaatTareGrams != null) 'kaat_tare_grams': kaatTareGrams,
      if (netWeightGrams != null) 'net_weight_grams': netWeightGrams,
      if (ratePaisa != null) 'rate_paisa': ratePaisa,
      if (rateUnitGrams != null) 'rate_unit_grams': rateUnitGrams,
      if (lineTotalPaisa != null) 'line_total_paisa': lineTotalPaisa,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvoiceItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? invoiceId,
    Value<String>? commodityId,
    Value<String?>? packingId,
    Value<String>? godownId,
    Value<String>? unitMode,
    Value<String>? unitLabel,
    Value<int>? boriCount,
    Value<int>? quantityMilli,
    Value<int>? grossWeightGrams,
    Value<int>? kaatTareGrams,
    Value<int>? netWeightGrams,
    Value<int>? ratePaisa,
    Value<int>? rateUnitGrams,
    Value<int>? lineTotalPaisa,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return InvoiceItemsCompanion(
      id: id ?? this.id,
      invoiceId: invoiceId ?? this.invoiceId,
      commodityId: commodityId ?? this.commodityId,
      packingId: packingId ?? this.packingId,
      godownId: godownId ?? this.godownId,
      unitMode: unitMode ?? this.unitMode,
      unitLabel: unitLabel ?? this.unitLabel,
      boriCount: boriCount ?? this.boriCount,
      quantityMilli: quantityMilli ?? this.quantityMilli,
      grossWeightGrams: grossWeightGrams ?? this.grossWeightGrams,
      kaatTareGrams: kaatTareGrams ?? this.kaatTareGrams,
      netWeightGrams: netWeightGrams ?? this.netWeightGrams,
      ratePaisa: ratePaisa ?? this.ratePaisa,
      rateUnitGrams: rateUnitGrams ?? this.rateUnitGrams,
      lineTotalPaisa: lineTotalPaisa ?? this.lineTotalPaisa,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<String>(invoiceId.value);
    }
    if (commodityId.present) {
      map['commodity_id'] = Variable<String>(commodityId.value);
    }
    if (packingId.present) {
      map['packing_id'] = Variable<String>(packingId.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (unitMode.present) {
      map['unit_mode'] = Variable<String>(unitMode.value);
    }
    if (unitLabel.present) {
      map['unit_label'] = Variable<String>(unitLabel.value);
    }
    if (boriCount.present) {
      map['bori_count'] = Variable<int>(boriCount.value);
    }
    if (quantityMilli.present) {
      map['quantity_milli'] = Variable<int>(quantityMilli.value);
    }
    if (grossWeightGrams.present) {
      map['gross_weight_grams'] = Variable<int>(grossWeightGrams.value);
    }
    if (kaatTareGrams.present) {
      map['kaat_tare_grams'] = Variable<int>(kaatTareGrams.value);
    }
    if (netWeightGrams.present) {
      map['net_weight_grams'] = Variable<int>(netWeightGrams.value);
    }
    if (ratePaisa.present) {
      map['rate_paisa'] = Variable<int>(ratePaisa.value);
    }
    if (rateUnitGrams.present) {
      map['rate_unit_grams'] = Variable<int>(rateUnitGrams.value);
    }
    if (lineTotalPaisa.present) {
      map['line_total_paisa'] = Variable<int>(lineTotalPaisa.value);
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
    return (StringBuffer('InvoiceItemsCompanion(')
          ..write('id: $id, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('commodityId: $commodityId, ')
          ..write('packingId: $packingId, ')
          ..write('godownId: $godownId, ')
          ..write('unitMode: $unitMode, ')
          ..write('unitLabel: $unitLabel, ')
          ..write('boriCount: $boriCount, ')
          ..write('quantityMilli: $quantityMilli, ')
          ..write('grossWeightGrams: $grossWeightGrams, ')
          ..write('kaatTareGrams: $kaatTareGrams, ')
          ..write('netWeightGrams: $netWeightGrams, ')
          ..write('ratePaisa: $ratePaisa, ')
          ..write('rateUnitGrams: $rateUnitGrams, ')
          ..write('lineTotalPaisa: $lineTotalPaisa, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KhataEntriesTable extends KhataEntries
    with TableInfo<$KhataEntriesTable, KhataEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KhataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<String> invoiceId = GeneratedColumn<String>(
    'invoice_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voucherIdMeta = const VerificationMeta(
    'voucherId',
  );
  @override
  late final GeneratedColumn<String> voucherId = GeneratedColumn<String>(
    'voucher_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _debitPaisaMeta = const VerificationMeta(
    'debitPaisa',
  );
  @override
  late final GeneratedColumn<int> debitPaisa = GeneratedColumn<int>(
    'debit_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditPaisaMeta = const VerificationMeta(
    'creditPaisa',
  );
  @override
  late final GeneratedColumn<int> creditPaisa = GeneratedColumn<int>(
    'credit_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _entryDateMeta = const VerificationMeta(
    'entryDate',
  );
  @override
  late final GeneratedColumn<DateTime> entryDate = GeneratedColumn<DateTime>(
    'entry_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    partyId,
    invoiceId,
    voucherId,
    entryType,
    debitPaisa,
    creditPaisa,
    paymentMethod,
    description,
    entryDate,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'khata_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<KhataEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    }
    if (data.containsKey('voucher_id')) {
      context.handle(
        _voucherIdMeta,
        voucherId.isAcceptableOrUnknown(data['voucher_id']!, _voucherIdMeta),
      );
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('debit_paisa')) {
      context.handle(
        _debitPaisaMeta,
        debitPaisa.isAcceptableOrUnknown(data['debit_paisa']!, _debitPaisaMeta),
      );
    }
    if (data.containsKey('credit_paisa')) {
      context.handle(
        _creditPaisaMeta,
        creditPaisa.isAcceptableOrUnknown(
          data['credit_paisa']!,
          _creditPaisaMeta,
        ),
      );
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('entry_date')) {
      context.handle(
        _entryDateMeta,
        entryDate.isAcceptableOrUnknown(data['entry_date']!, _entryDateMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KhataEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KhataEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      )!,
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_id'],
      ),
      voucherId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voucher_id'],
      ),
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      debitPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}debit_paisa'],
      )!,
      creditPaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_paisa'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      entryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}entry_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $KhataEntriesTable createAlias(String alias) {
    return $KhataEntriesTable(attachedDatabase, alias);
  }
}

class KhataEntry extends DataClass implements Insertable<KhataEntry> {
  final String id;
  final String partyId;
  final String? invoiceId;
  final String? voucherId;

  /// `'sale_debit'`, `'purchase_credit'`, `'receipt_credit'`,
  /// `'payment_debit'`, or `'adjustment'`.
  final String entryType;
  final int debitPaisa;
  final int creditPaisa;
  final String? paymentMethod;
  final String? description;
  final DateTime entryDate;
  final DateTime createdAt;
  const KhataEntry({
    required this.id,
    required this.partyId,
    this.invoiceId,
    this.voucherId,
    required this.entryType,
    required this.debitPaisa,
    required this.creditPaisa,
    this.paymentMethod,
    this.description,
    required this.entryDate,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['party_id'] = Variable<String>(partyId);
    if (!nullToAbsent || invoiceId != null) {
      map['invoice_id'] = Variable<String>(invoiceId);
    }
    if (!nullToAbsent || voucherId != null) {
      map['voucher_id'] = Variable<String>(voucherId);
    }
    map['entry_type'] = Variable<String>(entryType);
    map['debit_paisa'] = Variable<int>(debitPaisa);
    map['credit_paisa'] = Variable<int>(creditPaisa);
    if (!nullToAbsent || paymentMethod != null) {
      map['payment_method'] = Variable<String>(paymentMethod);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['entry_date'] = Variable<DateTime>(entryDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  KhataEntriesCompanion toCompanion(bool nullToAbsent) {
    return KhataEntriesCompanion(
      id: Value(id),
      partyId: Value(partyId),
      invoiceId: invoiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceId),
      voucherId: voucherId == null && nullToAbsent
          ? const Value.absent()
          : Value(voucherId),
      entryType: Value(entryType),
      debitPaisa: Value(debitPaisa),
      creditPaisa: Value(creditPaisa),
      paymentMethod: paymentMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethod),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      entryDate: Value(entryDate),
      createdAt: Value(createdAt),
    );
  }

  factory KhataEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KhataEntry(
      id: serializer.fromJson<String>(json['id']),
      partyId: serializer.fromJson<String>(json['partyId']),
      invoiceId: serializer.fromJson<String?>(json['invoiceId']),
      voucherId: serializer.fromJson<String?>(json['voucherId']),
      entryType: serializer.fromJson<String>(json['entryType']),
      debitPaisa: serializer.fromJson<int>(json['debitPaisa']),
      creditPaisa: serializer.fromJson<int>(json['creditPaisa']),
      paymentMethod: serializer.fromJson<String?>(json['paymentMethod']),
      description: serializer.fromJson<String?>(json['description']),
      entryDate: serializer.fromJson<DateTime>(json['entryDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'partyId': serializer.toJson<String>(partyId),
      'invoiceId': serializer.toJson<String?>(invoiceId),
      'voucherId': serializer.toJson<String?>(voucherId),
      'entryType': serializer.toJson<String>(entryType),
      'debitPaisa': serializer.toJson<int>(debitPaisa),
      'creditPaisa': serializer.toJson<int>(creditPaisa),
      'paymentMethod': serializer.toJson<String?>(paymentMethod),
      'description': serializer.toJson<String?>(description),
      'entryDate': serializer.toJson<DateTime>(entryDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  KhataEntry copyWith({
    String? id,
    String? partyId,
    Value<String?> invoiceId = const Value.absent(),
    Value<String?> voucherId = const Value.absent(),
    String? entryType,
    int? debitPaisa,
    int? creditPaisa,
    Value<String?> paymentMethod = const Value.absent(),
    Value<String?> description = const Value.absent(),
    DateTime? entryDate,
    DateTime? createdAt,
  }) => KhataEntry(
    id: id ?? this.id,
    partyId: partyId ?? this.partyId,
    invoiceId: invoiceId.present ? invoiceId.value : this.invoiceId,
    voucherId: voucherId.present ? voucherId.value : this.voucherId,
    entryType: entryType ?? this.entryType,
    debitPaisa: debitPaisa ?? this.debitPaisa,
    creditPaisa: creditPaisa ?? this.creditPaisa,
    paymentMethod: paymentMethod.present
        ? paymentMethod.value
        : this.paymentMethod,
    description: description.present ? description.value : this.description,
    entryDate: entryDate ?? this.entryDate,
    createdAt: createdAt ?? this.createdAt,
  );
  KhataEntry copyWithCompanion(KhataEntriesCompanion data) {
    return KhataEntry(
      id: data.id.present ? data.id.value : this.id,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      voucherId: data.voucherId.present ? data.voucherId.value : this.voucherId,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      debitPaisa: data.debitPaisa.present
          ? data.debitPaisa.value
          : this.debitPaisa,
      creditPaisa: data.creditPaisa.present
          ? data.creditPaisa.value
          : this.creditPaisa,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      description: data.description.present
          ? data.description.value
          : this.description,
      entryDate: data.entryDate.present ? data.entryDate.value : this.entryDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KhataEntry(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('voucherId: $voucherId, ')
          ..write('entryType: $entryType, ')
          ..write('debitPaisa: $debitPaisa, ')
          ..write('creditPaisa: $creditPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('description: $description, ')
          ..write('entryDate: $entryDate, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    partyId,
    invoiceId,
    voucherId,
    entryType,
    debitPaisa,
    creditPaisa,
    paymentMethod,
    description,
    entryDate,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KhataEntry &&
          other.id == this.id &&
          other.partyId == this.partyId &&
          other.invoiceId == this.invoiceId &&
          other.voucherId == this.voucherId &&
          other.entryType == this.entryType &&
          other.debitPaisa == this.debitPaisa &&
          other.creditPaisa == this.creditPaisa &&
          other.paymentMethod == this.paymentMethod &&
          other.description == this.description &&
          other.entryDate == this.entryDate &&
          other.createdAt == this.createdAt);
}

class KhataEntriesCompanion extends UpdateCompanion<KhataEntry> {
  final Value<String> id;
  final Value<String> partyId;
  final Value<String?> invoiceId;
  final Value<String?> voucherId;
  final Value<String> entryType;
  final Value<int> debitPaisa;
  final Value<int> creditPaisa;
  final Value<String?> paymentMethod;
  final Value<String?> description;
  final Value<DateTime> entryDate;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const KhataEntriesCompanion({
    this.id = const Value.absent(),
    this.partyId = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.voucherId = const Value.absent(),
    this.entryType = const Value.absent(),
    this.debitPaisa = const Value.absent(),
    this.creditPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.description = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KhataEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String partyId,
    this.invoiceId = const Value.absent(),
    this.voucherId = const Value.absent(),
    required String entryType,
    this.debitPaisa = const Value.absent(),
    this.creditPaisa = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.description = const Value.absent(),
    this.entryDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : partyId = Value(partyId),
       entryType = Value(entryType);
  static Insertable<KhataEntry> custom({
    Expression<String>? id,
    Expression<String>? partyId,
    Expression<String>? invoiceId,
    Expression<String>? voucherId,
    Expression<String>? entryType,
    Expression<int>? debitPaisa,
    Expression<int>? creditPaisa,
    Expression<String>? paymentMethod,
    Expression<String>? description,
    Expression<DateTime>? entryDate,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (partyId != null) 'party_id': partyId,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (voucherId != null) 'voucher_id': voucherId,
      if (entryType != null) 'entry_type': entryType,
      if (debitPaisa != null) 'debit_paisa': debitPaisa,
      if (creditPaisa != null) 'credit_paisa': creditPaisa,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (description != null) 'description': description,
      if (entryDate != null) 'entry_date': entryDate,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KhataEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? partyId,
    Value<String?>? invoiceId,
    Value<String?>? voucherId,
    Value<String>? entryType,
    Value<int>? debitPaisa,
    Value<int>? creditPaisa,
    Value<String?>? paymentMethod,
    Value<String?>? description,
    Value<DateTime>? entryDate,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return KhataEntriesCompanion(
      id: id ?? this.id,
      partyId: partyId ?? this.partyId,
      invoiceId: invoiceId ?? this.invoiceId,
      voucherId: voucherId ?? this.voucherId,
      entryType: entryType ?? this.entryType,
      debitPaisa: debitPaisa ?? this.debitPaisa,
      creditPaisa: creditPaisa ?? this.creditPaisa,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      description: description ?? this.description,
      entryDate: entryDate ?? this.entryDate,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<String>(invoiceId.value);
    }
    if (voucherId.present) {
      map['voucher_id'] = Variable<String>(voucherId.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (debitPaisa.present) {
      map['debit_paisa'] = Variable<int>(debitPaisa.value);
    }
    if (creditPaisa.present) {
      map['credit_paisa'] = Variable<int>(creditPaisa.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (entryDate.present) {
      map['entry_date'] = Variable<DateTime>(entryDate.value);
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
    return (StringBuffer('KhataEntriesCompanion(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('voucherId: $voucherId, ')
          ..write('entryType: $entryType, ')
          ..write('debitPaisa: $debitPaisa, ')
          ..write('creditPaisa: $creditPaisa, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('description: $description, ')
          ..write('entryDate: $entryDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BardanaMovementsTable extends BardanaMovements
    with TableInfo<$BardanaMovementsTable, BardanaMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BardanaMovementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: generateUuidV7,
  );
  static const VerificationMeta _partyIdMeta = const VerificationMeta(
    'partyId',
  );
  @override
  late final GeneratedColumn<String> partyId = GeneratedColumn<String>(
    'party_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _godownIdMeta = const VerificationMeta(
    'godownId',
  );
  @override
  late final GeneratedColumn<String> godownId = GeneratedColumn<String>(
    'godown_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<String> invoiceId = GeneratedColumn<String>(
    'invoice_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commodityIdMeta = const VerificationMeta(
    'commodityId',
  );
  @override
  late final GeneratedColumn<String> commodityId = GeneratedColumn<String>(
    'commodity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _packingIdMeta = const VerificationMeta(
    'packingId',
  );
  @override
  late final GeneratedColumn<String> packingId = GeneratedColumn<String>(
    'packing_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bardanaTypeMeta = const VerificationMeta(
    'bardanaType',
  );
  @override
  late final GeneratedColumn<String> bardanaType = GeneratedColumn<String>(
    'bardana_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityDeltaMeta = const VerificationMeta(
    'quantityDelta',
  );
  @override
  late final GeneratedColumn<int> quantityDelta = GeneratedColumn<int>(
    'quantity_delta',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movementTypeMeta = const VerificationMeta(
    'movementType',
  );
  @override
  late final GeneratedColumn<String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitValuePaisaMeta = const VerificationMeta(
    'unitValuePaisa',
  );
  @override
  late final GeneratedColumn<int> unitValuePaisa = GeneratedColumn<int>(
    'unit_value_paisa',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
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
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    partyId,
    godownId,
    invoiceId,
    commodityId,
    packingId,
    bardanaType,
    quantityDelta,
    movementType,
    unitValuePaisa,
    notes,
    occurredAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bardana_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<BardanaMovement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('party_id')) {
      context.handle(
        _partyIdMeta,
        partyId.isAcceptableOrUnknown(data['party_id']!, _partyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partyIdMeta);
    }
    if (data.containsKey('godown_id')) {
      context.handle(
        _godownIdMeta,
        godownId.isAcceptableOrUnknown(data['godown_id']!, _godownIdMeta),
      );
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    }
    if (data.containsKey('commodity_id')) {
      context.handle(
        _commodityIdMeta,
        commodityId.isAcceptableOrUnknown(
          data['commodity_id']!,
          _commodityIdMeta,
        ),
      );
    }
    if (data.containsKey('packing_id')) {
      context.handle(
        _packingIdMeta,
        packingId.isAcceptableOrUnknown(data['packing_id']!, _packingIdMeta),
      );
    }
    if (data.containsKey('bardana_type')) {
      context.handle(
        _bardanaTypeMeta,
        bardanaType.isAcceptableOrUnknown(
          data['bardana_type']!,
          _bardanaTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bardanaTypeMeta);
    }
    if (data.containsKey('quantity_delta')) {
      context.handle(
        _quantityDeltaMeta,
        quantityDelta.isAcceptableOrUnknown(
          data['quantity_delta']!,
          _quantityDeltaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityDeltaMeta);
    }
    if (data.containsKey('movement_type')) {
      context.handle(
        _movementTypeMeta,
        movementType.isAcceptableOrUnknown(
          data['movement_type']!,
          _movementTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movementTypeMeta);
    }
    if (data.containsKey('unit_value_paisa')) {
      context.handle(
        _unitValuePaisaMeta,
        unitValuePaisa.isAcceptableOrUnknown(
          data['unit_value_paisa']!,
          _unitValuePaisaMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BardanaMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BardanaMovement(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      partyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}party_id'],
      )!,
      godownId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}godown_id'],
      ),
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_id'],
      ),
      commodityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}commodity_id'],
      ),
      packingId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}packing_id'],
      ),
      bardanaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bardana_type'],
      )!,
      quantityDelta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity_delta'],
      )!,
      movementType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}movement_type'],
      )!,
      unitValuePaisa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_value_paisa'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BardanaMovementsTable createAlias(String alias) {
    return $BardanaMovementsTable(attachedDatabase, alias);
  }
}

class BardanaMovement extends DataClass implements Insertable<BardanaMovement> {
  final String id;
  final String partyId;
  final String? godownId;
  final String? invoiceId;
  final String? commodityId;
  final String? packingId;

  /// E.g. `'100kg Bori'`, `'50kg Katta'`, `'Jute Bori'`.
  final String bardanaType;

  /// Signed change in bag count (`-` issued to customer, `+` returned/received).
  final int quantityDelta;

  /// `'sale_out'`, `'purchase_in'`, `'return_in'`, `'return_out'`, or `'adjustment'`.
  final String movementType;
  final int unitValuePaisa;
  final String? notes;
  final DateTime occurredAt;
  final DateTime createdAt;
  const BardanaMovement({
    required this.id,
    required this.partyId,
    this.godownId,
    this.invoiceId,
    this.commodityId,
    this.packingId,
    required this.bardanaType,
    required this.quantityDelta,
    required this.movementType,
    required this.unitValuePaisa,
    this.notes,
    required this.occurredAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['party_id'] = Variable<String>(partyId);
    if (!nullToAbsent || godownId != null) {
      map['godown_id'] = Variable<String>(godownId);
    }
    if (!nullToAbsent || invoiceId != null) {
      map['invoice_id'] = Variable<String>(invoiceId);
    }
    if (!nullToAbsent || commodityId != null) {
      map['commodity_id'] = Variable<String>(commodityId);
    }
    if (!nullToAbsent || packingId != null) {
      map['packing_id'] = Variable<String>(packingId);
    }
    map['bardana_type'] = Variable<String>(bardanaType);
    map['quantity_delta'] = Variable<int>(quantityDelta);
    map['movement_type'] = Variable<String>(movementType);
    map['unit_value_paisa'] = Variable<int>(unitValuePaisa);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BardanaMovementsCompanion toCompanion(bool nullToAbsent) {
    return BardanaMovementsCompanion(
      id: Value(id),
      partyId: Value(partyId),
      godownId: godownId == null && nullToAbsent
          ? const Value.absent()
          : Value(godownId),
      invoiceId: invoiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceId),
      commodityId: commodityId == null && nullToAbsent
          ? const Value.absent()
          : Value(commodityId),
      packingId: packingId == null && nullToAbsent
          ? const Value.absent()
          : Value(packingId),
      bardanaType: Value(bardanaType),
      quantityDelta: Value(quantityDelta),
      movementType: Value(movementType),
      unitValuePaisa: Value(unitValuePaisa),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      occurredAt: Value(occurredAt),
      createdAt: Value(createdAt),
    );
  }

  factory BardanaMovement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BardanaMovement(
      id: serializer.fromJson<String>(json['id']),
      partyId: serializer.fromJson<String>(json['partyId']),
      godownId: serializer.fromJson<String?>(json['godownId']),
      invoiceId: serializer.fromJson<String?>(json['invoiceId']),
      commodityId: serializer.fromJson<String?>(json['commodityId']),
      packingId: serializer.fromJson<String?>(json['packingId']),
      bardanaType: serializer.fromJson<String>(json['bardanaType']),
      quantityDelta: serializer.fromJson<int>(json['quantityDelta']),
      movementType: serializer.fromJson<String>(json['movementType']),
      unitValuePaisa: serializer.fromJson<int>(json['unitValuePaisa']),
      notes: serializer.fromJson<String?>(json['notes']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'partyId': serializer.toJson<String>(partyId),
      'godownId': serializer.toJson<String?>(godownId),
      'invoiceId': serializer.toJson<String?>(invoiceId),
      'commodityId': serializer.toJson<String?>(commodityId),
      'packingId': serializer.toJson<String?>(packingId),
      'bardanaType': serializer.toJson<String>(bardanaType),
      'quantityDelta': serializer.toJson<int>(quantityDelta),
      'movementType': serializer.toJson<String>(movementType),
      'unitValuePaisa': serializer.toJson<int>(unitValuePaisa),
      'notes': serializer.toJson<String?>(notes),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BardanaMovement copyWith({
    String? id,
    String? partyId,
    Value<String?> godownId = const Value.absent(),
    Value<String?> invoiceId = const Value.absent(),
    Value<String?> commodityId = const Value.absent(),
    Value<String?> packingId = const Value.absent(),
    String? bardanaType,
    int? quantityDelta,
    String? movementType,
    int? unitValuePaisa,
    Value<String?> notes = const Value.absent(),
    DateTime? occurredAt,
    DateTime? createdAt,
  }) => BardanaMovement(
    id: id ?? this.id,
    partyId: partyId ?? this.partyId,
    godownId: godownId.present ? godownId.value : this.godownId,
    invoiceId: invoiceId.present ? invoiceId.value : this.invoiceId,
    commodityId: commodityId.present ? commodityId.value : this.commodityId,
    packingId: packingId.present ? packingId.value : this.packingId,
    bardanaType: bardanaType ?? this.bardanaType,
    quantityDelta: quantityDelta ?? this.quantityDelta,
    movementType: movementType ?? this.movementType,
    unitValuePaisa: unitValuePaisa ?? this.unitValuePaisa,
    notes: notes.present ? notes.value : this.notes,
    occurredAt: occurredAt ?? this.occurredAt,
    createdAt: createdAt ?? this.createdAt,
  );
  BardanaMovement copyWithCompanion(BardanaMovementsCompanion data) {
    return BardanaMovement(
      id: data.id.present ? data.id.value : this.id,
      partyId: data.partyId.present ? data.partyId.value : this.partyId,
      godownId: data.godownId.present ? data.godownId.value : this.godownId,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      commodityId: data.commodityId.present
          ? data.commodityId.value
          : this.commodityId,
      packingId: data.packingId.present ? data.packingId.value : this.packingId,
      bardanaType: data.bardanaType.present
          ? data.bardanaType.value
          : this.bardanaType,
      quantityDelta: data.quantityDelta.present
          ? data.quantityDelta.value
          : this.quantityDelta,
      movementType: data.movementType.present
          ? data.movementType.value
          : this.movementType,
      unitValuePaisa: data.unitValuePaisa.present
          ? data.unitValuePaisa.value
          : this.unitValuePaisa,
      notes: data.notes.present ? data.notes.value : this.notes,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BardanaMovement(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('commodityId: $commodityId, ')
          ..write('packingId: $packingId, ')
          ..write('bardanaType: $bardanaType, ')
          ..write('quantityDelta: $quantityDelta, ')
          ..write('movementType: $movementType, ')
          ..write('unitValuePaisa: $unitValuePaisa, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    partyId,
    godownId,
    invoiceId,
    commodityId,
    packingId,
    bardanaType,
    quantityDelta,
    movementType,
    unitValuePaisa,
    notes,
    occurredAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BardanaMovement &&
          other.id == this.id &&
          other.partyId == this.partyId &&
          other.godownId == this.godownId &&
          other.invoiceId == this.invoiceId &&
          other.commodityId == this.commodityId &&
          other.packingId == this.packingId &&
          other.bardanaType == this.bardanaType &&
          other.quantityDelta == this.quantityDelta &&
          other.movementType == this.movementType &&
          other.unitValuePaisa == this.unitValuePaisa &&
          other.notes == this.notes &&
          other.occurredAt == this.occurredAt &&
          other.createdAt == this.createdAt);
}

class BardanaMovementsCompanion extends UpdateCompanion<BardanaMovement> {
  final Value<String> id;
  final Value<String> partyId;
  final Value<String?> godownId;
  final Value<String?> invoiceId;
  final Value<String?> commodityId;
  final Value<String?> packingId;
  final Value<String> bardanaType;
  final Value<int> quantityDelta;
  final Value<String> movementType;
  final Value<int> unitValuePaisa;
  final Value<String?> notes;
  final Value<DateTime> occurredAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const BardanaMovementsCompanion({
    this.id = const Value.absent(),
    this.partyId = const Value.absent(),
    this.godownId = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.packingId = const Value.absent(),
    this.bardanaType = const Value.absent(),
    this.quantityDelta = const Value.absent(),
    this.movementType = const Value.absent(),
    this.unitValuePaisa = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BardanaMovementsCompanion.insert({
    this.id = const Value.absent(),
    required String partyId,
    this.godownId = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.commodityId = const Value.absent(),
    this.packingId = const Value.absent(),
    required String bardanaType,
    required int quantityDelta,
    required String movementType,
    this.unitValuePaisa = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : partyId = Value(partyId),
       bardanaType = Value(bardanaType),
       quantityDelta = Value(quantityDelta),
       movementType = Value(movementType);
  static Insertable<BardanaMovement> custom({
    Expression<String>? id,
    Expression<String>? partyId,
    Expression<String>? godownId,
    Expression<String>? invoiceId,
    Expression<String>? commodityId,
    Expression<String>? packingId,
    Expression<String>? bardanaType,
    Expression<int>? quantityDelta,
    Expression<String>? movementType,
    Expression<int>? unitValuePaisa,
    Expression<String>? notes,
    Expression<DateTime>? occurredAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (partyId != null) 'party_id': partyId,
      if (godownId != null) 'godown_id': godownId,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (commodityId != null) 'commodity_id': commodityId,
      if (packingId != null) 'packing_id': packingId,
      if (bardanaType != null) 'bardana_type': bardanaType,
      if (quantityDelta != null) 'quantity_delta': quantityDelta,
      if (movementType != null) 'movement_type': movementType,
      if (unitValuePaisa != null) 'unit_value_paisa': unitValuePaisa,
      if (notes != null) 'notes': notes,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BardanaMovementsCompanion copyWith({
    Value<String>? id,
    Value<String>? partyId,
    Value<String?>? godownId,
    Value<String?>? invoiceId,
    Value<String?>? commodityId,
    Value<String?>? packingId,
    Value<String>? bardanaType,
    Value<int>? quantityDelta,
    Value<String>? movementType,
    Value<int>? unitValuePaisa,
    Value<String?>? notes,
    Value<DateTime>? occurredAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return BardanaMovementsCompanion(
      id: id ?? this.id,
      partyId: partyId ?? this.partyId,
      godownId: godownId ?? this.godownId,
      invoiceId: invoiceId ?? this.invoiceId,
      commodityId: commodityId ?? this.commodityId,
      packingId: packingId ?? this.packingId,
      bardanaType: bardanaType ?? this.bardanaType,
      quantityDelta: quantityDelta ?? this.quantityDelta,
      movementType: movementType ?? this.movementType,
      unitValuePaisa: unitValuePaisa ?? this.unitValuePaisa,
      notes: notes ?? this.notes,
      occurredAt: occurredAt ?? this.occurredAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (partyId.present) {
      map['party_id'] = Variable<String>(partyId.value);
    }
    if (godownId.present) {
      map['godown_id'] = Variable<String>(godownId.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<String>(invoiceId.value);
    }
    if (commodityId.present) {
      map['commodity_id'] = Variable<String>(commodityId.value);
    }
    if (packingId.present) {
      map['packing_id'] = Variable<String>(packingId.value);
    }
    if (bardanaType.present) {
      map['bardana_type'] = Variable<String>(bardanaType.value);
    }
    if (quantityDelta.present) {
      map['quantity_delta'] = Variable<int>(quantityDelta.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>(movementType.value);
    }
    if (unitValuePaisa.present) {
      map['unit_value_paisa'] = Variable<int>(unitValuePaisa.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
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
    return (StringBuffer('BardanaMovementsCompanion(')
          ..write('id: $id, ')
          ..write('partyId: $partyId, ')
          ..write('godownId: $godownId, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('commodityId: $commodityId, ')
          ..write('packingId: $packingId, ')
          ..write('bardanaType: $bardanaType, ')
          ..write('quantityDelta: $quantityDelta, ')
          ..write('movementType: $movementType, ')
          ..write('unitValuePaisa: $unitValuePaisa, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PartiesTable parties = $PartiesTable(this);
  late final $GodownsTable godowns = $GodownsTable(this);
  late final $CommoditiesTable commodities = $CommoditiesTable(this);
  late final $ProductPackingsTable productPackings = $ProductPackingsTable(
    this,
  );
  late final $VouchersTable vouchers = $VouchersTable(this);
  late final $VoucherItemsTable voucherItems = $VoucherItemsTable(this);
  late final $StockMovementsTable stockMovements = $StockMovementsTable(this);
  late final $LedgerEntriesTable ledgerEntries = $LedgerEntriesTable(this);
  late final $InvoicesTable invoices = $InvoicesTable(this);
  late final $InvoiceItemsTable invoiceItems = $InvoiceItemsTable(this);
  late final $KhataEntriesTable khataEntries = $KhataEntriesTable(this);
  late final $BardanaMovementsTable bardanaMovements = $BardanaMovementsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    parties,
    godowns,
    commodities,
    productPackings,
    vouchers,
    voucherItems,
    stockMovements,
    ledgerEntries,
    invoices,
    invoiceItems,
    khataEntries,
    bardanaMovements,
  ];
}

typedef $$PartiesTableCreateCompanionBuilder = PartiesCompanion Function({
  Value<String> id,
  required String name,
  Value<String?> urduName,
  Value<String?> phone,
  Value<String?> address,
  Value<String?> city,
  Value<String> partyType,
  Value<int> openingBalancePaisa,
  Value<int?> creditLimitPaisa,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$PartiesTableUpdateCompanionBuilder = PartiesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> urduName,
  Value<String?> phone,
  Value<String?> address,
  Value<String?> city,
  Value<String> partyType,
  Value<int> openingBalancePaisa,
  Value<int?> creditLimitPaisa,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$PartiesTableFilterComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partyType => $composableBuilder(
    column: $table.partyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get openingBalancePaisa => $composableBuilder(
    column: $table.openingBalancePaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditLimitPaisa => $composableBuilder(
    column: $table.creditLimitPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$PartiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partyType => $composableBuilder(
    column: $table.partyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get openingBalancePaisa => $composableBuilder(
    column: $table.openingBalancePaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditLimitPaisa => $composableBuilder(
    column: $table.creditLimitPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$PartiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartiesTable> {
  $$PartiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get urduName =>
      $composableBuilder(column: $table.urduName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get partyType =>
      $composableBuilder(column: $table.partyType, builder: (column) => column);

  GeneratedColumn<int> get openingBalancePaisa => $composableBuilder(
    column: $table.openingBalancePaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditLimitPaisa => $composableBuilder(
    column: $table.creditLimitPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PartiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartiesTable,
          Party,
          $$PartiesTableFilterComposer,
          $$PartiesTableOrderingComposer,
          $$PartiesTableAnnotationComposer,
          $$PartiesTableCreateCompanionBuilder,
          $$PartiesTableUpdateCompanionBuilder,
          (Party, BaseReferences<_$AppDatabase, $PartiesTable, Party>),
          Party,
          PrefetchHooks Function()
        > {
  $$PartiesTableTableManager(_$AppDatabase db, $PartiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> urduName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String> partyType = const Value.absent(),
                Value<int> openingBalancePaisa = const Value.absent(),
                Value<int?> creditLimitPaisa = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartiesCompanion(
                id: id,
                name: name,
                urduName: urduName,
                phone: phone,
                address: address,
                city: city,
                partyType: partyType,
                openingBalancePaisa: openingBalancePaisa,
                creditLimitPaisa: creditLimitPaisa,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                Value<String?> urduName = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String> partyType = const Value.absent(),
                Value<int> openingBalancePaisa = const Value.absent(),
                Value<int?> creditLimitPaisa = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartiesCompanion.insert(
                id: id,
                name: name,
                urduName: urduName,
                phone: phone,
                address: address,
                city: city,
                partyType: partyType,
                openingBalancePaisa: openingBalancePaisa,
                creditLimitPaisa: creditLimitPaisa,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PartiesTable, Party>(table),
                  BaseReferences<_$AppDatabase, $PartiesTable, Party>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PartiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartiesTable,
      Party,
      $$PartiesTableFilterComposer,
      $$PartiesTableOrderingComposer,
      $$PartiesTableAnnotationComposer,
      $$PartiesTableCreateCompanionBuilder,
      $$PartiesTableUpdateCompanionBuilder,
      (Party, BaseReferences<_$AppDatabase, $PartiesTable, Party>),
      Party,
      PrefetchHooks Function()
    >;
typedef $$GodownsTableCreateCompanionBuilder = GodownsCompanion Function({
  Value<String> id,
  required String name,
  Value<String?> code,
  Value<String?> location,
  Value<int?> capacityGrams,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$GodownsTableUpdateCompanionBuilder = GodownsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> code,
  Value<String?> location,
  Value<int?> capacityGrams,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$GodownsTableFilterComposer
    extends Composer<_$AppDatabase, $GodownsTable> {
  $$GodownsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacityGrams => $composableBuilder(
    column: $table.capacityGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$GodownsTableOrderingComposer
    extends Composer<_$AppDatabase, $GodownsTable> {
  $$GodownsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacityGrams => $composableBuilder(
    column: $table.capacityGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$GodownsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GodownsTable> {
  $$GodownsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<int> get capacityGrams => $composableBuilder(
    column: $table.capacityGrams,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$GodownsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GodownsTable,
          Godown,
          $$GodownsTableFilterComposer,
          $$GodownsTableOrderingComposer,
          $$GodownsTableAnnotationComposer,
          $$GodownsTableCreateCompanionBuilder,
          $$GodownsTableUpdateCompanionBuilder,
          (Godown, BaseReferences<_$AppDatabase, $GodownsTable, Godown>),
          Godown,
          PrefetchHooks Function()
        > {
  $$GodownsTableTableManager(_$AppDatabase db, $GodownsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GodownsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GodownsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GodownsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> code = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<int?> capacityGrams = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GodownsCompanion(
                id: id,
                name: name,
                code: code,
                location: location,
                capacityGrams: capacityGrams,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                Value<String?> code = const Value.absent(),
                Value<String?> location = const Value.absent(),
                Value<int?> capacityGrams = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GodownsCompanion.insert(
                id: id,
                name: name,
                code: code,
                location: location,
                capacityGrams: capacityGrams,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GodownsTable, Godown>(table),
                  BaseReferences<_$AppDatabase, $GodownsTable, Godown>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GodownsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GodownsTable,
      Godown,
      $$GodownsTableFilterComposer,
      $$GodownsTableOrderingComposer,
      $$GodownsTableAnnotationComposer,
      $$GodownsTableCreateCompanionBuilder,
      $$GodownsTableUpdateCompanionBuilder,
      (Godown, BaseReferences<_$AppDatabase, $GodownsTable, Godown>),
      Godown,
      PrefetchHooks Function()
    >;
typedef $$CommoditiesTableCreateCompanionBuilder =
    CommoditiesCompanion Function({
      Value<String> id,
      required String name,
      Value<String?> urduName,
      Value<String?> sku,
      Value<int> defaultGramsPerMun,
      Value<int> defaultGramsPerBori,
      Value<int> defaultTareGramsPerBori,
      Value<int> defaultCommissionBps,
      Value<int> defaultRatePerMunPaisa,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CommoditiesTableUpdateCompanionBuilder =
    CommoditiesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> urduName,
      Value<String?> sku,
      Value<int> defaultGramsPerMun,
      Value<int> defaultGramsPerBori,
      Value<int> defaultTareGramsPerBori,
      Value<int> defaultCommissionBps,
      Value<int> defaultRatePerMunPaisa,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CommoditiesTableFilterComposer
    extends Composer<_$AppDatabase, $CommoditiesTable> {
  $$CommoditiesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sku => $composableBuilder(
    column: $table.sku,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultGramsPerMun => $composableBuilder(
    column: $table.defaultGramsPerMun,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultGramsPerBori => $composableBuilder(
    column: $table.defaultGramsPerBori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultTareGramsPerBori => $composableBuilder(
    column: $table.defaultTareGramsPerBori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultCommissionBps => $composableBuilder(
    column: $table.defaultCommissionBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRatePerMunPaisa => $composableBuilder(
    column: $table.defaultRatePerMunPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$CommoditiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CommoditiesTable> {
  $$CommoditiesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sku => $composableBuilder(
    column: $table.sku,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultGramsPerMun => $composableBuilder(
    column: $table.defaultGramsPerMun,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultGramsPerBori => $composableBuilder(
    column: $table.defaultGramsPerBori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultTareGramsPerBori => $composableBuilder(
    column: $table.defaultTareGramsPerBori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultCommissionBps => $composableBuilder(
    column: $table.defaultCommissionBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRatePerMunPaisa => $composableBuilder(
    column: $table.defaultRatePerMunPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$CommoditiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CommoditiesTable> {
  $$CommoditiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get urduName =>
      $composableBuilder(column: $table.urduName, builder: (column) => column);

  GeneratedColumn<String> get sku =>
      $composableBuilder(column: $table.sku, builder: (column) => column);

  GeneratedColumn<int> get defaultGramsPerMun => $composableBuilder(
    column: $table.defaultGramsPerMun,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultGramsPerBori => $composableBuilder(
    column: $table.defaultGramsPerBori,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultTareGramsPerBori => $composableBuilder(
    column: $table.defaultTareGramsPerBori,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultCommissionBps => $composableBuilder(
    column: $table.defaultCommissionBps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRatePerMunPaisa => $composableBuilder(
    column: $table.defaultRatePerMunPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CommoditiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CommoditiesTable,
          Commodity,
          $$CommoditiesTableFilterComposer,
          $$CommoditiesTableOrderingComposer,
          $$CommoditiesTableAnnotationComposer,
          $$CommoditiesTableCreateCompanionBuilder,
          $$CommoditiesTableUpdateCompanionBuilder,
          (
            Commodity,
            BaseReferences<_$AppDatabase, $CommoditiesTable, Commodity>,
          ),
          Commodity,
          PrefetchHooks Function()
        > {
  $$CommoditiesTableTableManager(_$AppDatabase db, $CommoditiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CommoditiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CommoditiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CommoditiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> urduName = const Value.absent(),
                Value<String?> sku = const Value.absent(),
                Value<int> defaultGramsPerMun = const Value.absent(),
                Value<int> defaultGramsPerBori = const Value.absent(),
                Value<int> defaultTareGramsPerBori = const Value.absent(),
                Value<int> defaultCommissionBps = const Value.absent(),
                Value<int> defaultRatePerMunPaisa = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommoditiesCompanion(
                id: id,
                name: name,
                urduName: urduName,
                sku: sku,
                defaultGramsPerMun: defaultGramsPerMun,
                defaultGramsPerBori: defaultGramsPerBori,
                defaultTareGramsPerBori: defaultTareGramsPerBori,
                defaultCommissionBps: defaultCommissionBps,
                defaultRatePerMunPaisa: defaultRatePerMunPaisa,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String name,
                Value<String?> urduName = const Value.absent(),
                Value<String?> sku = const Value.absent(),
                Value<int> defaultGramsPerMun = const Value.absent(),
                Value<int> defaultGramsPerBori = const Value.absent(),
                Value<int> defaultTareGramsPerBori = const Value.absent(),
                Value<int> defaultCommissionBps = const Value.absent(),
                Value<int> defaultRatePerMunPaisa = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CommoditiesCompanion.insert(
                id: id,
                name: name,
                urduName: urduName,
                sku: sku,
                defaultGramsPerMun: defaultGramsPerMun,
                defaultGramsPerBori: defaultGramsPerBori,
                defaultTareGramsPerBori: defaultTareGramsPerBori,
                defaultCommissionBps: defaultCommissionBps,
                defaultRatePerMunPaisa: defaultRatePerMunPaisa,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CommoditiesTable, Commodity>(table),
                  BaseReferences<_$AppDatabase, $CommoditiesTable, Commodity>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CommoditiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CommoditiesTable,
      Commodity,
      $$CommoditiesTableFilterComposer,
      $$CommoditiesTableOrderingComposer,
      $$CommoditiesTableAnnotationComposer,
      $$CommoditiesTableCreateCompanionBuilder,
      $$CommoditiesTableUpdateCompanionBuilder,
      (Commodity, BaseReferences<_$AppDatabase, $CommoditiesTable, Commodity>),
      Commodity,
      PrefetchHooks Function()
    >;
typedef $$ProductPackingsTableCreateCompanionBuilder =
    ProductPackingsCompanion Function({
      Value<String> id,
      required String commodityId,
      required String unitName,
      Value<String?> urduUnitName,
      Value<String> unitCode,
      required int weightGrams,
      Value<int> tareGrams,
      Value<int> ratePaisa,
      Value<bool> isDefault,
      Value<int> sortOrder,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ProductPackingsTableUpdateCompanionBuilder =
    ProductPackingsCompanion Function({
      Value<String> id,
      Value<String> commodityId,
      Value<String> unitName,
      Value<String?> urduUnitName,
      Value<String> unitCode,
      Value<int> weightGrams,
      Value<int> tareGrams,
      Value<int> ratePaisa,
      Value<bool> isDefault,
      Value<int> sortOrder,
      Value<bool> isActive,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ProductPackingsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductPackingsTable> {
  $$ProductPackingsTableFilterComposer({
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

  ColumnFilters<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get urduUnitName => $composableBuilder(
    column: $table.urduUnitName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tareGrams => $composableBuilder(
    column: $table.tareGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratePaisa => $composableBuilder(
    column: $table.ratePaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$ProductPackingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductPackingsTable> {
  $$ProductPackingsTableOrderingComposer({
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

  ColumnOrderings<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get urduUnitName => $composableBuilder(
    column: $table.urduUnitName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitCode => $composableBuilder(
    column: $table.unitCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tareGrams => $composableBuilder(
    column: $table.tareGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratePaisa => $composableBuilder(
    column: $table.ratePaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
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
}

class $$ProductPackingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductPackingsTable> {
  $$ProductPackingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitName =>
      $composableBuilder(column: $table.unitName, builder: (column) => column);

  GeneratedColumn<String> get urduUnitName => $composableBuilder(
    column: $table.urduUnitName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitCode =>
      $composableBuilder(column: $table.unitCode, builder: (column) => column);

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tareGrams =>
      $composableBuilder(column: $table.tareGrams, builder: (column) => column);

  GeneratedColumn<int> get ratePaisa =>
      $composableBuilder(column: $table.ratePaisa, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProductPackingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductPackingsTable,
          ProductPacking,
          $$ProductPackingsTableFilterComposer,
          $$ProductPackingsTableOrderingComposer,
          $$ProductPackingsTableAnnotationComposer,
          $$ProductPackingsTableCreateCompanionBuilder,
          $$ProductPackingsTableUpdateCompanionBuilder,
          (
            ProductPacking,
            BaseReferences<
              _$AppDatabase,
              $ProductPackingsTable,
              ProductPacking
            >,
          ),
          ProductPacking,
          PrefetchHooks Function()
        > {
  $$ProductPackingsTableTableManager(
    _$AppDatabase db,
    $ProductPackingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductPackingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductPackingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductPackingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> commodityId = const Value.absent(),
                Value<String> unitName = const Value.absent(),
                Value<String?> urduUnitName = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                Value<int> weightGrams = const Value.absent(),
                Value<int> tareGrams = const Value.absent(),
                Value<int> ratePaisa = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductPackingsCompanion(
                id: id,
                commodityId: commodityId,
                unitName: unitName,
                urduUnitName: urduUnitName,
                unitCode: unitCode,
                weightGrams: weightGrams,
                tareGrams: tareGrams,
                ratePaisa: ratePaisa,
                isDefault: isDefault,
                sortOrder: sortOrder,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String commodityId,
                required String unitName,
                Value<String?> urduUnitName = const Value.absent(),
                Value<String> unitCode = const Value.absent(),
                required int weightGrams,
                Value<int> tareGrams = const Value.absent(),
                Value<int> ratePaisa = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductPackingsCompanion.insert(
                id: id,
                commodityId: commodityId,
                unitName: unitName,
                urduUnitName: urduUnitName,
                unitCode: unitCode,
                weightGrams: weightGrams,
                tareGrams: tareGrams,
                ratePaisa: ratePaisa,
                isDefault: isDefault,
                sortOrder: sortOrder,
                isActive: isActive,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductPackingsTable, ProductPacking>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductPackingsTable,
                    ProductPacking
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductPackingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductPackingsTable,
      ProductPacking,
      $$ProductPackingsTableFilterComposer,
      $$ProductPackingsTableOrderingComposer,
      $$ProductPackingsTableAnnotationComposer,
      $$ProductPackingsTableCreateCompanionBuilder,
      $$ProductPackingsTableUpdateCompanionBuilder,
      (
        ProductPacking,
        BaseReferences<_$AppDatabase, $ProductPackingsTable, ProductPacking>,
      ),
      ProductPacking,
      PrefetchHooks Function()
    >;
typedef $$VouchersTableCreateCompanionBuilder = VouchersCompanion Function({
  Value<String> id,
  required String voucherNumber,
  required String voucherType,
  required String partyId,
  Value<String?> godownId,
  Value<int> subtotalPaisa,
  Value<int> commissionPaisa,
  Value<int> expensesPaisa,
  Value<int> discountPaisa,
  Value<int> totalPaisa,
  Value<int> paidPaisa,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> voucherDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$VouchersTableUpdateCompanionBuilder = VouchersCompanion Function({
  Value<String> id,
  Value<String> voucherNumber,
  Value<String> voucherType,
  Value<String> partyId,
  Value<String?> godownId,
  Value<int> subtotalPaisa,
  Value<int> commissionPaisa,
  Value<int> expensesPaisa,
  Value<int> discountPaisa,
  Value<int> totalPaisa,
  Value<int> paidPaisa,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> voucherDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$VouchersTableFilterComposer
    extends Composer<_$AppDatabase, $VouchersTable> {
  $$VouchersTableFilterComposer({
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

  ColumnFilters<String> get voucherNumber => $composableBuilder(
    column: $table.voucherNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voucherType => $composableBuilder(
    column: $table.voucherType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commissionPaisa => $composableBuilder(
    column: $table.commissionPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expensesPaisa => $composableBuilder(
    column: $table.expensesPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPaisa => $composableBuilder(
    column: $table.totalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidPaisa => $composableBuilder(
    column: $table.paidPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get voucherDate => $composableBuilder(
    column: $table.voucherDate,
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
}

class $$VouchersTableOrderingComposer
    extends Composer<_$AppDatabase, $VouchersTable> {
  $$VouchersTableOrderingComposer({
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

  ColumnOrderings<String> get voucherNumber => $composableBuilder(
    column: $table.voucherNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voucherType => $composableBuilder(
    column: $table.voucherType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commissionPaisa => $composableBuilder(
    column: $table.commissionPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expensesPaisa => $composableBuilder(
    column: $table.expensesPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPaisa => $composableBuilder(
    column: $table.totalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidPaisa => $composableBuilder(
    column: $table.paidPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get voucherDate => $composableBuilder(
    column: $table.voucherDate,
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
}

class $$VouchersTableAnnotationComposer
    extends Composer<_$AppDatabase, $VouchersTable> {
  $$VouchersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get voucherNumber => $composableBuilder(
    column: $table.voucherNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get voucherType => $composableBuilder(
    column: $table.voucherType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commissionPaisa => $composableBuilder(
    column: $table.commissionPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expensesPaisa => $composableBuilder(
    column: $table.expensesPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPaisa => $composableBuilder(
    column: $table.totalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidPaisa =>
      $composableBuilder(column: $table.paidPaisa, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get voucherDate => $composableBuilder(
    column: $table.voucherDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VouchersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VouchersTable,
          Voucher,
          $$VouchersTableFilterComposer,
          $$VouchersTableOrderingComposer,
          $$VouchersTableAnnotationComposer,
          $$VouchersTableCreateCompanionBuilder,
          $$VouchersTableUpdateCompanionBuilder,
          (Voucher, BaseReferences<_$AppDatabase, $VouchersTable, Voucher>),
          Voucher,
          PrefetchHooks Function()
        > {
  $$VouchersTableTableManager(_$AppDatabase db, $VouchersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VouchersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VouchersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VouchersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> voucherNumber = const Value.absent(),
                Value<String> voucherType = const Value.absent(),
                Value<String> partyId = const Value.absent(),
                Value<String?> godownId = const Value.absent(),
                Value<int> subtotalPaisa = const Value.absent(),
                Value<int> commissionPaisa = const Value.absent(),
                Value<int> expensesPaisa = const Value.absent(),
                Value<int> discountPaisa = const Value.absent(),
                Value<int> totalPaisa = const Value.absent(),
                Value<int> paidPaisa = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> voucherDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VouchersCompanion(
                id: id,
                voucherNumber: voucherNumber,
                voucherType: voucherType,
                partyId: partyId,
                godownId: godownId,
                subtotalPaisa: subtotalPaisa,
                commissionPaisa: commissionPaisa,
                expensesPaisa: expensesPaisa,
                discountPaisa: discountPaisa,
                totalPaisa: totalPaisa,
                paidPaisa: paidPaisa,
                status: status,
                notes: notes,
                voucherDate: voucherDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String voucherNumber,
                required String voucherType,
                required String partyId,
                Value<String?> godownId = const Value.absent(),
                Value<int> subtotalPaisa = const Value.absent(),
                Value<int> commissionPaisa = const Value.absent(),
                Value<int> expensesPaisa = const Value.absent(),
                Value<int> discountPaisa = const Value.absent(),
                Value<int> totalPaisa = const Value.absent(),
                Value<int> paidPaisa = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> voucherDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VouchersCompanion.insert(
                id: id,
                voucherNumber: voucherNumber,
                voucherType: voucherType,
                partyId: partyId,
                godownId: godownId,
                subtotalPaisa: subtotalPaisa,
                commissionPaisa: commissionPaisa,
                expensesPaisa: expensesPaisa,
                discountPaisa: discountPaisa,
                totalPaisa: totalPaisa,
                paidPaisa: paidPaisa,
                status: status,
                notes: notes,
                voucherDate: voucherDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VouchersTable, Voucher>(table),
                  BaseReferences<_$AppDatabase, $VouchersTable, Voucher>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VouchersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VouchersTable,
      Voucher,
      $$VouchersTableFilterComposer,
      $$VouchersTableOrderingComposer,
      $$VouchersTableAnnotationComposer,
      $$VouchersTableCreateCompanionBuilder,
      $$VouchersTableUpdateCompanionBuilder,
      (Voucher, BaseReferences<_$AppDatabase, $VouchersTable, Voucher>),
      Voucher,
      PrefetchHooks Function()
    >;
typedef $$VoucherItemsTableCreateCompanionBuilder =
    VoucherItemsCompanion Function({
      Value<String> id,
      required String voucherId,
      required String commodityId,
      Value<String?> godownId,
      Value<int> boriCount,
      Value<int> gramsPerBori,
      required int grossWeightGrams,
      Value<int> tareGrams,
      required int netWeightGrams,
      required int ratePerMunPaisa,
      Value<int> gramsPerMun,
      required int lineTotalPaisa,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$VoucherItemsTableUpdateCompanionBuilder =
    VoucherItemsCompanion Function({
      Value<String> id,
      Value<String> voucherId,
      Value<String> commodityId,
      Value<String?> godownId,
      Value<int> boriCount,
      Value<int> gramsPerBori,
      Value<int> grossWeightGrams,
      Value<int> tareGrams,
      Value<int> netWeightGrams,
      Value<int> ratePerMunPaisa,
      Value<int> gramsPerMun,
      Value<int> lineTotalPaisa,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$VoucherItemsTableFilterComposer
    extends Composer<_$AppDatabase, $VoucherItemsTable> {
  $$VoucherItemsTableFilterComposer({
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

  ColumnFilters<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get boriCount => $composableBuilder(
    column: $table.boriCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gramsPerBori => $composableBuilder(
    column: $table.gramsPerBori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tareGrams => $composableBuilder(
    column: $table.tareGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gramsPerMun => $composableBuilder(
    column: $table.gramsPerMun,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VoucherItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $VoucherItemsTable> {
  $$VoucherItemsTableOrderingComposer({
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

  ColumnOrderings<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get boriCount => $composableBuilder(
    column: $table.boriCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gramsPerBori => $composableBuilder(
    column: $table.gramsPerBori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tareGrams => $composableBuilder(
    column: $table.tareGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gramsPerMun => $composableBuilder(
    column: $table.gramsPerMun,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoucherItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoucherItemsTable> {
  $$VoucherItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get voucherId =>
      $composableBuilder(column: $table.voucherId, builder: (column) => column);

  GeneratedColumn<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<int> get boriCount =>
      $composableBuilder(column: $table.boriCount, builder: (column) => column);

  GeneratedColumn<int> get gramsPerBori => $composableBuilder(
    column: $table.gramsPerBori,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tareGrams =>
      $composableBuilder(column: $table.tareGrams, builder: (column) => column);

  GeneratedColumn<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gramsPerMun => $composableBuilder(
    column: $table.gramsPerMun,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$VoucherItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoucherItemsTable,
          VoucherItem,
          $$VoucherItemsTableFilterComposer,
          $$VoucherItemsTableOrderingComposer,
          $$VoucherItemsTableAnnotationComposer,
          $$VoucherItemsTableCreateCompanionBuilder,
          $$VoucherItemsTableUpdateCompanionBuilder,
          (
            VoucherItem,
            BaseReferences<_$AppDatabase, $VoucherItemsTable, VoucherItem>,
          ),
          VoucherItem,
          PrefetchHooks Function()
        > {
  $$VoucherItemsTableTableManager(_$AppDatabase db, $VoucherItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoucherItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoucherItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoucherItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> voucherId = const Value.absent(),
                Value<String> commodityId = const Value.absent(),
                Value<String?> godownId = const Value.absent(),
                Value<int> boriCount = const Value.absent(),
                Value<int> gramsPerBori = const Value.absent(),
                Value<int> grossWeightGrams = const Value.absent(),
                Value<int> tareGrams = const Value.absent(),
                Value<int> netWeightGrams = const Value.absent(),
                Value<int> ratePerMunPaisa = const Value.absent(),
                Value<int> gramsPerMun = const Value.absent(),
                Value<int> lineTotalPaisa = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoucherItemsCompanion(
                id: id,
                voucherId: voucherId,
                commodityId: commodityId,
                godownId: godownId,
                boriCount: boriCount,
                gramsPerBori: gramsPerBori,
                grossWeightGrams: grossWeightGrams,
                tareGrams: tareGrams,
                netWeightGrams: netWeightGrams,
                ratePerMunPaisa: ratePerMunPaisa,
                gramsPerMun: gramsPerMun,
                lineTotalPaisa: lineTotalPaisa,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String voucherId,
                required String commodityId,
                Value<String?> godownId = const Value.absent(),
                Value<int> boriCount = const Value.absent(),
                Value<int> gramsPerBori = const Value.absent(),
                required int grossWeightGrams,
                Value<int> tareGrams = const Value.absent(),
                required int netWeightGrams,
                required int ratePerMunPaisa,
                Value<int> gramsPerMun = const Value.absent(),
                required int lineTotalPaisa,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoucherItemsCompanion.insert(
                id: id,
                voucherId: voucherId,
                commodityId: commodityId,
                godownId: godownId,
                boriCount: boriCount,
                gramsPerBori: gramsPerBori,
                grossWeightGrams: grossWeightGrams,
                tareGrams: tareGrams,
                netWeightGrams: netWeightGrams,
                ratePerMunPaisa: ratePerMunPaisa,
                gramsPerMun: gramsPerMun,
                lineTotalPaisa: lineTotalPaisa,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VoucherItemsTable, VoucherItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VoucherItemsTable,
                    VoucherItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VoucherItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoucherItemsTable,
      VoucherItem,
      $$VoucherItemsTableFilterComposer,
      $$VoucherItemsTableOrderingComposer,
      $$VoucherItemsTableAnnotationComposer,
      $$VoucherItemsTableCreateCompanionBuilder,
      $$VoucherItemsTableUpdateCompanionBuilder,
      (
        VoucherItem,
        BaseReferences<_$AppDatabase, $VoucherItemsTable, VoucherItem>,
      ),
      VoucherItem,
      PrefetchHooks Function()
    >;
typedef $$StockMovementsTableCreateCompanionBuilder =
    StockMovementsCompanion Function({
      Value<String> id,
      required String godownId,
      required String commodityId,
      Value<String?> partyId,
      Value<String?> voucherId,
      required String movementType,
      Value<int> boriDelta,
      required int weightGramsDelta,
      Value<int> ratePerMunPaisa,
      Value<String?> notes,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$StockMovementsTableUpdateCompanionBuilder =
    StockMovementsCompanion Function({
      Value<String> id,
      Value<String> godownId,
      Value<String> commodityId,
      Value<String?> partyId,
      Value<String?> voucherId,
      Value<String> movementType,
      Value<int> boriDelta,
      Value<int> weightGramsDelta,
      Value<int> ratePerMunPaisa,
      Value<String?> notes,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$StockMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableFilterComposer({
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

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get boriDelta => $composableBuilder(
    column: $table.boriDelta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightGramsDelta => $composableBuilder(
    column: $table.weightGramsDelta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StockMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableOrderingComposer({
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

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get boriDelta => $composableBuilder(
    column: $table.boriDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGramsDelta => $composableBuilder(
    column: $table.weightGramsDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StockMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get voucherId =>
      $composableBuilder(column: $table.voucherId, builder: (column) => column);

  GeneratedColumn<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get boriDelta =>
      $composableBuilder(column: $table.boriDelta, builder: (column) => column);

  GeneratedColumn<int> get weightGramsDelta => $composableBuilder(
    column: $table.weightGramsDelta,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ratePerMunPaisa => $composableBuilder(
    column: $table.ratePerMunPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$StockMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockMovementsTable,
          StockMovement,
          $$StockMovementsTableFilterComposer,
          $$StockMovementsTableOrderingComposer,
          $$StockMovementsTableAnnotationComposer,
          $$StockMovementsTableCreateCompanionBuilder,
          $$StockMovementsTableUpdateCompanionBuilder,
          (
            StockMovement,
            BaseReferences<_$AppDatabase, $StockMovementsTable, StockMovement>,
          ),
          StockMovement,
          PrefetchHooks Function()
        > {
  $$StockMovementsTableTableManager(
    _$AppDatabase db,
    $StockMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockMovementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> godownId = const Value.absent(),
                Value<String> commodityId = const Value.absent(),
                Value<String?> partyId = const Value.absent(),
                Value<String?> voucherId = const Value.absent(),
                Value<String> movementType = const Value.absent(),
                Value<int> boriDelta = const Value.absent(),
                Value<int> weightGramsDelta = const Value.absent(),
                Value<int> ratePerMunPaisa = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockMovementsCompanion(
                id: id,
                godownId: godownId,
                commodityId: commodityId,
                partyId: partyId,
                voucherId: voucherId,
                movementType: movementType,
                boriDelta: boriDelta,
                weightGramsDelta: weightGramsDelta,
                ratePerMunPaisa: ratePerMunPaisa,
                notes: notes,
                occurredAt: occurredAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String godownId,
                required String commodityId,
                Value<String?> partyId = const Value.absent(),
                Value<String?> voucherId = const Value.absent(),
                required String movementType,
                Value<int> boriDelta = const Value.absent(),
                required int weightGramsDelta,
                Value<int> ratePerMunPaisa = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockMovementsCompanion.insert(
                id: id,
                godownId: godownId,
                commodityId: commodityId,
                partyId: partyId,
                voucherId: voucherId,
                movementType: movementType,
                boriDelta: boriDelta,
                weightGramsDelta: weightGramsDelta,
                ratePerMunPaisa: ratePerMunPaisa,
                notes: notes,
                occurredAt: occurredAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockMovementsTable, StockMovement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StockMovementsTable,
                    StockMovement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StockMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockMovementsTable,
      StockMovement,
      $$StockMovementsTableFilterComposer,
      $$StockMovementsTableOrderingComposer,
      $$StockMovementsTableAnnotationComposer,
      $$StockMovementsTableCreateCompanionBuilder,
      $$StockMovementsTableUpdateCompanionBuilder,
      (
        StockMovement,
        BaseReferences<_$AppDatabase, $StockMovementsTable, StockMovement>,
      ),
      StockMovement,
      PrefetchHooks Function()
    >;
typedef $$LedgerEntriesTableCreateCompanionBuilder =
    LedgerEntriesCompanion Function({
      Value<String> id,
      required String partyId,
      Value<String?> voucherId,
      required String entryType,
      Value<int> debitPaisa,
      Value<int> creditPaisa,
      Value<String?> paymentMethod,
      Value<String?> description,
      Value<DateTime> entryDate,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$LedgerEntriesTableUpdateCompanionBuilder =
    LedgerEntriesCompanion Function({
      Value<String> id,
      Value<String> partyId,
      Value<String?> voucherId,
      Value<String> entryType,
      Value<int> debitPaisa,
      Value<int> creditPaisa,
      Value<String?> paymentMethod,
      Value<String?> description,
      Value<DateTime> entryDate,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LedgerEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableFilterComposer({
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

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LedgerEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LedgerEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LedgerEntriesTable> {
  $$LedgerEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get voucherId =>
      $composableBuilder(column: $table.voucherId, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get entryDate =>
      $composableBuilder(column: $table.entryDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LedgerEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LedgerEntriesTable,
          LedgerEntry,
          $$LedgerEntriesTableFilterComposer,
          $$LedgerEntriesTableOrderingComposer,
          $$LedgerEntriesTableAnnotationComposer,
          $$LedgerEntriesTableCreateCompanionBuilder,
          $$LedgerEntriesTableUpdateCompanionBuilder,
          (
            LedgerEntry,
            BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntry>,
          ),
          LedgerEntry,
          PrefetchHooks Function()
        > {
  $$LedgerEntriesTableTableManager(_$AppDatabase db, $LedgerEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LedgerEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LedgerEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LedgerEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> partyId = const Value.absent(),
                Value<String?> voucherId = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<int> debitPaisa = const Value.absent(),
                Value<int> creditPaisa = const Value.absent(),
                Value<String?> paymentMethod = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion(
                id: id,
                partyId: partyId,
                voucherId: voucherId,
                entryType: entryType,
                debitPaisa: debitPaisa,
                creditPaisa: creditPaisa,
                paymentMethod: paymentMethod,
                description: description,
                entryDate: entryDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String partyId,
                Value<String?> voucherId = const Value.absent(),
                required String entryType,
                Value<int> debitPaisa = const Value.absent(),
                Value<int> creditPaisa = const Value.absent(),
                Value<String?> paymentMethod = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgerEntriesCompanion.insert(
                id: id,
                partyId: partyId,
                voucherId: voucherId,
                entryType: entryType,
                debitPaisa: debitPaisa,
                creditPaisa: creditPaisa,
                paymentMethod: paymentMethod,
                description: description,
                entryDate: entryDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LedgerEntriesTable, LedgerEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LedgerEntriesTable,
                    LedgerEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LedgerEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LedgerEntriesTable,
      LedgerEntry,
      $$LedgerEntriesTableFilterComposer,
      $$LedgerEntriesTableOrderingComposer,
      $$LedgerEntriesTableAnnotationComposer,
      $$LedgerEntriesTableCreateCompanionBuilder,
      $$LedgerEntriesTableUpdateCompanionBuilder,
      (
        LedgerEntry,
        BaseReferences<_$AppDatabase, $LedgerEntriesTable, LedgerEntry>,
      ),
      LedgerEntry,
      PrefetchHooks Function()
    >;
typedef $$InvoicesTableCreateCompanionBuilder = InvoicesCompanion Function({
  Value<String> id,
  required String invoiceNumber,
  Value<String> invoiceMode,
  Value<String> transactionType,
  required String partyId,
  Value<String?> godownId,
  Value<int> subtotalPaisa,
  Value<int> arhatCommissionBps,
  Value<int> arhatCommissionPaisa,
  Value<int> mazdooriPaisa,
  Value<int> kirayaPaisa,
  Value<int> discountPaisa,
  Value<int> netTotalPaisa,
  Value<int> paidPaisa,
  Value<String> paymentMethod,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> invoiceDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$InvoicesTableUpdateCompanionBuilder = InvoicesCompanion Function({
  Value<String> id,
  Value<String> invoiceNumber,
  Value<String> invoiceMode,
  Value<String> transactionType,
  Value<String> partyId,
  Value<String?> godownId,
  Value<int> subtotalPaisa,
  Value<int> arhatCommissionBps,
  Value<int> arhatCommissionPaisa,
  Value<int> mazdooriPaisa,
  Value<int> kirayaPaisa,
  Value<int> discountPaisa,
  Value<int> netTotalPaisa,
  Value<int> paidPaisa,
  Value<String> paymentMethod,
  Value<String> status,
  Value<String?> notes,
  Value<DateTime> invoiceDate,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$InvoicesTableFilterComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableFilterComposer({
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

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceMode => $composableBuilder(
    column: $table.invoiceMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get arhatCommissionBps => $composableBuilder(
    column: $table.arhatCommissionBps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get arhatCommissionPaisa => $composableBuilder(
    column: $table.arhatCommissionPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mazdooriPaisa => $composableBuilder(
    column: $table.mazdooriPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kirayaPaisa => $composableBuilder(
    column: $table.kirayaPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netTotalPaisa => $composableBuilder(
    column: $table.netTotalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidPaisa => $composableBuilder(
    column: $table.paidPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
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
}

class $$InvoicesTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableOrderingComposer({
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

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceMode => $composableBuilder(
    column: $table.invoiceMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get arhatCommissionBps => $composableBuilder(
    column: $table.arhatCommissionBps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get arhatCommissionPaisa => $composableBuilder(
    column: $table.arhatCommissionPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mazdooriPaisa => $composableBuilder(
    column: $table.mazdooriPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kirayaPaisa => $composableBuilder(
    column: $table.kirayaPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netTotalPaisa => $composableBuilder(
    column: $table.netTotalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidPaisa => $composableBuilder(
    column: $table.paidPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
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
}

class $$InvoicesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoicesTable> {
  $$InvoicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoiceMode => $composableBuilder(
    column: $table.invoiceMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<int> get subtotalPaisa => $composableBuilder(
    column: $table.subtotalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get arhatCommissionBps => $composableBuilder(
    column: $table.arhatCommissionBps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get arhatCommissionPaisa => $composableBuilder(
    column: $table.arhatCommissionPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mazdooriPaisa => $composableBuilder(
    column: $table.mazdooriPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kirayaPaisa => $composableBuilder(
    column: $table.kirayaPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountPaisa => $composableBuilder(
    column: $table.discountPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netTotalPaisa => $composableBuilder(
    column: $table.netTotalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidPaisa =>
      $composableBuilder(column: $table.paidPaisa, builder: (column) => column);

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$InvoicesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvoicesTable,
          Invoice,
          $$InvoicesTableFilterComposer,
          $$InvoicesTableOrderingComposer,
          $$InvoicesTableAnnotationComposer,
          $$InvoicesTableCreateCompanionBuilder,
          $$InvoicesTableUpdateCompanionBuilder,
          (Invoice, BaseReferences<_$AppDatabase, $InvoicesTable, Invoice>),
          Invoice,
          PrefetchHooks Function()
        > {
  $$InvoicesTableTableManager(_$AppDatabase db, $InvoicesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> invoiceNumber = const Value.absent(),
                Value<String> invoiceMode = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String> partyId = const Value.absent(),
                Value<String?> godownId = const Value.absent(),
                Value<int> subtotalPaisa = const Value.absent(),
                Value<int> arhatCommissionBps = const Value.absent(),
                Value<int> arhatCommissionPaisa = const Value.absent(),
                Value<int> mazdooriPaisa = const Value.absent(),
                Value<int> kirayaPaisa = const Value.absent(),
                Value<int> discountPaisa = const Value.absent(),
                Value<int> netTotalPaisa = const Value.absent(),
                Value<int> paidPaisa = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> invoiceDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoicesCompanion(
                id: id,
                invoiceNumber: invoiceNumber,
                invoiceMode: invoiceMode,
                transactionType: transactionType,
                partyId: partyId,
                godownId: godownId,
                subtotalPaisa: subtotalPaisa,
                arhatCommissionBps: arhatCommissionBps,
                arhatCommissionPaisa: arhatCommissionPaisa,
                mazdooriPaisa: mazdooriPaisa,
                kirayaPaisa: kirayaPaisa,
                discountPaisa: discountPaisa,
                netTotalPaisa: netTotalPaisa,
                paidPaisa: paidPaisa,
                paymentMethod: paymentMethod,
                status: status,
                notes: notes,
                invoiceDate: invoiceDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String invoiceNumber,
                Value<String> invoiceMode = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                required String partyId,
                Value<String?> godownId = const Value.absent(),
                Value<int> subtotalPaisa = const Value.absent(),
                Value<int> arhatCommissionBps = const Value.absent(),
                Value<int> arhatCommissionPaisa = const Value.absent(),
                Value<int> mazdooriPaisa = const Value.absent(),
                Value<int> kirayaPaisa = const Value.absent(),
                Value<int> discountPaisa = const Value.absent(),
                Value<int> netTotalPaisa = const Value.absent(),
                Value<int> paidPaisa = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> invoiceDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoicesCompanion.insert(
                id: id,
                invoiceNumber: invoiceNumber,
                invoiceMode: invoiceMode,
                transactionType: transactionType,
                partyId: partyId,
                godownId: godownId,
                subtotalPaisa: subtotalPaisa,
                arhatCommissionBps: arhatCommissionBps,
                arhatCommissionPaisa: arhatCommissionPaisa,
                mazdooriPaisa: mazdooriPaisa,
                kirayaPaisa: kirayaPaisa,
                discountPaisa: discountPaisa,
                netTotalPaisa: netTotalPaisa,
                paidPaisa: paidPaisa,
                paymentMethod: paymentMethod,
                status: status,
                notes: notes,
                invoiceDate: invoiceDate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InvoicesTable, Invoice>(table),
                  BaseReferences<_$AppDatabase, $InvoicesTable, Invoice>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InvoicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvoicesTable,
      Invoice,
      $$InvoicesTableFilterComposer,
      $$InvoicesTableOrderingComposer,
      $$InvoicesTableAnnotationComposer,
      $$InvoicesTableCreateCompanionBuilder,
      $$InvoicesTableUpdateCompanionBuilder,
      (Invoice, BaseReferences<_$AppDatabase, $InvoicesTable, Invoice>),
      Invoice,
      PrefetchHooks Function()
    >;
typedef $$InvoiceItemsTableCreateCompanionBuilder =
    InvoiceItemsCompanion Function({
      Value<String> id,
      required String invoiceId,
      required String commodityId,
      Value<String?> packingId,
      required String godownId,
      Value<String> unitMode,
      required String unitLabel,
      Value<int> boriCount,
      Value<int> quantityMilli,
      required int grossWeightGrams,
      Value<int> kaatTareGrams,
      required int netWeightGrams,
      required int ratePaisa,
      Value<int> rateUnitGrams,
      required int lineTotalPaisa,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$InvoiceItemsTableUpdateCompanionBuilder =
    InvoiceItemsCompanion Function({
      Value<String> id,
      Value<String> invoiceId,
      Value<String> commodityId,
      Value<String?> packingId,
      Value<String> godownId,
      Value<String> unitMode,
      Value<String> unitLabel,
      Value<int> boriCount,
      Value<int> quantityMilli,
      Value<int> grossWeightGrams,
      Value<int> kaatTareGrams,
      Value<int> netWeightGrams,
      Value<int> ratePaisa,
      Value<int> rateUnitGrams,
      Value<int> lineTotalPaisa,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$InvoiceItemsTableFilterComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableFilterComposer({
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

  ColumnFilters<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packingId => $composableBuilder(
    column: $table.packingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitMode => $composableBuilder(
    column: $table.unitMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitLabel => $composableBuilder(
    column: $table.unitLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get boriCount => $composableBuilder(
    column: $table.boriCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kaatTareGrams => $composableBuilder(
    column: $table.kaatTareGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratePaisa => $composableBuilder(
    column: $table.ratePaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rateUnitGrams => $composableBuilder(
    column: $table.rateUnitGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InvoiceItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableOrderingComposer({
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

  ColumnOrderings<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packingId => $composableBuilder(
    column: $table.packingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitMode => $composableBuilder(
    column: $table.unitMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitLabel => $composableBuilder(
    column: $table.unitLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get boriCount => $composableBuilder(
    column: $table.boriCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kaatTareGrams => $composableBuilder(
    column: $table.kaatTareGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratePaisa => $composableBuilder(
    column: $table.ratePaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rateUnitGrams => $composableBuilder(
    column: $table.rateUnitGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InvoiceItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoiceItemsTable> {
  $$InvoiceItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);

  GeneratedColumn<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packingId =>
      $composableBuilder(column: $table.packingId, builder: (column) => column);

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<String> get unitMode =>
      $composableBuilder(column: $table.unitMode, builder: (column) => column);

  GeneratedColumn<String> get unitLabel =>
      $composableBuilder(column: $table.unitLabel, builder: (column) => column);

  GeneratedColumn<int> get boriCount =>
      $composableBuilder(column: $table.boriCount, builder: (column) => column);

  GeneratedColumn<int> get quantityMilli => $composableBuilder(
    column: $table.quantityMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossWeightGrams => $composableBuilder(
    column: $table.grossWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kaatTareGrams => $composableBuilder(
    column: $table.kaatTareGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netWeightGrams => $composableBuilder(
    column: $table.netWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ratePaisa =>
      $composableBuilder(column: $table.ratePaisa, builder: (column) => column);

  GeneratedColumn<int> get rateUnitGrams => $composableBuilder(
    column: $table.rateUnitGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineTotalPaisa => $composableBuilder(
    column: $table.lineTotalPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InvoiceItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvoiceItemsTable,
          InvoiceItem,
          $$InvoiceItemsTableFilterComposer,
          $$InvoiceItemsTableOrderingComposer,
          $$InvoiceItemsTableAnnotationComposer,
          $$InvoiceItemsTableCreateCompanionBuilder,
          $$InvoiceItemsTableUpdateCompanionBuilder,
          (
            InvoiceItem,
            BaseReferences<_$AppDatabase, $InvoiceItemsTable, InvoiceItem>,
          ),
          InvoiceItem,
          PrefetchHooks Function()
        > {
  $$InvoiceItemsTableTableManager(_$AppDatabase db, $InvoiceItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoiceItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoiceItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InvoiceItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> invoiceId = const Value.absent(),
                Value<String> commodityId = const Value.absent(),
                Value<String?> packingId = const Value.absent(),
                Value<String> godownId = const Value.absent(),
                Value<String> unitMode = const Value.absent(),
                Value<String> unitLabel = const Value.absent(),
                Value<int> boriCount = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                Value<int> grossWeightGrams = const Value.absent(),
                Value<int> kaatTareGrams = const Value.absent(),
                Value<int> netWeightGrams = const Value.absent(),
                Value<int> ratePaisa = const Value.absent(),
                Value<int> rateUnitGrams = const Value.absent(),
                Value<int> lineTotalPaisa = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoiceItemsCompanion(
                id: id,
                invoiceId: invoiceId,
                commodityId: commodityId,
                packingId: packingId,
                godownId: godownId,
                unitMode: unitMode,
                unitLabel: unitLabel,
                boriCount: boriCount,
                quantityMilli: quantityMilli,
                grossWeightGrams: grossWeightGrams,
                kaatTareGrams: kaatTareGrams,
                netWeightGrams: netWeightGrams,
                ratePaisa: ratePaisa,
                rateUnitGrams: rateUnitGrams,
                lineTotalPaisa: lineTotalPaisa,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String invoiceId,
                required String commodityId,
                Value<String?> packingId = const Value.absent(),
                required String godownId,
                Value<String> unitMode = const Value.absent(),
                required String unitLabel,
                Value<int> boriCount = const Value.absent(),
                Value<int> quantityMilli = const Value.absent(),
                required int grossWeightGrams,
                Value<int> kaatTareGrams = const Value.absent(),
                required int netWeightGrams,
                required int ratePaisa,
                Value<int> rateUnitGrams = const Value.absent(),
                required int lineTotalPaisa,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoiceItemsCompanion.insert(
                id: id,
                invoiceId: invoiceId,
                commodityId: commodityId,
                packingId: packingId,
                godownId: godownId,
                unitMode: unitMode,
                unitLabel: unitLabel,
                boriCount: boriCount,
                quantityMilli: quantityMilli,
                grossWeightGrams: grossWeightGrams,
                kaatTareGrams: kaatTareGrams,
                netWeightGrams: netWeightGrams,
                ratePaisa: ratePaisa,
                rateUnitGrams: rateUnitGrams,
                lineTotalPaisa: lineTotalPaisa,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InvoiceItemsTable, InvoiceItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InvoiceItemsTable,
                    InvoiceItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InvoiceItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvoiceItemsTable,
      InvoiceItem,
      $$InvoiceItemsTableFilterComposer,
      $$InvoiceItemsTableOrderingComposer,
      $$InvoiceItemsTableAnnotationComposer,
      $$InvoiceItemsTableCreateCompanionBuilder,
      $$InvoiceItemsTableUpdateCompanionBuilder,
      (
        InvoiceItem,
        BaseReferences<_$AppDatabase, $InvoiceItemsTable, InvoiceItem>,
      ),
      InvoiceItem,
      PrefetchHooks Function()
    >;
typedef $$KhataEntriesTableCreateCompanionBuilder =
    KhataEntriesCompanion Function({
      Value<String> id,
      required String partyId,
      Value<String?> invoiceId,
      Value<String?> voucherId,
      required String entryType,
      Value<int> debitPaisa,
      Value<int> creditPaisa,
      Value<String?> paymentMethod,
      Value<String?> description,
      Value<DateTime> entryDate,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$KhataEntriesTableUpdateCompanionBuilder =
    KhataEntriesCompanion Function({
      Value<String> id,
      Value<String> partyId,
      Value<String?> invoiceId,
      Value<String?> voucherId,
      Value<String> entryType,
      Value<int> debitPaisa,
      Value<int> creditPaisa,
      Value<String?> paymentMethod,
      Value<String?> description,
      Value<DateTime> entryDate,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$KhataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $KhataEntriesTable> {
  $$KhataEntriesTableFilterComposer({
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

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KhataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $KhataEntriesTable> {
  $$KhataEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voucherId => $composableBuilder(
    column: $table.voucherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get entryDate => $composableBuilder(
    column: $table.entryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KhataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KhataEntriesTable> {
  $$KhataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);

  GeneratedColumn<String> get voucherId =>
      $composableBuilder(column: $table.voucherId, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<int> get debitPaisa => $composableBuilder(
    column: $table.debitPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditPaisa => $composableBuilder(
    column: $table.creditPaisa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get entryDate =>
      $composableBuilder(column: $table.entryDate, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$KhataEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KhataEntriesTable,
          KhataEntry,
          $$KhataEntriesTableFilterComposer,
          $$KhataEntriesTableOrderingComposer,
          $$KhataEntriesTableAnnotationComposer,
          $$KhataEntriesTableCreateCompanionBuilder,
          $$KhataEntriesTableUpdateCompanionBuilder,
          (
            KhataEntry,
            BaseReferences<_$AppDatabase, $KhataEntriesTable, KhataEntry>,
          ),
          KhataEntry,
          PrefetchHooks Function()
        > {
  $$KhataEntriesTableTableManager(_$AppDatabase db, $KhataEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KhataEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KhataEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KhataEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> partyId = const Value.absent(),
                Value<String?> invoiceId = const Value.absent(),
                Value<String?> voucherId = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<int> debitPaisa = const Value.absent(),
                Value<int> creditPaisa = const Value.absent(),
                Value<String?> paymentMethod = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhataEntriesCompanion(
                id: id,
                partyId: partyId,
                invoiceId: invoiceId,
                voucherId: voucherId,
                entryType: entryType,
                debitPaisa: debitPaisa,
                creditPaisa: creditPaisa,
                paymentMethod: paymentMethod,
                description: description,
                entryDate: entryDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String partyId,
                Value<String?> invoiceId = const Value.absent(),
                Value<String?> voucherId = const Value.absent(),
                required String entryType,
                Value<int> debitPaisa = const Value.absent(),
                Value<int> creditPaisa = const Value.absent(),
                Value<String?> paymentMethod = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> entryDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KhataEntriesCompanion.insert(
                id: id,
                partyId: partyId,
                invoiceId: invoiceId,
                voucherId: voucherId,
                entryType: entryType,
                debitPaisa: debitPaisa,
                creditPaisa: creditPaisa,
                paymentMethod: paymentMethod,
                description: description,
                entryDate: entryDate,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KhataEntriesTable, KhataEntry>(table),
                  BaseReferences<_$AppDatabase, $KhataEntriesTable, KhataEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KhataEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KhataEntriesTable,
      KhataEntry,
      $$KhataEntriesTableFilterComposer,
      $$KhataEntriesTableOrderingComposer,
      $$KhataEntriesTableAnnotationComposer,
      $$KhataEntriesTableCreateCompanionBuilder,
      $$KhataEntriesTableUpdateCompanionBuilder,
      (
        KhataEntry,
        BaseReferences<_$AppDatabase, $KhataEntriesTable, KhataEntry>,
      ),
      KhataEntry,
      PrefetchHooks Function()
    >;
typedef $$BardanaMovementsTableCreateCompanionBuilder =
    BardanaMovementsCompanion Function({
      Value<String> id,
      required String partyId,
      Value<String?> godownId,
      Value<String?> invoiceId,
      Value<String?> commodityId,
      Value<String?> packingId,
      required String bardanaType,
      required int quantityDelta,
      required String movementType,
      Value<int> unitValuePaisa,
      Value<String?> notes,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$BardanaMovementsTableUpdateCompanionBuilder =
    BardanaMovementsCompanion Function({
      Value<String> id,
      Value<String> partyId,
      Value<String?> godownId,
      Value<String?> invoiceId,
      Value<String?> commodityId,
      Value<String?> packingId,
      Value<String> bardanaType,
      Value<int> quantityDelta,
      Value<String> movementType,
      Value<int> unitValuePaisa,
      Value<String?> notes,
      Value<DateTime> occurredAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$BardanaMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $BardanaMovementsTable> {
  $$BardanaMovementsTableFilterComposer({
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

  ColumnFilters<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get packingId => $composableBuilder(
    column: $table.packingId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bardanaType => $composableBuilder(
    column: $table.bardanaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantityDelta => $composableBuilder(
    column: $table.quantityDelta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitValuePaisa => $composableBuilder(
    column: $table.unitValuePaisa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BardanaMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $BardanaMovementsTable> {
  $$BardanaMovementsTableOrderingComposer({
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

  ColumnOrderings<String> get partyId => $composableBuilder(
    column: $table.partyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get godownId => $composableBuilder(
    column: $table.godownId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get packingId => $composableBuilder(
    column: $table.packingId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bardanaType => $composableBuilder(
    column: $table.bardanaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantityDelta => $composableBuilder(
    column: $table.quantityDelta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitValuePaisa => $composableBuilder(
    column: $table.unitValuePaisa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BardanaMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BardanaMovementsTable> {
  $$BardanaMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get partyId =>
      $composableBuilder(column: $table.partyId, builder: (column) => column);

  GeneratedColumn<String> get godownId =>
      $composableBuilder(column: $table.godownId, builder: (column) => column);

  GeneratedColumn<String> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);

  GeneratedColumn<String> get commodityId => $composableBuilder(
    column: $table.commodityId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get packingId =>
      $composableBuilder(column: $table.packingId, builder: (column) => column);

  GeneratedColumn<String> get bardanaType => $composableBuilder(
    column: $table.bardanaType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantityDelta => $composableBuilder(
    column: $table.quantityDelta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get movementType => $composableBuilder(
    column: $table.movementType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitValuePaisa => $composableBuilder(
    column: $table.unitValuePaisa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BardanaMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BardanaMovementsTable,
          BardanaMovement,
          $$BardanaMovementsTableFilterComposer,
          $$BardanaMovementsTableOrderingComposer,
          $$BardanaMovementsTableAnnotationComposer,
          $$BardanaMovementsTableCreateCompanionBuilder,
          $$BardanaMovementsTableUpdateCompanionBuilder,
          (
            BardanaMovement,
            BaseReferences<
              _$AppDatabase,
              $BardanaMovementsTable,
              BardanaMovement
            >,
          ),
          BardanaMovement,
          PrefetchHooks Function()
        > {
  $$BardanaMovementsTableTableManager(
    _$AppDatabase db,
    $BardanaMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BardanaMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BardanaMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BardanaMovementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> partyId = const Value.absent(),
                Value<String?> godownId = const Value.absent(),
                Value<String?> invoiceId = const Value.absent(),
                Value<String?> commodityId = const Value.absent(),
                Value<String?> packingId = const Value.absent(),
                Value<String> bardanaType = const Value.absent(),
                Value<int> quantityDelta = const Value.absent(),
                Value<String> movementType = const Value.absent(),
                Value<int> unitValuePaisa = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BardanaMovementsCompanion(
                id: id,
                partyId: partyId,
                godownId: godownId,
                invoiceId: invoiceId,
                commodityId: commodityId,
                packingId: packingId,
                bardanaType: bardanaType,
                quantityDelta: quantityDelta,
                movementType: movementType,
                unitValuePaisa: unitValuePaisa,
                notes: notes,
                occurredAt: occurredAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String partyId,
                Value<String?> godownId = const Value.absent(),
                Value<String?> invoiceId = const Value.absent(),
                Value<String?> commodityId = const Value.absent(),
                Value<String?> packingId = const Value.absent(),
                required String bardanaType,
                required int quantityDelta,
                required String movementType,
                Value<int> unitValuePaisa = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BardanaMovementsCompanion.insert(
                id: id,
                partyId: partyId,
                godownId: godownId,
                invoiceId: invoiceId,
                commodityId: commodityId,
                packingId: packingId,
                bardanaType: bardanaType,
                quantityDelta: quantityDelta,
                movementType: movementType,
                unitValuePaisa: unitValuePaisa,
                notes: notes,
                occurredAt: occurredAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BardanaMovementsTable, BardanaMovement>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BardanaMovementsTable,
                    BardanaMovement
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BardanaMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BardanaMovementsTable,
      BardanaMovement,
      $$BardanaMovementsTableFilterComposer,
      $$BardanaMovementsTableOrderingComposer,
      $$BardanaMovementsTableAnnotationComposer,
      $$BardanaMovementsTableCreateCompanionBuilder,
      $$BardanaMovementsTableUpdateCompanionBuilder,
      (
        BardanaMovement,
        BaseReferences<_$AppDatabase, $BardanaMovementsTable, BardanaMovement>,
      ),
      BardanaMovement,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PartiesTableTableManager get parties =>
      $$PartiesTableTableManager(_db, _db.parties);
  $$GodownsTableTableManager get godowns =>
      $$GodownsTableTableManager(_db, _db.godowns);
  $$CommoditiesTableTableManager get commodities =>
      $$CommoditiesTableTableManager(_db, _db.commodities);
  $$ProductPackingsTableTableManager get productPackings =>
      $$ProductPackingsTableTableManager(_db, _db.productPackings);
  $$VouchersTableTableManager get vouchers =>
      $$VouchersTableTableManager(_db, _db.vouchers);
  $$VoucherItemsTableTableManager get voucherItems =>
      $$VoucherItemsTableTableManager(_db, _db.voucherItems);
  $$StockMovementsTableTableManager get stockMovements =>
      $$StockMovementsTableTableManager(_db, _db.stockMovements);
  $$LedgerEntriesTableTableManager get ledgerEntries =>
      $$LedgerEntriesTableTableManager(_db, _db.ledgerEntries);
  $$InvoicesTableTableManager get invoices =>
      $$InvoicesTableTableManager(_db, _db.invoices);
  $$InvoiceItemsTableTableManager get invoiceItems =>
      $$InvoiceItemsTableTableManager(_db, _db.invoiceItems);
  $$KhataEntriesTableTableManager get khataEntries =>
      $$KhataEntriesTableTableManager(_db, _db.khataEntries);
  $$BardanaMovementsTableTableManager get bardanaMovements =>
      $$BardanaMovementsTableTableManager(_db, _db.bardanaMovements);
}
