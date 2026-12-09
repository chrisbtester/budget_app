// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MonthlyIncomeTable extends MonthlyIncome
    with TableInfo<$MonthlyIncomeTable, MonthlyIncomeData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyIncomeTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<String> monthYear = GeneratedColumn<String>(
    'month_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    monthYear,
    sourceName,
    amountCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_income';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyIncomeData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlyIncomeData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyIncomeData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_year'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
    );
  }

  @override
  $MonthlyIncomeTable createAlias(String alias) {
    return $MonthlyIncomeTable(attachedDatabase, alias);
  }
}

class MonthlyIncomeData extends DataClass
    implements Insertable<MonthlyIncomeData> {
  final int id;
  final String monthYear;
  final String sourceName;
  final int amountCents;
  const MonthlyIncomeData({
    required this.id,
    required this.monthYear,
    required this.sourceName,
    required this.amountCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['month_year'] = Variable<String>(monthYear);
    map['source_name'] = Variable<String>(sourceName);
    map['amount_cents'] = Variable<int>(amountCents);
    return map;
  }

  MonthlyIncomeCompanion toCompanion(bool nullToAbsent) {
    return MonthlyIncomeCompanion(
      id: Value(id),
      monthYear: Value(monthYear),
      sourceName: Value(sourceName),
      amountCents: Value(amountCents),
    );
  }

  factory MonthlyIncomeData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyIncomeData(
      id: serializer.fromJson<int>(json['id']),
      monthYear: serializer.fromJson<String>(json['monthYear']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthYear': serializer.toJson<String>(monthYear),
      'sourceName': serializer.toJson<String>(sourceName),
      'amountCents': serializer.toJson<int>(amountCents),
    };
  }

  MonthlyIncomeData copyWith({
    int? id,
    String? monthYear,
    String? sourceName,
    int? amountCents,
  }) => MonthlyIncomeData(
    id: id ?? this.id,
    monthYear: monthYear ?? this.monthYear,
    sourceName: sourceName ?? this.sourceName,
    amountCents: amountCents ?? this.amountCents,
  );
  MonthlyIncomeData copyWithCompanion(MonthlyIncomeCompanion data) {
    return MonthlyIncomeData(
      id: data.id.present ? data.id.value : this.id,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyIncomeData(')
          ..write('id: $id, ')
          ..write('monthYear: $monthYear, ')
          ..write('sourceName: $sourceName, ')
          ..write('amountCents: $amountCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, monthYear, sourceName, amountCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyIncomeData &&
          other.id == this.id &&
          other.monthYear == this.monthYear &&
          other.sourceName == this.sourceName &&
          other.amountCents == this.amountCents);
}

class MonthlyIncomeCompanion extends UpdateCompanion<MonthlyIncomeData> {
  final Value<int> id;
  final Value<String> monthYear;
  final Value<String> sourceName;
  final Value<int> amountCents;
  const MonthlyIncomeCompanion({
    this.id = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.amountCents = const Value.absent(),
  });
  MonthlyIncomeCompanion.insert({
    this.id = const Value.absent(),
    required String monthYear,
    required String sourceName,
    required int amountCents,
  }) : monthYear = Value(monthYear),
       sourceName = Value(sourceName),
       amountCents = Value(amountCents);
  static Insertable<MonthlyIncomeData> custom({
    Expression<int>? id,
    Expression<String>? monthYear,
    Expression<String>? sourceName,
    Expression<int>? amountCents,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthYear != null) 'month_year': monthYear,
      if (sourceName != null) 'source_name': sourceName,
      if (amountCents != null) 'amount_cents': amountCents,
    });
  }

  MonthlyIncomeCompanion copyWith({
    Value<int>? id,
    Value<String>? monthYear,
    Value<String>? sourceName,
    Value<int>? amountCents,
  }) {
    return MonthlyIncomeCompanion(
      id: id ?? this.id,
      monthYear: monthYear ?? this.monthYear,
      sourceName: sourceName ?? this.sourceName,
      amountCents: amountCents ?? this.amountCents,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<String>(monthYear.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyIncomeCompanion(')
          ..write('id: $id, ')
          ..write('monthYear: $monthYear, ')
          ..write('sourceName: $sourceName, ')
          ..write('amountCents: $amountCents')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _iconCodePointMeta = const VerificationMeta(
    'iconCodePoint',
  );
  @override
  late final GeneratedColumn<int> iconCodePoint = GeneratedColumn<int>(
    'icon_code_point',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<int> colorHex = GeneratedColumn<int>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultMonthlyLimitCentsMeta =
      const VerificationMeta('defaultMonthlyLimitCents');
  @override
  late final GeneratedColumn<int> defaultMonthlyLimitCents =
      GeneratedColumn<int>(
        'default_monthly_limit_cents',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    iconCodePoint,
    colorHex,
    defaultMonthlyLimitCents,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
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
    if (data.containsKey('icon_code_point')) {
      context.handle(
        _iconCodePointMeta,
        iconCodePoint.isAcceptableOrUnknown(
          data['icon_code_point']!,
          _iconCodePointMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_iconCodePointMeta);
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    } else if (isInserting) {
      context.missing(_colorHexMeta);
    }
    if (data.containsKey('default_monthly_limit_cents')) {
      context.handle(
        _defaultMonthlyLimitCentsMeta,
        defaultMonthlyLimitCents.isAcceptableOrUnknown(
          data['default_monthly_limit_cents']!,
          _defaultMonthlyLimitCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultMonthlyLimitCentsMeta);
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      iconCodePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}icon_code_point'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_hex'],
      )!,
      defaultMonthlyLimitCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_monthly_limit_cents'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;
  final int iconCodePoint;
  final int colorHex;
  final int defaultMonthlyLimitCents;
  final bool isArchived;
  const Category({
    required this.id,
    required this.name,
    required this.iconCodePoint,
    required this.colorHex,
    required this.defaultMonthlyLimitCents,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon_code_point'] = Variable<int>(iconCodePoint);
    map['color_hex'] = Variable<int>(colorHex);
    map['default_monthly_limit_cents'] = Variable<int>(
      defaultMonthlyLimitCents,
    );
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      iconCodePoint: Value(iconCodePoint),
      colorHex: Value(colorHex),
      defaultMonthlyLimitCents: Value(defaultMonthlyLimitCents),
      isArchived: Value(isArchived),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconCodePoint: serializer.fromJson<int>(json['iconCodePoint']),
      colorHex: serializer.fromJson<int>(json['colorHex']),
      defaultMonthlyLimitCents: serializer.fromJson<int>(
        json['defaultMonthlyLimitCents'],
      ),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'iconCodePoint': serializer.toJson<int>(iconCodePoint),
      'colorHex': serializer.toJson<int>(colorHex),
      'defaultMonthlyLimitCents': serializer.toJson<int>(
        defaultMonthlyLimitCents,
      ),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  Category copyWith({
    int? id,
    String? name,
    int? iconCodePoint,
    int? colorHex,
    int? defaultMonthlyLimitCents,
    bool? isArchived,
  }) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    iconCodePoint: iconCodePoint ?? this.iconCodePoint,
    colorHex: colorHex ?? this.colorHex,
    defaultMonthlyLimitCents:
        defaultMonthlyLimitCents ?? this.defaultMonthlyLimitCents,
    isArchived: isArchived ?? this.isArchived,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconCodePoint: data.iconCodePoint.present
          ? data.iconCodePoint.value
          : this.iconCodePoint,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      defaultMonthlyLimitCents: data.defaultMonthlyLimitCents.present
          ? data.defaultMonthlyLimitCents.value
          : this.defaultMonthlyLimitCents,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconCodePoint: $iconCodePoint, ')
          ..write('colorHex: $colorHex, ')
          ..write('defaultMonthlyLimitCents: $defaultMonthlyLimitCents, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    iconCodePoint,
    colorHex,
    defaultMonthlyLimitCents,
    isArchived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconCodePoint == this.iconCodePoint &&
          other.colorHex == this.colorHex &&
          other.defaultMonthlyLimitCents == this.defaultMonthlyLimitCents &&
          other.isArchived == this.isArchived);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> iconCodePoint;
  final Value<int> colorHex;
  final Value<int> defaultMonthlyLimitCents;
  final Value<bool> isArchived;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconCodePoint = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.defaultMonthlyLimitCents = const Value.absent(),
    this.isArchived = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int iconCodePoint,
    required int colorHex,
    required int defaultMonthlyLimitCents,
    this.isArchived = const Value.absent(),
  }) : name = Value(name),
       iconCodePoint = Value(iconCodePoint),
       colorHex = Value(colorHex),
       defaultMonthlyLimitCents = Value(defaultMonthlyLimitCents);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? iconCodePoint,
    Expression<int>? colorHex,
    Expression<int>? defaultMonthlyLimitCents,
    Expression<bool>? isArchived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconCodePoint != null) 'icon_code_point': iconCodePoint,
      if (colorHex != null) 'color_hex': colorHex,
      if (defaultMonthlyLimitCents != null)
        'default_monthly_limit_cents': defaultMonthlyLimitCents,
      if (isArchived != null) 'is_archived': isArchived,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? iconCodePoint,
    Value<int>? colorHex,
    Value<int>? defaultMonthlyLimitCents,
    Value<bool>? isArchived,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconCodePoint: iconCodePoint ?? this.iconCodePoint,
      colorHex: colorHex ?? this.colorHex,
      defaultMonthlyLimitCents:
          defaultMonthlyLimitCents ?? this.defaultMonthlyLimitCents,
      isArchived: isArchived ?? this.isArchived,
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
    if (iconCodePoint.present) {
      map['icon_code_point'] = Variable<int>(iconCodePoint.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<int>(colorHex.value);
    }
    if (defaultMonthlyLimitCents.present) {
      map['default_monthly_limit_cents'] = Variable<int>(
        defaultMonthlyLimitCents.value,
      );
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconCodePoint: $iconCodePoint, ')
          ..write('colorHex: $colorHex, ')
          ..write('defaultMonthlyLimitCents: $defaultMonthlyLimitCents, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }
}

class $MonthlyCategoryBudgetsTable extends MonthlyCategoryBudgets
    with TableInfo<$MonthlyCategoryBudgetsTable, MonthlyCategoryBudget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyCategoryBudgetsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<String> monthYear = GeneratedColumn<String>(
    'month_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allocatedCentsMeta = const VerificationMeta(
    'allocatedCents',
  );
  @override
  late final GeneratedColumn<int> allocatedCents = GeneratedColumn<int>(
    'allocated_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    monthYear,
    allocatedCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_category_budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyCategoryBudget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('allocated_cents')) {
      context.handle(
        _allocatedCentsMeta,
        allocatedCents.isAcceptableOrUnknown(
          data['allocated_cents']!,
          _allocatedCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_allocatedCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {categoryId, monthYear},
  ];
  @override
  MonthlyCategoryBudget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyCategoryBudget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_year'],
      )!,
      allocatedCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}allocated_cents'],
      )!,
    );
  }

  @override
  $MonthlyCategoryBudgetsTable createAlias(String alias) {
    return $MonthlyCategoryBudgetsTable(attachedDatabase, alias);
  }
}

class MonthlyCategoryBudget extends DataClass
    implements Insertable<MonthlyCategoryBudget> {
  final int id;
  final int categoryId;
  final String monthYear;
  final int allocatedCents;
  const MonthlyCategoryBudget({
    required this.id,
    required this.categoryId,
    required this.monthYear,
    required this.allocatedCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['month_year'] = Variable<String>(monthYear);
    map['allocated_cents'] = Variable<int>(allocatedCents);
    return map;
  }

  MonthlyCategoryBudgetsCompanion toCompanion(bool nullToAbsent) {
    return MonthlyCategoryBudgetsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      monthYear: Value(monthYear),
      allocatedCents: Value(allocatedCents),
    );
  }

  factory MonthlyCategoryBudget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyCategoryBudget(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      monthYear: serializer.fromJson<String>(json['monthYear']),
      allocatedCents: serializer.fromJson<int>(json['allocatedCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'monthYear': serializer.toJson<String>(monthYear),
      'allocatedCents': serializer.toJson<int>(allocatedCents),
    };
  }

  MonthlyCategoryBudget copyWith({
    int? id,
    int? categoryId,
    String? monthYear,
    int? allocatedCents,
  }) => MonthlyCategoryBudget(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    monthYear: monthYear ?? this.monthYear,
    allocatedCents: allocatedCents ?? this.allocatedCents,
  );
  MonthlyCategoryBudget copyWithCompanion(
    MonthlyCategoryBudgetsCompanion data,
  ) {
    return MonthlyCategoryBudget(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      allocatedCents: data.allocatedCents.present
          ? data.allocatedCents.value
          : this.allocatedCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyCategoryBudget(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('monthYear: $monthYear, ')
          ..write('allocatedCents: $allocatedCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, categoryId, monthYear, allocatedCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyCategoryBudget &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.monthYear == this.monthYear &&
          other.allocatedCents == this.allocatedCents);
}

class MonthlyCategoryBudgetsCompanion
    extends UpdateCompanion<MonthlyCategoryBudget> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<String> monthYear;
  final Value<int> allocatedCents;
  const MonthlyCategoryBudgetsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.allocatedCents = const Value.absent(),
  });
  MonthlyCategoryBudgetsCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required String monthYear,
    required int allocatedCents,
  }) : categoryId = Value(categoryId),
       monthYear = Value(monthYear),
       allocatedCents = Value(allocatedCents);
  static Insertable<MonthlyCategoryBudget> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? monthYear,
    Expression<int>? allocatedCents,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (monthYear != null) 'month_year': monthYear,
      if (allocatedCents != null) 'allocated_cents': allocatedCents,
    });
  }

  MonthlyCategoryBudgetsCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<String>? monthYear,
    Value<int>? allocatedCents,
  }) {
    return MonthlyCategoryBudgetsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      monthYear: monthYear ?? this.monthYear,
      allocatedCents: allocatedCents ?? this.allocatedCents,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<String>(monthYear.value);
    }
    if (allocatedCents.present) {
      map['allocated_cents'] = Variable<int>(allocatedCents.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyCategoryBudgetsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('monthYear: $monthYear, ')
          ..write('allocatedCents: $allocatedCents')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthYearMeta = const VerificationMeta(
    'monthYear',
  );
  @override
  late final GeneratedColumn<String> monthYear = GeneratedColumn<String>(
    'month_year',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    amountCents,
    title,
    date,
    monthYear,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('month_year')) {
      context.handle(
        _monthYearMeta,
        monthYear.isAcceptableOrUnknown(data['month_year']!, _monthYearMeta),
      );
    } else if (isInserting) {
      context.missing(_monthYearMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      monthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}month_year'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final int categoryId;
  final int amountCents;
  final String title;
  final DateTime date;
  final String monthYear;
  final String? notes;
  const Transaction({
    required this.id,
    required this.categoryId,
    required this.amountCents,
    required this.title,
    required this.date,
    required this.monthYear,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['amount_cents'] = Variable<int>(amountCents);
    map['title'] = Variable<String>(title);
    map['date'] = Variable<DateTime>(date);
    map['month_year'] = Variable<String>(monthYear);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      amountCents: Value(amountCents),
      title: Value(title),
      date: Value(date),
      monthYear: Value(monthYear),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      title: serializer.fromJson<String>(json['title']),
      date: serializer.fromJson<DateTime>(json['date']),
      monthYear: serializer.fromJson<String>(json['monthYear']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'amountCents': serializer.toJson<int>(amountCents),
      'title': serializer.toJson<String>(title),
      'date': serializer.toJson<DateTime>(date),
      'monthYear': serializer.toJson<String>(monthYear),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Transaction copyWith({
    int? id,
    int? categoryId,
    int? amountCents,
    String? title,
    DateTime? date,
    String? monthYear,
    Value<String?> notes = const Value.absent(),
  }) => Transaction(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    amountCents: amountCents ?? this.amountCents,
    title: title ?? this.title,
    date: date ?? this.date,
    monthYear: monthYear ?? this.monthYear,
    notes: notes.present ? notes.value : this.notes,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      title: data.title.present ? data.title.value : this.title,
      date: data.date.present ? data.date.value : this.date,
      monthYear: data.monthYear.present ? data.monthYear.value : this.monthYear,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountCents: $amountCents, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('monthYear: $monthYear, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, categoryId, amountCents, title, date, monthYear, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.amountCents == this.amountCents &&
          other.title == this.title &&
          other.date == this.date &&
          other.monthYear == this.monthYear &&
          other.notes == this.notes);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<int> amountCents;
  final Value<String> title;
  final Value<DateTime> date;
  final Value<String> monthYear;
  final Value<String?> notes;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.monthYear = const Value.absent(),
    this.notes = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required int amountCents,
    required String title,
    required DateTime date,
    required String monthYear,
    this.notes = const Value.absent(),
  }) : categoryId = Value(categoryId),
       amountCents = Value(amountCents),
       title = Value(title),
       date = Value(date),
       monthYear = Value(monthYear);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<int>? amountCents,
    Expression<String>? title,
    Expression<DateTime>? date,
    Expression<String>? monthYear,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (amountCents != null) 'amount_cents': amountCents,
      if (title != null) 'title': title,
      if (date != null) 'date': date,
      if (monthYear != null) 'month_year': monthYear,
      if (notes != null) 'notes': notes,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<int>? amountCents,
    Value<String>? title,
    Value<DateTime>? date,
    Value<String>? monthYear,
    Value<String?>? notes,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      amountCents: amountCents ?? this.amountCents,
      title: title ?? this.title,
      date: date ?? this.date,
      monthYear: monthYear ?? this.monthYear,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (monthYear.present) {
      map['month_year'] = Variable<String>(monthYear.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('amountCents: $amountCents, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('monthYear: $monthYear, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FinancialGoalsTable extends FinancialGoals
    with TableInfo<$FinancialGoalsTable, FinancialGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FinancialGoalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _targetAmountCentsMeta = const VerificationMeta(
    'targetAmountCents',
  );
  @override
  late final GeneratedColumn<int> targetAmountCents = GeneratedColumn<int>(
    'target_amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentSavedCentsMeta = const VerificationMeta(
    'currentSavedCents',
  );
  @override
  late final GeneratedColumn<int> currentSavedCents = GeneratedColumn<int>(
    'current_saved_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _monthlyContributionCentsMeta =
      const VerificationMeta('monthlyContributionCents');
  @override
  late final GeneratedColumn<int> monthlyContributionCents =
      GeneratedColumn<int>(
        'monthly_contribution_cents',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _targetDateMeta = const VerificationMeta(
    'targetDate',
  );
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
    'target_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    targetAmountCents,
    currentSavedCents,
    monthlyContributionCents,
    targetDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'financial_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinancialGoal> instance, {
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
    if (data.containsKey('target_amount_cents')) {
      context.handle(
        _targetAmountCentsMeta,
        targetAmountCents.isAcceptableOrUnknown(
          data['target_amount_cents']!,
          _targetAmountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetAmountCentsMeta);
    }
    if (data.containsKey('current_saved_cents')) {
      context.handle(
        _currentSavedCentsMeta,
        currentSavedCents.isAcceptableOrUnknown(
          data['current_saved_cents']!,
          _currentSavedCentsMeta,
        ),
      );
    }
    if (data.containsKey('monthly_contribution_cents')) {
      context.handle(
        _monthlyContributionCentsMeta,
        monthlyContributionCents.isAcceptableOrUnknown(
          data['monthly_contribution_cents']!,
          _monthlyContributionCentsMeta,
        ),
      );
    }
    if (data.containsKey('target_date')) {
      context.handle(
        _targetDateMeta,
        targetDate.isAcceptableOrUnknown(data['target_date']!, _targetDateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinancialGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinancialGoal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      targetAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_amount_cents'],
      )!,
      currentSavedCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_saved_cents'],
      )!,
      monthlyContributionCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_contribution_cents'],
      )!,
      targetDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}target_date'],
      ),
    );
  }

  @override
  $FinancialGoalsTable createAlias(String alias) {
    return $FinancialGoalsTable(attachedDatabase, alias);
  }
}

class FinancialGoal extends DataClass implements Insertable<FinancialGoal> {
  final int id;
  final String name;
  final int targetAmountCents;
  final int currentSavedCents;
  final int monthlyContributionCents;
  final DateTime? targetDate;
  const FinancialGoal({
    required this.id,
    required this.name,
    required this.targetAmountCents,
    required this.currentSavedCents,
    required this.monthlyContributionCents,
    this.targetDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['target_amount_cents'] = Variable<int>(targetAmountCents);
    map['current_saved_cents'] = Variable<int>(currentSavedCents);
    map['monthly_contribution_cents'] = Variable<int>(monthlyContributionCents);
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    return map;
  }

  FinancialGoalsCompanion toCompanion(bool nullToAbsent) {
    return FinancialGoalsCompanion(
      id: Value(id),
      name: Value(name),
      targetAmountCents: Value(targetAmountCents),
      currentSavedCents: Value(currentSavedCents),
      monthlyContributionCents: Value(monthlyContributionCents),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
    );
  }

  factory FinancialGoal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinancialGoal(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      targetAmountCents: serializer.fromJson<int>(json['targetAmountCents']),
      currentSavedCents: serializer.fromJson<int>(json['currentSavedCents']),
      monthlyContributionCents: serializer.fromJson<int>(
        json['monthlyContributionCents'],
      ),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'targetAmountCents': serializer.toJson<int>(targetAmountCents),
      'currentSavedCents': serializer.toJson<int>(currentSavedCents),
      'monthlyContributionCents': serializer.toJson<int>(
        monthlyContributionCents,
      ),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
    };
  }

  FinancialGoal copyWith({
    int? id,
    String? name,
    int? targetAmountCents,
    int? currentSavedCents,
    int? monthlyContributionCents,
    Value<DateTime?> targetDate = const Value.absent(),
  }) => FinancialGoal(
    id: id ?? this.id,
    name: name ?? this.name,
    targetAmountCents: targetAmountCents ?? this.targetAmountCents,
    currentSavedCents: currentSavedCents ?? this.currentSavedCents,
    monthlyContributionCents:
        monthlyContributionCents ?? this.monthlyContributionCents,
    targetDate: targetDate.present ? targetDate.value : this.targetDate,
  );
  FinancialGoal copyWithCompanion(FinancialGoalsCompanion data) {
    return FinancialGoal(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      targetAmountCents: data.targetAmountCents.present
          ? data.targetAmountCents.value
          : this.targetAmountCents,
      currentSavedCents: data.currentSavedCents.present
          ? data.currentSavedCents.value
          : this.currentSavedCents,
      monthlyContributionCents: data.monthlyContributionCents.present
          ? data.monthlyContributionCents.value
          : this.monthlyContributionCents,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinancialGoal(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetAmountCents: $targetAmountCents, ')
          ..write('currentSavedCents: $currentSavedCents, ')
          ..write('monthlyContributionCents: $monthlyContributionCents, ')
          ..write('targetDate: $targetDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    targetAmountCents,
    currentSavedCents,
    monthlyContributionCents,
    targetDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinancialGoal &&
          other.id == this.id &&
          other.name == this.name &&
          other.targetAmountCents == this.targetAmountCents &&
          other.currentSavedCents == this.currentSavedCents &&
          other.monthlyContributionCents == this.monthlyContributionCents &&
          other.targetDate == this.targetDate);
}

class FinancialGoalsCompanion extends UpdateCompanion<FinancialGoal> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> targetAmountCents;
  final Value<int> currentSavedCents;
  final Value<int> monthlyContributionCents;
  final Value<DateTime?> targetDate;
  const FinancialGoalsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.targetAmountCents = const Value.absent(),
    this.currentSavedCents = const Value.absent(),
    this.monthlyContributionCents = const Value.absent(),
    this.targetDate = const Value.absent(),
  });
  FinancialGoalsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int targetAmountCents,
    this.currentSavedCents = const Value.absent(),
    this.monthlyContributionCents = const Value.absent(),
    this.targetDate = const Value.absent(),
  }) : name = Value(name),
       targetAmountCents = Value(targetAmountCents);
  static Insertable<FinancialGoal> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? targetAmountCents,
    Expression<int>? currentSavedCents,
    Expression<int>? monthlyContributionCents,
    Expression<DateTime>? targetDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (targetAmountCents != null) 'target_amount_cents': targetAmountCents,
      if (currentSavedCents != null) 'current_saved_cents': currentSavedCents,
      if (monthlyContributionCents != null)
        'monthly_contribution_cents': monthlyContributionCents,
      if (targetDate != null) 'target_date': targetDate,
    });
  }

  FinancialGoalsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? targetAmountCents,
    Value<int>? currentSavedCents,
    Value<int>? monthlyContributionCents,
    Value<DateTime?>? targetDate,
  }) {
    return FinancialGoalsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmountCents: targetAmountCents ?? this.targetAmountCents,
      currentSavedCents: currentSavedCents ?? this.currentSavedCents,
      monthlyContributionCents:
          monthlyContributionCents ?? this.monthlyContributionCents,
      targetDate: targetDate ?? this.targetDate,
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
    if (targetAmountCents.present) {
      map['target_amount_cents'] = Variable<int>(targetAmountCents.value);
    }
    if (currentSavedCents.present) {
      map['current_saved_cents'] = Variable<int>(currentSavedCents.value);
    }
    if (monthlyContributionCents.present) {
      map['monthly_contribution_cents'] = Variable<int>(
        monthlyContributionCents.value,
      );
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FinancialGoalsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('targetAmountCents: $targetAmountCents, ')
          ..write('currentSavedCents: $currentSavedCents, ')
          ..write('monthlyContributionCents: $monthlyContributionCents, ')
          ..write('targetDate: $targetDate')
          ..write(')'))
        .toString();
  }
}

class $DebtsTable extends Debts with TableInfo<$DebtsTable, Debt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DebtsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _currentBalanceCentsMeta =
      const VerificationMeta('currentBalanceCents');
  @override
  late final GeneratedColumn<int> currentBalanceCents = GeneratedColumn<int>(
    'current_balance_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aprBasisPointsMeta = const VerificationMeta(
    'aprBasisPoints',
  );
  @override
  late final GeneratedColumn<int> aprBasisPoints = GeneratedColumn<int>(
    'apr_basis_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minimumPaymentCentsMeta =
      const VerificationMeta('minimumPaymentCents');
  @override
  late final GeneratedColumn<int> minimumPaymentCents = GeneratedColumn<int>(
    'minimum_payment_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _extraMonthlyPaymentCentsMeta =
      const VerificationMeta('extraMonthlyPaymentCents');
  @override
  late final GeneratedColumn<int> extraMonthlyPaymentCents =
      GeneratedColumn<int>(
        'extra_monthly_payment_cents',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    currentBalanceCents,
    aprBasisPoints,
    minimumPaymentCents,
    extraMonthlyPaymentCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Debt> instance, {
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
    if (data.containsKey('current_balance_cents')) {
      context.handle(
        _currentBalanceCentsMeta,
        currentBalanceCents.isAcceptableOrUnknown(
          data['current_balance_cents']!,
          _currentBalanceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentBalanceCentsMeta);
    }
    if (data.containsKey('apr_basis_points')) {
      context.handle(
        _aprBasisPointsMeta,
        aprBasisPoints.isAcceptableOrUnknown(
          data['apr_basis_points']!,
          _aprBasisPointsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_aprBasisPointsMeta);
    }
    if (data.containsKey('minimum_payment_cents')) {
      context.handle(
        _minimumPaymentCentsMeta,
        minimumPaymentCents.isAcceptableOrUnknown(
          data['minimum_payment_cents']!,
          _minimumPaymentCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_minimumPaymentCentsMeta);
    }
    if (data.containsKey('extra_monthly_payment_cents')) {
      context.handle(
        _extraMonthlyPaymentCentsMeta,
        extraMonthlyPaymentCents.isAcceptableOrUnknown(
          data['extra_monthly_payment_cents']!,
          _extraMonthlyPaymentCentsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Debt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Debt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      currentBalanceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_balance_cents'],
      )!,
      aprBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}apr_basis_points'],
      )!,
      minimumPaymentCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minimum_payment_cents'],
      )!,
      extraMonthlyPaymentCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}extra_monthly_payment_cents'],
      )!,
    );
  }

  @override
  $DebtsTable createAlias(String alias) {
    return $DebtsTable(attachedDatabase, alias);
  }
}

class Debt extends DataClass implements Insertable<Debt> {
  final int id;
  final String name;
  final int currentBalanceCents;
  final int aprBasisPoints;
  final int minimumPaymentCents;
  final int extraMonthlyPaymentCents;
  const Debt({
    required this.id,
    required this.name,
    required this.currentBalanceCents,
    required this.aprBasisPoints,
    required this.minimumPaymentCents,
    required this.extraMonthlyPaymentCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['current_balance_cents'] = Variable<int>(currentBalanceCents);
    map['apr_basis_points'] = Variable<int>(aprBasisPoints);
    map['minimum_payment_cents'] = Variable<int>(minimumPaymentCents);
    map['extra_monthly_payment_cents'] = Variable<int>(
      extraMonthlyPaymentCents,
    );
    return map;
  }

  DebtsCompanion toCompanion(bool nullToAbsent) {
    return DebtsCompanion(
      id: Value(id),
      name: Value(name),
      currentBalanceCents: Value(currentBalanceCents),
      aprBasisPoints: Value(aprBasisPoints),
      minimumPaymentCents: Value(minimumPaymentCents),
      extraMonthlyPaymentCents: Value(extraMonthlyPaymentCents),
    );
  }

  factory Debt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Debt(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      currentBalanceCents: serializer.fromJson<int>(
        json['currentBalanceCents'],
      ),
      aprBasisPoints: serializer.fromJson<int>(json['aprBasisPoints']),
      minimumPaymentCents: serializer.fromJson<int>(
        json['minimumPaymentCents'],
      ),
      extraMonthlyPaymentCents: serializer.fromJson<int>(
        json['extraMonthlyPaymentCents'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'currentBalanceCents': serializer.toJson<int>(currentBalanceCents),
      'aprBasisPoints': serializer.toJson<int>(aprBasisPoints),
      'minimumPaymentCents': serializer.toJson<int>(minimumPaymentCents),
      'extraMonthlyPaymentCents': serializer.toJson<int>(
        extraMonthlyPaymentCents,
      ),
    };
  }

  Debt copyWith({
    int? id,
    String? name,
    int? currentBalanceCents,
    int? aprBasisPoints,
    int? minimumPaymentCents,
    int? extraMonthlyPaymentCents,
  }) => Debt(
    id: id ?? this.id,
    name: name ?? this.name,
    currentBalanceCents: currentBalanceCents ?? this.currentBalanceCents,
    aprBasisPoints: aprBasisPoints ?? this.aprBasisPoints,
    minimumPaymentCents: minimumPaymentCents ?? this.minimumPaymentCents,
    extraMonthlyPaymentCents:
        extraMonthlyPaymentCents ?? this.extraMonthlyPaymentCents,
  );
  Debt copyWithCompanion(DebtsCompanion data) {
    return Debt(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      currentBalanceCents: data.currentBalanceCents.present
          ? data.currentBalanceCents.value
          : this.currentBalanceCents,
      aprBasisPoints: data.aprBasisPoints.present
          ? data.aprBasisPoints.value
          : this.aprBasisPoints,
      minimumPaymentCents: data.minimumPaymentCents.present
          ? data.minimumPaymentCents.value
          : this.minimumPaymentCents,
      extraMonthlyPaymentCents: data.extraMonthlyPaymentCents.present
          ? data.extraMonthlyPaymentCents.value
          : this.extraMonthlyPaymentCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Debt(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currentBalanceCents: $currentBalanceCents, ')
          ..write('aprBasisPoints: $aprBasisPoints, ')
          ..write('minimumPaymentCents: $minimumPaymentCents, ')
          ..write('extraMonthlyPaymentCents: $extraMonthlyPaymentCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    currentBalanceCents,
    aprBasisPoints,
    minimumPaymentCents,
    extraMonthlyPaymentCents,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Debt &&
          other.id == this.id &&
          other.name == this.name &&
          other.currentBalanceCents == this.currentBalanceCents &&
          other.aprBasisPoints == this.aprBasisPoints &&
          other.minimumPaymentCents == this.minimumPaymentCents &&
          other.extraMonthlyPaymentCents == this.extraMonthlyPaymentCents);
}

class DebtsCompanion extends UpdateCompanion<Debt> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> currentBalanceCents;
  final Value<int> aprBasisPoints;
  final Value<int> minimumPaymentCents;
  final Value<int> extraMonthlyPaymentCents;
  const DebtsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.currentBalanceCents = const Value.absent(),
    this.aprBasisPoints = const Value.absent(),
    this.minimumPaymentCents = const Value.absent(),
    this.extraMonthlyPaymentCents = const Value.absent(),
  });
  DebtsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int currentBalanceCents,
    required int aprBasisPoints,
    required int minimumPaymentCents,
    this.extraMonthlyPaymentCents = const Value.absent(),
  }) : name = Value(name),
       currentBalanceCents = Value(currentBalanceCents),
       aprBasisPoints = Value(aprBasisPoints),
       minimumPaymentCents = Value(minimumPaymentCents);
  static Insertable<Debt> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? currentBalanceCents,
    Expression<int>? aprBasisPoints,
    Expression<int>? minimumPaymentCents,
    Expression<int>? extraMonthlyPaymentCents,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (currentBalanceCents != null)
        'current_balance_cents': currentBalanceCents,
      if (aprBasisPoints != null) 'apr_basis_points': aprBasisPoints,
      if (minimumPaymentCents != null)
        'minimum_payment_cents': minimumPaymentCents,
      if (extraMonthlyPaymentCents != null)
        'extra_monthly_payment_cents': extraMonthlyPaymentCents,
    });
  }

  DebtsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? currentBalanceCents,
    Value<int>? aprBasisPoints,
    Value<int>? minimumPaymentCents,
    Value<int>? extraMonthlyPaymentCents,
  }) {
    return DebtsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      currentBalanceCents: currentBalanceCents ?? this.currentBalanceCents,
      aprBasisPoints: aprBasisPoints ?? this.aprBasisPoints,
      minimumPaymentCents: minimumPaymentCents ?? this.minimumPaymentCents,
      extraMonthlyPaymentCents:
          extraMonthlyPaymentCents ?? this.extraMonthlyPaymentCents,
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
    if (currentBalanceCents.present) {
      map['current_balance_cents'] = Variable<int>(currentBalanceCents.value);
    }
    if (aprBasisPoints.present) {
      map['apr_basis_points'] = Variable<int>(aprBasisPoints.value);
    }
    if (minimumPaymentCents.present) {
      map['minimum_payment_cents'] = Variable<int>(minimumPaymentCents.value);
    }
    if (extraMonthlyPaymentCents.present) {
      map['extra_monthly_payment_cents'] = Variable<int>(
        extraMonthlyPaymentCents.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('currentBalanceCents: $currentBalanceCents, ')
          ..write('aprBasisPoints: $aprBasisPoints, ')
          ..write('minimumPaymentCents: $minimumPaymentCents, ')
          ..write('extraMonthlyPaymentCents: $extraMonthlyPaymentCents')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MonthlyIncomeTable monthlyIncome = $MonthlyIncomeTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $MonthlyCategoryBudgetsTable monthlyCategoryBudgets =
      $MonthlyCategoryBudgetsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $FinancialGoalsTable financialGoals = $FinancialGoalsTable(this);
  late final $DebtsTable debts = $DebtsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    monthlyIncome,
    categories,
    monthlyCategoryBudgets,
    transactions,
    financialGoals,
    debts,
  ];
}

typedef $$MonthlyIncomeTableCreateCompanionBuilder =
    MonthlyIncomeCompanion Function({
      Value<int> id,
      required String monthYear,
      required String sourceName,
      required int amountCents,
    });
typedef $$MonthlyIncomeTableUpdateCompanionBuilder =
    MonthlyIncomeCompanion Function({
      Value<int> id,
      Value<String> monthYear,
      Value<String> sourceName,
      Value<int> amountCents,
    });

class $$MonthlyIncomeTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyIncomeTable> {
  $$MonthlyIncomeTableFilterComposer({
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

  ColumnFilters<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MonthlyIncomeTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyIncomeTable> {
  $$MonthlyIncomeTableOrderingComposer({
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

  ColumnOrderings<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonthlyIncomeTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyIncomeTable> {
  $$MonthlyIncomeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );
}

class $$MonthlyIncomeTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyIncomeTable,
          MonthlyIncomeData,
          $$MonthlyIncomeTableFilterComposer,
          $$MonthlyIncomeTableOrderingComposer,
          $$MonthlyIncomeTableAnnotationComposer,
          $$MonthlyIncomeTableCreateCompanionBuilder,
          $$MonthlyIncomeTableUpdateCompanionBuilder,
          (
            MonthlyIncomeData,
            BaseReferences<
              _$AppDatabase,
              $MonthlyIncomeTable,
              MonthlyIncomeData
            >,
          ),
          MonthlyIncomeData,
          PrefetchHooks Function()
        > {
  $$MonthlyIncomeTableTableManager(_$AppDatabase db, $MonthlyIncomeTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyIncomeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyIncomeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyIncomeTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> monthYear = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
              }) => MonthlyIncomeCompanion(
                id: id,
                monthYear: monthYear,
                sourceName: sourceName,
                amountCents: amountCents,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String monthYear,
                required String sourceName,
                required int amountCents,
              }) => MonthlyIncomeCompanion.insert(
                id: id,
                monthYear: monthYear,
                sourceName: sourceName,
                amountCents: amountCents,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MonthlyIncomeTable, MonthlyIncomeData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MonthlyIncomeTable,
                    MonthlyIncomeData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MonthlyIncomeTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyIncomeTable,
      MonthlyIncomeData,
      $$MonthlyIncomeTableFilterComposer,
      $$MonthlyIncomeTableOrderingComposer,
      $$MonthlyIncomeTableAnnotationComposer,
      $$MonthlyIncomeTableCreateCompanionBuilder,
      $$MonthlyIncomeTableUpdateCompanionBuilder,
      (
        MonthlyIncomeData,
        BaseReferences<_$AppDatabase, $MonthlyIncomeTable, MonthlyIncomeData>,
      ),
      MonthlyIncomeData,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      required String name,
      required int iconCodePoint,
      required int colorHex,
      required int defaultMonthlyLimitCents,
      Value<bool> isArchived,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> iconCodePoint,
      Value<int> colorHex,
      Value<int> defaultMonthlyLimitCents,
      Value<bool> isArchived,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $MonthlyCategoryBudgetsTable,
    List<MonthlyCategoryBudget>
  >
  _monthlyCategoryBudgetsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.monthlyCategoryBudgets,
        aliasName: 'categories__id__monthly_category_budgets__category_id',
      );

  $$MonthlyCategoryBudgetsTableProcessedTableManager
  get monthlyCategoryBudgetsRefs {
    final manager = $$MonthlyCategoryBudgetsTableTableManager(
      $_db,
      $_db.monthlyCategoryBudgets,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _monthlyCategoryBudgetsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: 'categories__id__transactions__category_id',
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<int> get iconCodePoint => $composableBuilder(
    column: $table.iconCodePoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultMonthlyLimitCents => $composableBuilder(
    column: $table.defaultMonthlyLimitCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> monthlyCategoryBudgetsRefs(
    Expression<bool> Function($$MonthlyCategoryBudgetsTableFilterComposer f) f,
  ) {
    final $$MonthlyCategoryBudgetsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.monthlyCategoryBudgets,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyCategoryBudgetsTableFilterComposer(
                $db: $db,
                $table: $db.monthlyCategoryBudgets,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<int> get iconCodePoint => $composableBuilder(
    column: $table.iconCodePoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultMonthlyLimitCents => $composableBuilder(
    column: $table.defaultMonthlyLimitCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<int> get iconCodePoint => $composableBuilder(
    column: $table.iconCodePoint,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<int> get defaultMonthlyLimitCents => $composableBuilder(
    column: $table.defaultMonthlyLimitCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  Expression<T> monthlyCategoryBudgetsRefs<T extends Object>(
    Expression<T> Function($$MonthlyCategoryBudgetsTableAnnotationComposer a) f,
  ) {
    final $$MonthlyCategoryBudgetsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.monthlyCategoryBudgets,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MonthlyCategoryBudgetsTableAnnotationComposer(
                $db: $db,
                $table: $db.monthlyCategoryBudgets,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({
            bool monthlyCategoryBudgetsRefs,
            bool transactionsRefs,
          })
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> iconCodePoint = const Value.absent(),
                Value<int> colorHex = const Value.absent(),
                Value<int> defaultMonthlyLimitCents = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                iconCodePoint: iconCodePoint,
                colorHex: colorHex,
                defaultMonthlyLimitCents: defaultMonthlyLimitCents,
                isArchived: isArchived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int iconCodePoint,
                required int colorHex,
                required int defaultMonthlyLimitCents,
                Value<bool> isArchived = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                iconCodePoint: iconCodePoint,
                colorHex: colorHex,
                defaultMonthlyLimitCents: defaultMonthlyLimitCents,
                isArchived: isArchived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, Category>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({monthlyCategoryBudgetsRefs = false, transactionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (monthlyCategoryBudgetsRefs) db.monthlyCategoryBudgets,
                    if (transactionsRefs) db.transactions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (monthlyCategoryBudgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Category,
                          $CategoriesTable,
                          MonthlyCategoryBudget,
                          $MonthlyCategoryBudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._monthlyCategoryBudgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).monthlyCategoryBudgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (transactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Category,
                          $CategoriesTable,
                          Transaction,
                          $TransactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._transactionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({
        bool monthlyCategoryBudgetsRefs,
        bool transactionsRefs,
      })
    >;
typedef $$MonthlyCategoryBudgetsTableCreateCompanionBuilder =
    MonthlyCategoryBudgetsCompanion Function({
      Value<int> id,
      required int categoryId,
      required String monthYear,
      required int allocatedCents,
    });
typedef $$MonthlyCategoryBudgetsTableUpdateCompanionBuilder =
    MonthlyCategoryBudgetsCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<String> monthYear,
      Value<int> allocatedCents,
    });

final class $$MonthlyCategoryBudgetsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MonthlyCategoryBudgetsTable,
          MonthlyCategoryBudget
        > {
  $$MonthlyCategoryBudgetsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) => db.categories
      .createAlias('monthly_category_budgets__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MonthlyCategoryBudgetsTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyCategoryBudgetsTable> {
  $$MonthlyCategoryBudgetsTableFilterComposer({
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

  ColumnFilters<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get allocatedCents => $composableBuilder(
    column: $table.allocatedCents,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MonthlyCategoryBudgetsTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyCategoryBudgetsTable> {
  $$MonthlyCategoryBudgetsTableOrderingComposer({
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

  ColumnOrderings<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get allocatedCents => $composableBuilder(
    column: $table.allocatedCents,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MonthlyCategoryBudgetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyCategoryBudgetsTable> {
  $$MonthlyCategoryBudgetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<int> get allocatedCents => $composableBuilder(
    column: $table.allocatedCents,
    builder: (column) => column,
  );

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MonthlyCategoryBudgetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyCategoryBudgetsTable,
          MonthlyCategoryBudget,
          $$MonthlyCategoryBudgetsTableFilterComposer,
          $$MonthlyCategoryBudgetsTableOrderingComposer,
          $$MonthlyCategoryBudgetsTableAnnotationComposer,
          $$MonthlyCategoryBudgetsTableCreateCompanionBuilder,
          $$MonthlyCategoryBudgetsTableUpdateCompanionBuilder,
          (MonthlyCategoryBudget, $$MonthlyCategoryBudgetsTableReferences),
          MonthlyCategoryBudget,
          PrefetchHooks Function({bool categoryId})
        > {
  $$MonthlyCategoryBudgetsTableTableManager(
    _$AppDatabase db,
    $MonthlyCategoryBudgetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyCategoryBudgetsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MonthlyCategoryBudgetsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MonthlyCategoryBudgetsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> monthYear = const Value.absent(),
                Value<int> allocatedCents = const Value.absent(),
              }) => MonthlyCategoryBudgetsCompanion(
                id: id,
                categoryId: categoryId,
                monthYear: monthYear,
                allocatedCents: allocatedCents,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required String monthYear,
                required int allocatedCents,
              }) => MonthlyCategoryBudgetsCompanion.insert(
                id: id,
                categoryId: categoryId,
                monthYear: monthYear,
                allocatedCents: allocatedCents,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MonthlyCategoryBudgetsTable,
                    MonthlyCategoryBudget
                  >(table),
                  $$MonthlyCategoryBudgetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable:
                                    $$MonthlyCategoryBudgetsTableReferences
                                        ._categoryIdTable(db),
                                referencedColumn:
                                    $$MonthlyCategoryBudgetsTableReferences
                                        ._categoryIdTable(db)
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

typedef $$MonthlyCategoryBudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyCategoryBudgetsTable,
      MonthlyCategoryBudget,
      $$MonthlyCategoryBudgetsTableFilterComposer,
      $$MonthlyCategoryBudgetsTableOrderingComposer,
      $$MonthlyCategoryBudgetsTableAnnotationComposer,
      $$MonthlyCategoryBudgetsTableCreateCompanionBuilder,
      $$MonthlyCategoryBudgetsTableUpdateCompanionBuilder,
      (MonthlyCategoryBudget, $$MonthlyCategoryBudgetsTableReferences),
      MonthlyCategoryBudget,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      required int categoryId,
      required int amountCents,
      required String title,
      required DateTime date,
      required String monthYear,
      Value<String?> notes,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<int> amountCents,
      Value<String> title,
      Value<DateTime> date,
      Value<String> monthYear,
      Value<String?> notes,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('transactions__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get monthYear => $composableBuilder(
    column: $table.monthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get monthYear =>
      $composableBuilder(column: $table.monthYear, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({bool categoryId})
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> monthYear = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                categoryId: categoryId,
                amountCents: amountCents,
                title: title,
                date: date,
                monthYear: monthYear,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required int amountCents,
                required String title,
                required DateTime date,
                required String monthYear,
                Value<String?> notes = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                categoryId: categoryId,
                amountCents: amountCents,
                title: title,
                date: date,
                monthYear: monthYear,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, Transaction>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$TransactionsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$TransactionsTableReferences
                                    ._categoryIdTable(db)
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

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$FinancialGoalsTableCreateCompanionBuilder =
    FinancialGoalsCompanion Function({
      Value<int> id,
      required String name,
      required int targetAmountCents,
      Value<int> currentSavedCents,
      Value<int> monthlyContributionCents,
      Value<DateTime?> targetDate,
    });
typedef $$FinancialGoalsTableUpdateCompanionBuilder =
    FinancialGoalsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> targetAmountCents,
      Value<int> currentSavedCents,
      Value<int> monthlyContributionCents,
      Value<DateTime?> targetDate,
    });

class $$FinancialGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $FinancialGoalsTable> {
  $$FinancialGoalsTableFilterComposer({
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

  ColumnFilters<int> get targetAmountCents => $composableBuilder(
    column: $table.targetAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentSavedCents => $composableBuilder(
    column: $table.currentSavedCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyContributionCents => $composableBuilder(
    column: $table.monthlyContributionCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FinancialGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $FinancialGoalsTable> {
  $$FinancialGoalsTableOrderingComposer({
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

  ColumnOrderings<int> get targetAmountCents => $composableBuilder(
    column: $table.targetAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentSavedCents => $composableBuilder(
    column: $table.currentSavedCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyContributionCents => $composableBuilder(
    column: $table.monthlyContributionCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FinancialGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FinancialGoalsTable> {
  $$FinancialGoalsTableAnnotationComposer({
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

  GeneratedColumn<int> get targetAmountCents => $composableBuilder(
    column: $table.targetAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentSavedCents => $composableBuilder(
    column: $table.currentSavedCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyContributionCents => $composableBuilder(
    column: $table.monthlyContributionCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => column,
  );
}

class $$FinancialGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FinancialGoalsTable,
          FinancialGoal,
          $$FinancialGoalsTableFilterComposer,
          $$FinancialGoalsTableOrderingComposer,
          $$FinancialGoalsTableAnnotationComposer,
          $$FinancialGoalsTableCreateCompanionBuilder,
          $$FinancialGoalsTableUpdateCompanionBuilder,
          (
            FinancialGoal,
            BaseReferences<_$AppDatabase, $FinancialGoalsTable, FinancialGoal>,
          ),
          FinancialGoal,
          PrefetchHooks Function()
        > {
  $$FinancialGoalsTableTableManager(
    _$AppDatabase db,
    $FinancialGoalsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FinancialGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FinancialGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FinancialGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> targetAmountCents = const Value.absent(),
                Value<int> currentSavedCents = const Value.absent(),
                Value<int> monthlyContributionCents = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
              }) => FinancialGoalsCompanion(
                id: id,
                name: name,
                targetAmountCents: targetAmountCents,
                currentSavedCents: currentSavedCents,
                monthlyContributionCents: monthlyContributionCents,
                targetDate: targetDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int targetAmountCents,
                Value<int> currentSavedCents = const Value.absent(),
                Value<int> monthlyContributionCents = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
              }) => FinancialGoalsCompanion.insert(
                id: id,
                name: name,
                targetAmountCents: targetAmountCents,
                currentSavedCents: currentSavedCents,
                monthlyContributionCents: monthlyContributionCents,
                targetDate: targetDate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FinancialGoalsTable, FinancialGoal>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FinancialGoalsTable,
                    FinancialGoal
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FinancialGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FinancialGoalsTable,
      FinancialGoal,
      $$FinancialGoalsTableFilterComposer,
      $$FinancialGoalsTableOrderingComposer,
      $$FinancialGoalsTableAnnotationComposer,
      $$FinancialGoalsTableCreateCompanionBuilder,
      $$FinancialGoalsTableUpdateCompanionBuilder,
      (
        FinancialGoal,
        BaseReferences<_$AppDatabase, $FinancialGoalsTable, FinancialGoal>,
      ),
      FinancialGoal,
      PrefetchHooks Function()
    >;
typedef $$DebtsTableCreateCompanionBuilder =
    DebtsCompanion Function({
      Value<int> id,
      required String name,
      required int currentBalanceCents,
      required int aprBasisPoints,
      required int minimumPaymentCents,
      Value<int> extraMonthlyPaymentCents,
    });
typedef $$DebtsTableUpdateCompanionBuilder =
    DebtsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> currentBalanceCents,
      Value<int> aprBasisPoints,
      Value<int> minimumPaymentCents,
      Value<int> extraMonthlyPaymentCents,
    });

class $$DebtsTableFilterComposer extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableFilterComposer({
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

  ColumnFilters<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aprBasisPoints => $composableBuilder(
    column: $table.aprBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minimumPaymentCents => $composableBuilder(
    column: $table.minimumPaymentCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get extraMonthlyPaymentCents => $composableBuilder(
    column: $table.extraMonthlyPaymentCents,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DebtsTableOrderingComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableOrderingComposer({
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

  ColumnOrderings<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aprBasisPoints => $composableBuilder(
    column: $table.aprBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minimumPaymentCents => $composableBuilder(
    column: $table.minimumPaymentCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get extraMonthlyPaymentCents => $composableBuilder(
    column: $table.extraMonthlyPaymentCents,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DebtsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DebtsTable> {
  $$DebtsTableAnnotationComposer({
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

  GeneratedColumn<int> get currentBalanceCents => $composableBuilder(
    column: $table.currentBalanceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aprBasisPoints => $composableBuilder(
    column: $table.aprBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minimumPaymentCents => $composableBuilder(
    column: $table.minimumPaymentCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get extraMonthlyPaymentCents => $composableBuilder(
    column: $table.extraMonthlyPaymentCents,
    builder: (column) => column,
  );
}

class $$DebtsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DebtsTable,
          Debt,
          $$DebtsTableFilterComposer,
          $$DebtsTableOrderingComposer,
          $$DebtsTableAnnotationComposer,
          $$DebtsTableCreateCompanionBuilder,
          $$DebtsTableUpdateCompanionBuilder,
          (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
          Debt,
          PrefetchHooks Function()
        > {
  $$DebtsTableTableManager(_$AppDatabase db, $DebtsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DebtsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DebtsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DebtsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> currentBalanceCents = const Value.absent(),
                Value<int> aprBasisPoints = const Value.absent(),
                Value<int> minimumPaymentCents = const Value.absent(),
                Value<int> extraMonthlyPaymentCents = const Value.absent(),
              }) => DebtsCompanion(
                id: id,
                name: name,
                currentBalanceCents: currentBalanceCents,
                aprBasisPoints: aprBasisPoints,
                minimumPaymentCents: minimumPaymentCents,
                extraMonthlyPaymentCents: extraMonthlyPaymentCents,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int currentBalanceCents,
                required int aprBasisPoints,
                required int minimumPaymentCents,
                Value<int> extraMonthlyPaymentCents = const Value.absent(),
              }) => DebtsCompanion.insert(
                id: id,
                name: name,
                currentBalanceCents: currentBalanceCents,
                aprBasisPoints: aprBasisPoints,
                minimumPaymentCents: minimumPaymentCents,
                extraMonthlyPaymentCents: extraMonthlyPaymentCents,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DebtsTable, Debt>(table),
                  BaseReferences<_$AppDatabase, $DebtsTable, Debt>(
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

typedef $$DebtsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DebtsTable,
      Debt,
      $$DebtsTableFilterComposer,
      $$DebtsTableOrderingComposer,
      $$DebtsTableAnnotationComposer,
      $$DebtsTableCreateCompanionBuilder,
      $$DebtsTableUpdateCompanionBuilder,
      (Debt, BaseReferences<_$AppDatabase, $DebtsTable, Debt>),
      Debt,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MonthlyIncomeTableTableManager get monthlyIncome =>
      $$MonthlyIncomeTableTableManager(_db, _db.monthlyIncome);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$MonthlyCategoryBudgetsTableTableManager get monthlyCategoryBudgets =>
      $$MonthlyCategoryBudgetsTableTableManager(
        _db,
        _db.monthlyCategoryBudgets,
      );
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$FinancialGoalsTableTableManager get financialGoals =>
      $$FinancialGoalsTableTableManager(_db, _db.financialGoals);
  $$DebtsTableTableManager get debts =>
      $$DebtsTableTableManager(_db, _db.debts);
}
