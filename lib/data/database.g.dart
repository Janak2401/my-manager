// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, ItemCategory> {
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inSubscriptionsMeta = const VerificationMeta(
    'inSubscriptions',
  );
  @override
  late final GeneratedColumn<bool> inSubscriptions = GeneratedColumn<bool>(
    'in_subscriptions',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_subscriptions" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _inExpensesMeta = const VerificationMeta(
    'inExpenses',
  );
  @override
  late final GeneratedColumn<bool> inExpenses = GeneratedColumn<bool>(
    'in_expenses',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_expenses" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _inBudgetMeta = const VerificationMeta(
    'inBudget',
  );
  @override
  late final GeneratedColumn<bool> inBudget = GeneratedColumn<bool>(
    'in_budget',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_budget" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    color,
    icon,
    inSubscriptions,
    inExpenses,
    inBudget,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemCategory> instance, {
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
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('in_subscriptions')) {
      context.handle(
        _inSubscriptionsMeta,
        inSubscriptions.isAcceptableOrUnknown(
          data['in_subscriptions']!,
          _inSubscriptionsMeta,
        ),
      );
    }
    if (data.containsKey('in_expenses')) {
      context.handle(
        _inExpensesMeta,
        inExpenses.isAcceptableOrUnknown(data['in_expenses']!, _inExpensesMeta),
      );
    }
    if (data.containsKey('in_budget')) {
      context.handle(
        _inBudgetMeta,
        inBudget.isAcceptableOrUnknown(data['in_budget']!, _inBudgetMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      inSubscriptions: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_subscriptions'],
      )!,
      inExpenses: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_expenses'],
      )!,
      inBudget: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_budget'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class ItemCategory extends DataClass implements Insertable<ItemCategory> {
  final int id;
  final String name;
  final int color;
  final String icon;
  final bool inSubscriptions;
  final bool inExpenses;
  final bool inBudget;
  final bool archived;
  const ItemCategory({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    required this.inSubscriptions,
    required this.inExpenses,
    required this.inBudget,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    map['icon'] = Variable<String>(icon);
    map['in_subscriptions'] = Variable<bool>(inSubscriptions);
    map['in_expenses'] = Variable<bool>(inExpenses);
    map['in_budget'] = Variable<bool>(inBudget);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      icon: Value(icon),
      inSubscriptions: Value(inSubscriptions),
      inExpenses: Value(inExpenses),
      inBudget: Value(inBudget),
      archived: Value(archived),
    );
  }

  factory ItemCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemCategory(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      icon: serializer.fromJson<String>(json['icon']),
      inSubscriptions: serializer.fromJson<bool>(json['inSubscriptions']),
      inExpenses: serializer.fromJson<bool>(json['inExpenses']),
      inBudget: serializer.fromJson<bool>(json['inBudget']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'icon': serializer.toJson<String>(icon),
      'inSubscriptions': serializer.toJson<bool>(inSubscriptions),
      'inExpenses': serializer.toJson<bool>(inExpenses),
      'inBudget': serializer.toJson<bool>(inBudget),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  ItemCategory copyWith({
    int? id,
    String? name,
    int? color,
    String? icon,
    bool? inSubscriptions,
    bool? inExpenses,
    bool? inBudget,
    bool? archived,
  }) => ItemCategory(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color ?? this.color,
    icon: icon ?? this.icon,
    inSubscriptions: inSubscriptions ?? this.inSubscriptions,
    inExpenses: inExpenses ?? this.inExpenses,
    inBudget: inBudget ?? this.inBudget,
    archived: archived ?? this.archived,
  );
  ItemCategory copyWithCompanion(CategoriesCompanion data) {
    return ItemCategory(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      icon: data.icon.present ? data.icon.value : this.icon,
      inSubscriptions: data.inSubscriptions.present
          ? data.inSubscriptions.value
          : this.inSubscriptions,
      inExpenses: data.inExpenses.present
          ? data.inExpenses.value
          : this.inExpenses,
      inBudget: data.inBudget.present ? data.inBudget.value : this.inBudget,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemCategory(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('inSubscriptions: $inSubscriptions, ')
          ..write('inExpenses: $inExpenses, ')
          ..write('inBudget: $inBudget, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    color,
    icon,
    inSubscriptions,
    inExpenses,
    inBudget,
    archived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemCategory &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.icon == this.icon &&
          other.inSubscriptions == this.inSubscriptions &&
          other.inExpenses == this.inExpenses &&
          other.inBudget == this.inBudget &&
          other.archived == this.archived);
}

class CategoriesCompanion extends UpdateCompanion<ItemCategory> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> color;
  final Value<String> icon;
  final Value<bool> inSubscriptions;
  final Value<bool> inExpenses;
  final Value<bool> inBudget;
  final Value<bool> archived;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.icon = const Value.absent(),
    this.inSubscriptions = const Value.absent(),
    this.inExpenses = const Value.absent(),
    this.inBudget = const Value.absent(),
    this.archived = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int color,
    required String icon,
    this.inSubscriptions = const Value.absent(),
    this.inExpenses = const Value.absent(),
    this.inBudget = const Value.absent(),
    this.archived = const Value.absent(),
  }) : name = Value(name),
       color = Value(color),
       icon = Value(icon);
  static Insertable<ItemCategory> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? color,
    Expression<String>? icon,
    Expression<bool>? inSubscriptions,
    Expression<bool>? inExpenses,
    Expression<bool>? inBudget,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (icon != null) 'icon': icon,
      if (inSubscriptions != null) 'in_subscriptions': inSubscriptions,
      if (inExpenses != null) 'in_expenses': inExpenses,
      if (inBudget != null) 'in_budget': inBudget,
      if (archived != null) 'archived': archived,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? color,
    Value<String>? icon,
    Value<bool>? inSubscriptions,
    Value<bool>? inExpenses,
    Value<bool>? inBudget,
    Value<bool>? archived,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      inSubscriptions: inSubscriptions ?? this.inSubscriptions,
      inExpenses: inExpenses ?? this.inExpenses,
      inBudget: inBudget ?? this.inBudget,
      archived: archived ?? this.archived,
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
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (inSubscriptions.present) {
      map['in_subscriptions'] = Variable<bool>(inSubscriptions.value);
    }
    if (inExpenses.present) {
      map['in_expenses'] = Variable<bool>(inExpenses.value);
    }
    if (inBudget.present) {
      map['in_budget'] = Variable<bool>(inBudget.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('inSubscriptions: $inSubscriptions, ')
          ..write('inExpenses: $inExpenses, ')
          ..write('inBudget: $inBudget, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $FlairsTable extends Flairs with TableInfo<$FlairsTable, Flair> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlairsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, color, archived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flairs';
  @override
  VerificationContext validateIntegrity(
    Insertable<Flair> instance, {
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
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Flair map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Flair(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $FlairsTable createAlias(String alias) {
    return $FlairsTable(attachedDatabase, alias);
  }
}

class Flair extends DataClass implements Insertable<Flair> {
  final int id;
  final String name;
  final int color;
  final bool archived;
  const Flair({
    required this.id,
    required this.name,
    required this.color,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  FlairsCompanion toCompanion(bool nullToAbsent) {
    return FlairsCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      archived: Value(archived),
    );
  }

  factory Flair.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Flair(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  Flair copyWith({int? id, String? name, int? color, bool? archived}) => Flair(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color ?? this.color,
    archived: archived ?? this.archived,
  );
  Flair copyWithCompanion(FlairsCompanion data) {
    return Flair(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Flair(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, color, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Flair &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.archived == this.archived);
}

class FlairsCompanion extends UpdateCompanion<Flair> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> color;
  final Value<bool> archived;
  const FlairsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.archived = const Value.absent(),
  });
  FlairsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int color,
    this.archived = const Value.absent(),
  }) : name = Value(name),
       color = Value(color);
  static Insertable<Flair> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? color,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (archived != null) 'archived': archived,
    });
  }

  FlairsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? color,
    Value<bool>? archived,
  }) {
    return FlairsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      archived: archived ?? this.archived,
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
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlairsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $PaymentMethodsTable extends PaymentMethods
    with TableInfo<$PaymentMethodsTable, PaymentMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentMethodsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, archived];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_methods';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentMethod> instance, {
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
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentMethod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $PaymentMethodsTable createAlias(String alias) {
    return $PaymentMethodsTable(attachedDatabase, alias);
  }
}

class PaymentMethod extends DataClass implements Insertable<PaymentMethod> {
  final int id;
  final String name;
  final bool archived;
  const PaymentMethod({
    required this.id,
    required this.name,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  PaymentMethodsCompanion toCompanion(bool nullToAbsent) {
    return PaymentMethodsCompanion(
      id: Value(id),
      name: Value(name),
      archived: Value(archived),
    );
  }

  factory PaymentMethod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentMethod(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  PaymentMethod copyWith({int? id, String? name, bool? archived}) =>
      PaymentMethod(
        id: id ?? this.id,
        name: name ?? this.name,
        archived: archived ?? this.archived,
      );
  PaymentMethod copyWithCompanion(PaymentMethodsCompanion data) {
    return PaymentMethod(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethod(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, archived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentMethod &&
          other.id == this.id &&
          other.name == this.name &&
          other.archived == this.archived);
}

class PaymentMethodsCompanion extends UpdateCompanion<PaymentMethod> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> archived;
  const PaymentMethodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.archived = const Value.absent(),
  });
  PaymentMethodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.archived = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PaymentMethod> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? archived,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (archived != null) 'archived': archived,
    });
  }

  PaymentMethodsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? archived,
  }) {
    return PaymentMethodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      archived: archived ?? this.archived,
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
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionsTable extends Subscriptions
    with TableInfo<$SubscriptionsTable, Subscription> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<SubscriptionStatus, String>
  status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<SubscriptionStatus>($SubscriptionsTable.$converterstatus);
  @override
  late final GeneratedColumnWithTypeConverter<CycleUnit, String> cycleUnit =
      GeneratedColumn<String>(
        'cycle_unit',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CycleUnit>($SubscriptionsTable.$convertercycleUnit);
  static const VerificationMeta _cycleCountMeta = const VerificationMeta(
    'cycleCount',
  );
  @override
  late final GeneratedColumn<int> cycleCount = GeneratedColumn<int>(
    'cycle_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Day, String> nextDate =
      GeneratedColumn<String>(
        'next_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Day>($SubscriptionsTable.$converternextDate);
  static const VerificationMeta _billingDayMeta = const VerificationMeta(
    'billingDay',
  );
  @override
  late final GeneratedColumn<int> billingDay = GeneratedColumn<int>(
    'billing_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Day?, String> resumeDate =
      GeneratedColumn<String>(
        'resume_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Day?>($SubscriptionsTable.$converterresumeDaten);
  static const VerificationMeta _autoRenewMeta = const VerificationMeta(
    'autoRenew',
  );
  @override
  late final GeneratedColumn<bool> autoRenew = GeneratedColumn<bool>(
    'auto_renew',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_renew" IN (0, 1))',
    ),
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
    'rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _paymentMethodIdMeta = const VerificationMeta(
    'paymentMethodId',
  );
  @override
  late final GeneratedColumn<int> paymentMethodId = GeneratedColumn<int>(
    'payment_method_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payment_methods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    status,
    cycleUnit,
    cycleCount,
    nextDate,
    billingDay,
    resumeDate,
    autoRenew,
    price,
    currency,
    rate,
    categoryId,
    paymentMethodId,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscriptions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Subscription> instance, {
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
    if (data.containsKey('cycle_count')) {
      context.handle(
        _cycleCountMeta,
        cycleCount.isAcceptableOrUnknown(data['cycle_count']!, _cycleCountMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleCountMeta);
    }
    if (data.containsKey('billing_day')) {
      context.handle(
        _billingDayMeta,
        billingDay.isAcceptableOrUnknown(data['billing_day']!, _billingDayMeta),
      );
    } else if (isInserting) {
      context.missing(_billingDayMeta);
    }
    if (data.containsKey('auto_renew')) {
      context.handle(
        _autoRenewMeta,
        autoRenew.isAcceptableOrUnknown(data['auto_renew']!, _autoRenewMeta),
      );
    } else if (isInserting) {
      context.missing(_autoRenewMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
        _rateMeta,
        rate.isAcceptableOrUnknown(data['rate']!, _rateMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('payment_method_id')) {
      context.handle(
        _paymentMethodIdMeta,
        paymentMethodId.isAcceptableOrUnknown(
          data['payment_method_id']!,
          _paymentMethodIdMeta,
        ),
      );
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
  Subscription map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subscription(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      status: $SubscriptionsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      cycleUnit: $SubscriptionsTable.$convertercycleUnit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}cycle_unit'],
        )!,
      ),
      cycleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_count'],
      )!,
      nextDate: $SubscriptionsTable.$converternextDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}next_date'],
        )!,
      ),
      billingDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}billing_day'],
      )!,
      resumeDate: $SubscriptionsTable.$converterresumeDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}resume_date'],
        ),
      ),
      autoRenew: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_renew'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      rate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate'],
      ),
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      paymentMethodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payment_method_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $SubscriptionsTable createAlias(String alias) {
    return $SubscriptionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SubscriptionStatus, String, String>
  $converterstatus = const EnumNameConverter<SubscriptionStatus>(
    SubscriptionStatus.values,
  );
  static JsonTypeConverter2<CycleUnit, String, String> $convertercycleUnit =
      const EnumNameConverter<CycleUnit>(CycleUnit.values);
  static TypeConverter<Day, String> $converternextDate = const DayConverter();
  static TypeConverter<Day, String> $converterresumeDate = const DayConverter();
  static TypeConverter<Day?, String?> $converterresumeDaten =
      NullAwareTypeConverter.wrap($converterresumeDate);
}

class Subscription extends DataClass implements Insertable<Subscription> {
  final int id;
  final String name;
  final SubscriptionStatus status;
  final CycleUnit cycleUnit;
  final int cycleCount;
  final Day nextDate;
  final int billingDay;
  final Day? resumeDate;
  final bool autoRenew;

  /// In minor units. Null when the price is not known yet.
  final int? price;
  final String currency;

  /// Default currency per unit of [currency]. Null when they are the same.
  final double? rate;
  final int? categoryId;
  final int? paymentMethodId;
  final String notes;
  const Subscription({
    required this.id,
    required this.name,
    required this.status,
    required this.cycleUnit,
    required this.cycleCount,
    required this.nextDate,
    required this.billingDay,
    this.resumeDate,
    required this.autoRenew,
    this.price,
    required this.currency,
    this.rate,
    this.categoryId,
    this.paymentMethodId,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['status'] = Variable<String>(
        $SubscriptionsTable.$converterstatus.toSql(status),
      );
    }
    {
      map['cycle_unit'] = Variable<String>(
        $SubscriptionsTable.$convertercycleUnit.toSql(cycleUnit),
      );
    }
    map['cycle_count'] = Variable<int>(cycleCount);
    {
      map['next_date'] = Variable<String>(
        $SubscriptionsTable.$converternextDate.toSql(nextDate),
      );
    }
    map['billing_day'] = Variable<int>(billingDay);
    if (!nullToAbsent || resumeDate != null) {
      map['resume_date'] = Variable<String>(
        $SubscriptionsTable.$converterresumeDaten.toSql(resumeDate),
      );
    }
    map['auto_renew'] = Variable<bool>(autoRenew);
    if (!nullToAbsent || price != null) {
      map['price'] = Variable<int>(price);
    }
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || rate != null) {
      map['rate'] = Variable<double>(rate);
    }
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    if (!nullToAbsent || paymentMethodId != null) {
      map['payment_method_id'] = Variable<int>(paymentMethodId);
    }
    map['notes'] = Variable<String>(notes);
    return map;
  }

  SubscriptionsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionsCompanion(
      id: Value(id),
      name: Value(name),
      status: Value(status),
      cycleUnit: Value(cycleUnit),
      cycleCount: Value(cycleCount),
      nextDate: Value(nextDate),
      billingDay: Value(billingDay),
      resumeDate: resumeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(resumeDate),
      autoRenew: Value(autoRenew),
      price: price == null && nullToAbsent
          ? const Value.absent()
          : Value(price),
      currency: Value(currency),
      rate: rate == null && nullToAbsent ? const Value.absent() : Value(rate),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      paymentMethodId: paymentMethodId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentMethodId),
      notes: Value(notes),
    );
  }

  factory Subscription.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subscription(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      status: $SubscriptionsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      cycleUnit: $SubscriptionsTable.$convertercycleUnit.fromJson(
        serializer.fromJson<String>(json['cycleUnit']),
      ),
      cycleCount: serializer.fromJson<int>(json['cycleCount']),
      nextDate: serializer.fromJson<Day>(json['nextDate']),
      billingDay: serializer.fromJson<int>(json['billingDay']),
      resumeDate: serializer.fromJson<Day?>(json['resumeDate']),
      autoRenew: serializer.fromJson<bool>(json['autoRenew']),
      price: serializer.fromJson<int?>(json['price']),
      currency: serializer.fromJson<String>(json['currency']),
      rate: serializer.fromJson<double?>(json['rate']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      paymentMethodId: serializer.fromJson<int?>(json['paymentMethodId']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'status': serializer.toJson<String>(
        $SubscriptionsTable.$converterstatus.toJson(status),
      ),
      'cycleUnit': serializer.toJson<String>(
        $SubscriptionsTable.$convertercycleUnit.toJson(cycleUnit),
      ),
      'cycleCount': serializer.toJson<int>(cycleCount),
      'nextDate': serializer.toJson<Day>(nextDate),
      'billingDay': serializer.toJson<int>(billingDay),
      'resumeDate': serializer.toJson<Day?>(resumeDate),
      'autoRenew': serializer.toJson<bool>(autoRenew),
      'price': serializer.toJson<int?>(price),
      'currency': serializer.toJson<String>(currency),
      'rate': serializer.toJson<double?>(rate),
      'categoryId': serializer.toJson<int?>(categoryId),
      'paymentMethodId': serializer.toJson<int?>(paymentMethodId),
      'notes': serializer.toJson<String>(notes),
    };
  }

  Subscription copyWith({
    int? id,
    String? name,
    SubscriptionStatus? status,
    CycleUnit? cycleUnit,
    int? cycleCount,
    Day? nextDate,
    int? billingDay,
    Value<Day?> resumeDate = const Value.absent(),
    bool? autoRenew,
    Value<int?> price = const Value.absent(),
    String? currency,
    Value<double?> rate = const Value.absent(),
    Value<int?> categoryId = const Value.absent(),
    Value<int?> paymentMethodId = const Value.absent(),
    String? notes,
  }) => Subscription(
    id: id ?? this.id,
    name: name ?? this.name,
    status: status ?? this.status,
    cycleUnit: cycleUnit ?? this.cycleUnit,
    cycleCount: cycleCount ?? this.cycleCount,
    nextDate: nextDate ?? this.nextDate,
    billingDay: billingDay ?? this.billingDay,
    resumeDate: resumeDate.present ? resumeDate.value : this.resumeDate,
    autoRenew: autoRenew ?? this.autoRenew,
    price: price.present ? price.value : this.price,
    currency: currency ?? this.currency,
    rate: rate.present ? rate.value : this.rate,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    paymentMethodId: paymentMethodId.present
        ? paymentMethodId.value
        : this.paymentMethodId,
    notes: notes ?? this.notes,
  );
  Subscription copyWithCompanion(SubscriptionsCompanion data) {
    return Subscription(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      status: data.status.present ? data.status.value : this.status,
      cycleUnit: data.cycleUnit.present ? data.cycleUnit.value : this.cycleUnit,
      cycleCount: data.cycleCount.present
          ? data.cycleCount.value
          : this.cycleCount,
      nextDate: data.nextDate.present ? data.nextDate.value : this.nextDate,
      billingDay: data.billingDay.present
          ? data.billingDay.value
          : this.billingDay,
      resumeDate: data.resumeDate.present
          ? data.resumeDate.value
          : this.resumeDate,
      autoRenew: data.autoRenew.present ? data.autoRenew.value : this.autoRenew,
      price: data.price.present ? data.price.value : this.price,
      currency: data.currency.present ? data.currency.value : this.currency,
      rate: data.rate.present ? data.rate.value : this.rate,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      paymentMethodId: data.paymentMethodId.present
          ? data.paymentMethodId.value
          : this.paymentMethodId,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subscription(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('cycleUnit: $cycleUnit, ')
          ..write('cycleCount: $cycleCount, ')
          ..write('nextDate: $nextDate, ')
          ..write('billingDay: $billingDay, ')
          ..write('resumeDate: $resumeDate, ')
          ..write('autoRenew: $autoRenew, ')
          ..write('price: $price, ')
          ..write('currency: $currency, ')
          ..write('rate: $rate, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    status,
    cycleUnit,
    cycleCount,
    nextDate,
    billingDay,
    resumeDate,
    autoRenew,
    price,
    currency,
    rate,
    categoryId,
    paymentMethodId,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subscription &&
          other.id == this.id &&
          other.name == this.name &&
          other.status == this.status &&
          other.cycleUnit == this.cycleUnit &&
          other.cycleCount == this.cycleCount &&
          other.nextDate == this.nextDate &&
          other.billingDay == this.billingDay &&
          other.resumeDate == this.resumeDate &&
          other.autoRenew == this.autoRenew &&
          other.price == this.price &&
          other.currency == this.currency &&
          other.rate == this.rate &&
          other.categoryId == this.categoryId &&
          other.paymentMethodId == this.paymentMethodId &&
          other.notes == this.notes);
}

class SubscriptionsCompanion extends UpdateCompanion<Subscription> {
  final Value<int> id;
  final Value<String> name;
  final Value<SubscriptionStatus> status;
  final Value<CycleUnit> cycleUnit;
  final Value<int> cycleCount;
  final Value<Day> nextDate;
  final Value<int> billingDay;
  final Value<Day?> resumeDate;
  final Value<bool> autoRenew;
  final Value<int?> price;
  final Value<String> currency;
  final Value<double?> rate;
  final Value<int?> categoryId;
  final Value<int?> paymentMethodId;
  final Value<String> notes;
  const SubscriptionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.status = const Value.absent(),
    this.cycleUnit = const Value.absent(),
    this.cycleCount = const Value.absent(),
    this.nextDate = const Value.absent(),
    this.billingDay = const Value.absent(),
    this.resumeDate = const Value.absent(),
    this.autoRenew = const Value.absent(),
    this.price = const Value.absent(),
    this.currency = const Value.absent(),
    this.rate = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SubscriptionsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required SubscriptionStatus status,
    required CycleUnit cycleUnit,
    required int cycleCount,
    required Day nextDate,
    required int billingDay,
    this.resumeDate = const Value.absent(),
    required bool autoRenew,
    this.price = const Value.absent(),
    required String currency,
    this.rate = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       status = Value(status),
       cycleUnit = Value(cycleUnit),
       cycleCount = Value(cycleCount),
       nextDate = Value(nextDate),
       billingDay = Value(billingDay),
       autoRenew = Value(autoRenew),
       currency = Value(currency);
  static Insertable<Subscription> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? status,
    Expression<String>? cycleUnit,
    Expression<int>? cycleCount,
    Expression<String>? nextDate,
    Expression<int>? billingDay,
    Expression<String>? resumeDate,
    Expression<bool>? autoRenew,
    Expression<int>? price,
    Expression<String>? currency,
    Expression<double>? rate,
    Expression<int>? categoryId,
    Expression<int>? paymentMethodId,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (status != null) 'status': status,
      if (cycleUnit != null) 'cycle_unit': cycleUnit,
      if (cycleCount != null) 'cycle_count': cycleCount,
      if (nextDate != null) 'next_date': nextDate,
      if (billingDay != null) 'billing_day': billingDay,
      if (resumeDate != null) 'resume_date': resumeDate,
      if (autoRenew != null) 'auto_renew': autoRenew,
      if (price != null) 'price': price,
      if (currency != null) 'currency': currency,
      if (rate != null) 'rate': rate,
      if (categoryId != null) 'category_id': categoryId,
      if (paymentMethodId != null) 'payment_method_id': paymentMethodId,
      if (notes != null) 'notes': notes,
    });
  }

  SubscriptionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<SubscriptionStatus>? status,
    Value<CycleUnit>? cycleUnit,
    Value<int>? cycleCount,
    Value<Day>? nextDate,
    Value<int>? billingDay,
    Value<Day?>? resumeDate,
    Value<bool>? autoRenew,
    Value<int?>? price,
    Value<String>? currency,
    Value<double?>? rate,
    Value<int?>? categoryId,
    Value<int?>? paymentMethodId,
    Value<String>? notes,
  }) {
    return SubscriptionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      cycleUnit: cycleUnit ?? this.cycleUnit,
      cycleCount: cycleCount ?? this.cycleCount,
      nextDate: nextDate ?? this.nextDate,
      billingDay: billingDay ?? this.billingDay,
      resumeDate: resumeDate ?? this.resumeDate,
      autoRenew: autoRenew ?? this.autoRenew,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      rate: rate ?? this.rate,
      categoryId: categoryId ?? this.categoryId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      notes: notes ?? this.notes,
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
    if (status.present) {
      map['status'] = Variable<String>(
        $SubscriptionsTable.$converterstatus.toSql(status.value),
      );
    }
    if (cycleUnit.present) {
      map['cycle_unit'] = Variable<String>(
        $SubscriptionsTable.$convertercycleUnit.toSql(cycleUnit.value),
      );
    }
    if (cycleCount.present) {
      map['cycle_count'] = Variable<int>(cycleCount.value);
    }
    if (nextDate.present) {
      map['next_date'] = Variable<String>(
        $SubscriptionsTable.$converternextDate.toSql(nextDate.value),
      );
    }
    if (billingDay.present) {
      map['billing_day'] = Variable<int>(billingDay.value);
    }
    if (resumeDate.present) {
      map['resume_date'] = Variable<String>(
        $SubscriptionsTable.$converterresumeDaten.toSql(resumeDate.value),
      );
    }
    if (autoRenew.present) {
      map['auto_renew'] = Variable<bool>(autoRenew.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (paymentMethodId.present) {
      map['payment_method_id'] = Variable<int>(paymentMethodId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('status: $status, ')
          ..write('cycleUnit: $cycleUnit, ')
          ..write('cycleCount: $cycleCount, ')
          ..write('nextDate: $nextDate, ')
          ..write('billingDay: $billingDay, ')
          ..write('resumeDate: $resumeDate, ')
          ..write('autoRenew: $autoRenew, ')
          ..write('price: $price, ')
          ..write('currency: $currency, ')
          ..write('rate: $rate, ')
          ..write('categoryId: $categoryId, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionFlairsTable extends SubscriptionFlairs
    with TableInfo<$SubscriptionFlairsTable, SubscriptionFlair> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionFlairsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _subscriptionIdMeta = const VerificationMeta(
    'subscriptionId',
  );
  @override
  late final GeneratedColumn<int> subscriptionId = GeneratedColumn<int>(
    'subscription_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subscriptions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _flairIdMeta = const VerificationMeta(
    'flairId',
  );
  @override
  late final GeneratedColumn<int> flairId = GeneratedColumn<int>(
    'flair_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flairs (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [subscriptionId, flairId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_flairs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionFlair> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('subscription_id')) {
      context.handle(
        _subscriptionIdMeta,
        subscriptionId.isAcceptableOrUnknown(
          data['subscription_id']!,
          _subscriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('flair_id')) {
      context.handle(
        _flairIdMeta,
        flairId.isAcceptableOrUnknown(data['flair_id']!, _flairIdMeta),
      );
    } else if (isInserting) {
      context.missing(_flairIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {subscriptionId, flairId};
  @override
  SubscriptionFlair map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionFlair(
      subscriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subscription_id'],
      )!,
      flairId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flair_id'],
      )!,
    );
  }

  @override
  $SubscriptionFlairsTable createAlias(String alias) {
    return $SubscriptionFlairsTable(attachedDatabase, alias);
  }
}

class SubscriptionFlair extends DataClass
    implements Insertable<SubscriptionFlair> {
  final int subscriptionId;
  final int flairId;
  const SubscriptionFlair({
    required this.subscriptionId,
    required this.flairId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['subscription_id'] = Variable<int>(subscriptionId);
    map['flair_id'] = Variable<int>(flairId);
    return map;
  }

  SubscriptionFlairsCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionFlairsCompanion(
      subscriptionId: Value(subscriptionId),
      flairId: Value(flairId),
    );
  }

  factory SubscriptionFlair.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionFlair(
      subscriptionId: serializer.fromJson<int>(json['subscriptionId']),
      flairId: serializer.fromJson<int>(json['flairId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'subscriptionId': serializer.toJson<int>(subscriptionId),
      'flairId': serializer.toJson<int>(flairId),
    };
  }

  SubscriptionFlair copyWith({int? subscriptionId, int? flairId}) =>
      SubscriptionFlair(
        subscriptionId: subscriptionId ?? this.subscriptionId,
        flairId: flairId ?? this.flairId,
      );
  SubscriptionFlair copyWithCompanion(SubscriptionFlairsCompanion data) {
    return SubscriptionFlair(
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      flairId: data.flairId.present ? data.flairId.value : this.flairId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionFlair(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('flairId: $flairId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(subscriptionId, flairId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionFlair &&
          other.subscriptionId == this.subscriptionId &&
          other.flairId == this.flairId);
}

class SubscriptionFlairsCompanion extends UpdateCompanion<SubscriptionFlair> {
  final Value<int> subscriptionId;
  final Value<int> flairId;
  final Value<int> rowid;
  const SubscriptionFlairsCompanion({
    this.subscriptionId = const Value.absent(),
    this.flairId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionFlairsCompanion.insert({
    required int subscriptionId,
    required int flairId,
    this.rowid = const Value.absent(),
  }) : subscriptionId = Value(subscriptionId),
       flairId = Value(flairId);
  static Insertable<SubscriptionFlair> custom({
    Expression<int>? subscriptionId,
    Expression<int>? flairId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (flairId != null) 'flair_id': flairId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionFlairsCompanion copyWith({
    Value<int>? subscriptionId,
    Value<int>? flairId,
    Value<int>? rowid,
  }) {
    return SubscriptionFlairsCompanion(
      subscriptionId: subscriptionId ?? this.subscriptionId,
      flairId: flairId ?? this.flairId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<int>(subscriptionId.value);
    }
    if (flairId.present) {
      map['flair_id'] = Variable<int>(flairId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionFlairsCompanion(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('flairId: $flairId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubscriptionRemindersTable extends SubscriptionReminders
    with TableInfo<$SubscriptionRemindersTable, SubscriptionReminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubscriptionRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _subscriptionIdMeta = const VerificationMeta(
    'subscriptionId',
  );
  @override
  late final GeneratedColumn<int> subscriptionId = GeneratedColumn<int>(
    'subscription_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subscriptions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _daysBeforeMeta = const VerificationMeta(
    'daysBefore',
  );
  @override
  late final GeneratedColumn<int> daysBefore = GeneratedColumn<int>(
    'days_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [subscriptionId, daysBefore];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subscription_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<SubscriptionReminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('subscription_id')) {
      context.handle(
        _subscriptionIdMeta,
        subscriptionId.isAcceptableOrUnknown(
          data['subscription_id']!,
          _subscriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('days_before')) {
      context.handle(
        _daysBeforeMeta,
        daysBefore.isAcceptableOrUnknown(data['days_before']!, _daysBeforeMeta),
      );
    } else if (isInserting) {
      context.missing(_daysBeforeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {subscriptionId, daysBefore};
  @override
  SubscriptionReminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SubscriptionReminder(
      subscriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subscription_id'],
      )!,
      daysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_before'],
      )!,
    );
  }

  @override
  $SubscriptionRemindersTable createAlias(String alias) {
    return $SubscriptionRemindersTable(attachedDatabase, alias);
  }
}

class SubscriptionReminder extends DataClass
    implements Insertable<SubscriptionReminder> {
  final int subscriptionId;
  final int daysBefore;
  const SubscriptionReminder({
    required this.subscriptionId,
    required this.daysBefore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['subscription_id'] = Variable<int>(subscriptionId);
    map['days_before'] = Variable<int>(daysBefore);
    return map;
  }

  SubscriptionRemindersCompanion toCompanion(bool nullToAbsent) {
    return SubscriptionRemindersCompanion(
      subscriptionId: Value(subscriptionId),
      daysBefore: Value(daysBefore),
    );
  }

  factory SubscriptionReminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SubscriptionReminder(
      subscriptionId: serializer.fromJson<int>(json['subscriptionId']),
      daysBefore: serializer.fromJson<int>(json['daysBefore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'subscriptionId': serializer.toJson<int>(subscriptionId),
      'daysBefore': serializer.toJson<int>(daysBefore),
    };
  }

  SubscriptionReminder copyWith({int? subscriptionId, int? daysBefore}) =>
      SubscriptionReminder(
        subscriptionId: subscriptionId ?? this.subscriptionId,
        daysBefore: daysBefore ?? this.daysBefore,
      );
  SubscriptionReminder copyWithCompanion(SubscriptionRemindersCompanion data) {
    return SubscriptionReminder(
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      daysBefore: data.daysBefore.present
          ? data.daysBefore.value
          : this.daysBefore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionReminder(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('daysBefore: $daysBefore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(subscriptionId, daysBefore);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SubscriptionReminder &&
          other.subscriptionId == this.subscriptionId &&
          other.daysBefore == this.daysBefore);
}

class SubscriptionRemindersCompanion
    extends UpdateCompanion<SubscriptionReminder> {
  final Value<int> subscriptionId;
  final Value<int> daysBefore;
  final Value<int> rowid;
  const SubscriptionRemindersCompanion({
    this.subscriptionId = const Value.absent(),
    this.daysBefore = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubscriptionRemindersCompanion.insert({
    required int subscriptionId,
    required int daysBefore,
    this.rowid = const Value.absent(),
  }) : subscriptionId = Value(subscriptionId),
       daysBefore = Value(daysBefore);
  static Insertable<SubscriptionReminder> custom({
    Expression<int>? subscriptionId,
    Expression<int>? daysBefore,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (daysBefore != null) 'days_before': daysBefore,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubscriptionRemindersCompanion copyWith({
    Value<int>? subscriptionId,
    Value<int>? daysBefore,
    Value<int>? rowid,
  }) {
    return SubscriptionRemindersCompanion(
      subscriptionId: subscriptionId ?? this.subscriptionId,
      daysBefore: daysBefore ?? this.daysBefore,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<int>(subscriptionId.value);
    }
    if (daysBefore.present) {
      map['days_before'] = Variable<int>(daysBefore.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubscriptionRemindersCompanion(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('daysBefore: $daysBefore, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _subscriptionIdMeta = const VerificationMeta(
    'subscriptionId',
  );
  @override
  late final GeneratedColumn<int> subscriptionId = GeneratedColumn<int>(
    'subscription_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subscriptions (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Day, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Day>($PaymentsTable.$converterdate);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateMeta = const VerificationMeta('rate');
  @override
  late final GeneratedColumn<double> rate = GeneratedColumn<double>(
    'rate',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    subscriptionId,
    date,
    amount,
    currency,
    rate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('subscription_id')) {
      context.handle(
        _subscriptionIdMeta,
        subscriptionId.isAcceptableOrUnknown(
          data['subscription_id']!,
          _subscriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    if (data.containsKey('rate')) {
      context.handle(
        _rateMeta,
        rate.isAcceptableOrUnknown(data['rate']!, _rateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      subscriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subscription_id'],
      )!,
      date: $PaymentsTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      ),
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      rate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate'],
      ),
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }

  static TypeConverter<Day, String> $converterdate = const DayConverter();
}

class Payment extends DataClass implements Insertable<Payment> {
  final int id;
  final int subscriptionId;
  final Day date;
  final int? amount;
  final String currency;

  /// The rate when it was paid, so later rate changes don't alter history.
  final double? rate;
  const Payment({
    required this.id,
    required this.subscriptionId,
    required this.date,
    this.amount,
    required this.currency,
    this.rate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['subscription_id'] = Variable<int>(subscriptionId);
    {
      map['date'] = Variable<String>($PaymentsTable.$converterdate.toSql(date));
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<int>(amount);
    }
    map['currency'] = Variable<String>(currency);
    if (!nullToAbsent || rate != null) {
      map['rate'] = Variable<double>(rate);
    }
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      subscriptionId: Value(subscriptionId),
      date: Value(date),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      currency: Value(currency),
      rate: rate == null && nullToAbsent ? const Value.absent() : Value(rate),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<int>(json['id']),
      subscriptionId: serializer.fromJson<int>(json['subscriptionId']),
      date: serializer.fromJson<Day>(json['date']),
      amount: serializer.fromJson<int?>(json['amount']),
      currency: serializer.fromJson<String>(json['currency']),
      rate: serializer.fromJson<double?>(json['rate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'subscriptionId': serializer.toJson<int>(subscriptionId),
      'date': serializer.toJson<Day>(date),
      'amount': serializer.toJson<int?>(amount),
      'currency': serializer.toJson<String>(currency),
      'rate': serializer.toJson<double?>(rate),
    };
  }

  Payment copyWith({
    int? id,
    int? subscriptionId,
    Day? date,
    Value<int?> amount = const Value.absent(),
    String? currency,
    Value<double?> rate = const Value.absent(),
  }) => Payment(
    id: id ?? this.id,
    subscriptionId: subscriptionId ?? this.subscriptionId,
    date: date ?? this.date,
    amount: amount.present ? amount.value : this.amount,
    currency: currency ?? this.currency,
    rate: rate.present ? rate.value : this.rate,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      currency: data.currency.present ? data.currency.value : this.currency,
      rate: data.rate.present ? data.rate.value : this.rate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('rate: $rate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, subscriptionId, date, amount, currency, rate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.subscriptionId == this.subscriptionId &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.currency == this.currency &&
          other.rate == this.rate);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<int> id;
  final Value<int> subscriptionId;
  final Value<Day> date;
  final Value<int?> amount;
  final Value<String> currency;
  final Value<double?> rate;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.subscriptionId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.currency = const Value.absent(),
    this.rate = const Value.absent(),
  });
  PaymentsCompanion.insert({
    this.id = const Value.absent(),
    required int subscriptionId,
    required Day date,
    this.amount = const Value.absent(),
    required String currency,
    this.rate = const Value.absent(),
  }) : subscriptionId = Value(subscriptionId),
       date = Value(date),
       currency = Value(currency);
  static Insertable<Payment> custom({
    Expression<int>? id,
    Expression<int>? subscriptionId,
    Expression<String>? date,
    Expression<int>? amount,
    Expression<String>? currency,
    Expression<double>? rate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (currency != null) 'currency': currency,
      if (rate != null) 'rate': rate,
    });
  }

  PaymentsCompanion copyWith({
    Value<int>? id,
    Value<int>? subscriptionId,
    Value<Day>? date,
    Value<int?>? amount,
    Value<String>? currency,
    Value<double?>? rate,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      rate: rate ?? this.rate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<int>(subscriptionId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $PaymentsTable.$converterdate.toSql(date.value),
      );
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (rate.present) {
      map['rate'] = Variable<double>(rate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('currency: $currency, ')
          ..write('rate: $rate')
          ..write(')'))
        .toString();
  }
}

class $PriceChangesTable extends PriceChanges
    with TableInfo<$PriceChangesTable, PriceChange> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PriceChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _subscriptionIdMeta = const VerificationMeta(
    'subscriptionId',
  );
  @override
  late final GeneratedColumn<int> subscriptionId = GeneratedColumn<int>(
    'subscription_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES subscriptions (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Day, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Day>($PriceChangesTable.$converterstartDate);
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    subscriptionId,
    startDate,
    price,
    currency,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'price_changes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PriceChange> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('subscription_id')) {
      context.handle(
        _subscriptionIdMeta,
        subscriptionId.isAcceptableOrUnknown(
          data['subscription_id']!,
          _subscriptionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_subscriptionIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    } else if (isInserting) {
      context.missing(_currencyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {subscriptionId, startDate};
  @override
  PriceChange map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PriceChange(
      subscriptionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subscription_id'],
      )!,
      startDate: $PriceChangesTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
    );
  }

  @override
  $PriceChangesTable createAlias(String alias) {
    return $PriceChangesTable(attachedDatabase, alias);
  }

  static TypeConverter<Day, String> $converterstartDate = const DayConverter();
}

class PriceChange extends DataClass implements Insertable<PriceChange> {
  final int subscriptionId;

  /// The first date this price applies to.
  final Day startDate;
  final int price;
  final String currency;
  const PriceChange({
    required this.subscriptionId,
    required this.startDate,
    required this.price,
    required this.currency,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['subscription_id'] = Variable<int>(subscriptionId);
    {
      map['start_date'] = Variable<String>(
        $PriceChangesTable.$converterstartDate.toSql(startDate),
      );
    }
    map['price'] = Variable<int>(price);
    map['currency'] = Variable<String>(currency);
    return map;
  }

  PriceChangesCompanion toCompanion(bool nullToAbsent) {
    return PriceChangesCompanion(
      subscriptionId: Value(subscriptionId),
      startDate: Value(startDate),
      price: Value(price),
      currency: Value(currency),
    );
  }

  factory PriceChange.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PriceChange(
      subscriptionId: serializer.fromJson<int>(json['subscriptionId']),
      startDate: serializer.fromJson<Day>(json['startDate']),
      price: serializer.fromJson<int>(json['price']),
      currency: serializer.fromJson<String>(json['currency']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'subscriptionId': serializer.toJson<int>(subscriptionId),
      'startDate': serializer.toJson<Day>(startDate),
      'price': serializer.toJson<int>(price),
      'currency': serializer.toJson<String>(currency),
    };
  }

  PriceChange copyWith({
    int? subscriptionId,
    Day? startDate,
    int? price,
    String? currency,
  }) => PriceChange(
    subscriptionId: subscriptionId ?? this.subscriptionId,
    startDate: startDate ?? this.startDate,
    price: price ?? this.price,
    currency: currency ?? this.currency,
  );
  PriceChange copyWithCompanion(PriceChangesCompanion data) {
    return PriceChange(
      subscriptionId: data.subscriptionId.present
          ? data.subscriptionId.value
          : this.subscriptionId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      price: data.price.present ? data.price.value : this.price,
      currency: data.currency.present ? data.currency.value : this.currency,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PriceChange(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('startDate: $startDate, ')
          ..write('price: $price, ')
          ..write('currency: $currency')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(subscriptionId, startDate, price, currency);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PriceChange &&
          other.subscriptionId == this.subscriptionId &&
          other.startDate == this.startDate &&
          other.price == this.price &&
          other.currency == this.currency);
}

class PriceChangesCompanion extends UpdateCompanion<PriceChange> {
  final Value<int> subscriptionId;
  final Value<Day> startDate;
  final Value<int> price;
  final Value<String> currency;
  final Value<int> rowid;
  const PriceChangesCompanion({
    this.subscriptionId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.price = const Value.absent(),
    this.currency = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PriceChangesCompanion.insert({
    required int subscriptionId,
    required Day startDate,
    required int price,
    required String currency,
    this.rowid = const Value.absent(),
  }) : subscriptionId = Value(subscriptionId),
       startDate = Value(startDate),
       price = Value(price),
       currency = Value(currency);
  static Insertable<PriceChange> custom({
    Expression<int>? subscriptionId,
    Expression<String>? startDate,
    Expression<int>? price,
    Expression<String>? currency,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (subscriptionId != null) 'subscription_id': subscriptionId,
      if (startDate != null) 'start_date': startDate,
      if (price != null) 'price': price,
      if (currency != null) 'currency': currency,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PriceChangesCompanion copyWith({
    Value<int>? subscriptionId,
    Value<Day>? startDate,
    Value<int>? price,
    Value<String>? currency,
    Value<int>? rowid,
  }) {
    return PriceChangesCompanion(
      subscriptionId: subscriptionId ?? this.subscriptionId,
      startDate: startDate ?? this.startDate,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (subscriptionId.present) {
      map['subscription_id'] = Variable<int>(subscriptionId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $PriceChangesTable.$converterstartDate.toSql(startDate.value),
      );
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PriceChangesCompanion(')
          ..write('subscriptionId: $subscriptionId, ')
          ..write('startDate: $startDate, ')
          ..write('price: $price, ')
          ..write('currency: $currency, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, AppSettings> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _defaultCurrencyMeta = const VerificationMeta(
    'defaultCurrency',
  );
  @override
  late final GeneratedColumn<String> defaultCurrency = GeneratedColumn<String>(
    'default_currency',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('INR'),
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(540),
  );
  static const VerificationMeta _remindOnDayMeta = const VerificationMeta(
    'remindOnDay',
  );
  @override
  late final GeneratedColumn<bool> remindOnDay = GeneratedColumn<bool>(
    'remind_on_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_on_day" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remind3DaysMeta = const VerificationMeta(
    'remind3Days',
  );
  @override
  late final GeneratedColumn<bool> remind3Days = GeneratedColumn<bool>(
    'remind3_days',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind3_days" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remind7DaysMeta = const VerificationMeta(
    'remind7Days',
  );
  @override
  late final GeneratedColumn<bool> remind7Days = GeneratedColumn<bool>(
    'remind7_days',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind7_days" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _remindTrialEndMeta = const VerificationMeta(
    'remindTrialEnd',
  );
  @override
  late final GeneratedColumn<bool> remindTrialEnd = GeneratedColumn<bool>(
    'remind_trial_end',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("remind_trial_end" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DayFormat, String> dateFormat =
      GeneratedColumn<String>(
        'date_format',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(DayFormat.dayFirst.name),
      ).withConverter<DayFormat>($SettingsTable.$converterdateFormat);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    defaultCurrency,
    theme,
    reminderMinute,
    remindOnDay,
    remind3Days,
    remind7Days,
    remindTrialEnd,
    lastBackupAt,
    dateFormat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettings> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('default_currency')) {
      context.handle(
        _defaultCurrencyMeta,
        defaultCurrency.isAcceptableOrUnknown(
          data['default_currency']!,
          _defaultCurrencyMeta,
        ),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('remind_on_day')) {
      context.handle(
        _remindOnDayMeta,
        remindOnDay.isAcceptableOrUnknown(
          data['remind_on_day']!,
          _remindOnDayMeta,
        ),
      );
    }
    if (data.containsKey('remind3_days')) {
      context.handle(
        _remind3DaysMeta,
        remind3Days.isAcceptableOrUnknown(
          data['remind3_days']!,
          _remind3DaysMeta,
        ),
      );
    }
    if (data.containsKey('remind7_days')) {
      context.handle(
        _remind7DaysMeta,
        remind7Days.isAcceptableOrUnknown(
          data['remind7_days']!,
          _remind7DaysMeta,
        ),
      );
    }
    if (data.containsKey('remind_trial_end')) {
      context.handle(
        _remindTrialEndMeta,
        remindTrialEnd.isAcceptableOrUnknown(
          data['remind_trial_end']!,
          _remindTrialEndMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettings map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettings(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      defaultCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_currency'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
      remindOnDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_on_day'],
      )!,
      remind3Days: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind3_days'],
      )!,
      remind7Days: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind7_days'],
      )!,
      remindTrialEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}remind_trial_end'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_backup_at'],
      ),
      dateFormat: $SettingsTable.$converterdateFormat.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date_format'],
        )!,
      ),
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DayFormat, String, String> $converterdateFormat =
      const EnumNameConverter<DayFormat>(DayFormat.values);
}

class AppSettings extends DataClass implements Insertable<AppSettings> {
  final int id;
  final String defaultCurrency;

  /// The name of an `AppTheme`.
  final String theme;

  /// Minutes after midnight; 540 is 9:00.
  final int reminderMinute;
  final bool remindOnDay;
  final bool remind3Days;

  /// Semi-annual and annual plans only.
  final bool remind7Days;
  final bool remindTrialEnd;
  final DateTime? lastBackupAt;
  final DayFormat dateFormat;
  const AppSettings({
    required this.id,
    required this.defaultCurrency,
    required this.theme,
    required this.reminderMinute,
    required this.remindOnDay,
    required this.remind3Days,
    required this.remind7Days,
    required this.remindTrialEnd,
    this.lastBackupAt,
    required this.dateFormat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['default_currency'] = Variable<String>(defaultCurrency);
    map['theme'] = Variable<String>(theme);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    map['remind_on_day'] = Variable<bool>(remindOnDay);
    map['remind3_days'] = Variable<bool>(remind3Days);
    map['remind7_days'] = Variable<bool>(remind7Days);
    map['remind_trial_end'] = Variable<bool>(remindTrialEnd);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    {
      map['date_format'] = Variable<String>(
        $SettingsTable.$converterdateFormat.toSql(dateFormat),
      );
    }
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      defaultCurrency: Value(defaultCurrency),
      theme: Value(theme),
      reminderMinute: Value(reminderMinute),
      remindOnDay: Value(remindOnDay),
      remind3Days: Value(remind3Days),
      remind7Days: Value(remind7Days),
      remindTrialEnd: Value(remindTrialEnd),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      dateFormat: Value(dateFormat),
    );
  }

  factory AppSettings.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettings(
      id: serializer.fromJson<int>(json['id']),
      defaultCurrency: serializer.fromJson<String>(json['defaultCurrency']),
      theme: serializer.fromJson<String>(json['theme']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
      remindOnDay: serializer.fromJson<bool>(json['remindOnDay']),
      remind3Days: serializer.fromJson<bool>(json['remind3Days']),
      remind7Days: serializer.fromJson<bool>(json['remind7Days']),
      remindTrialEnd: serializer.fromJson<bool>(json['remindTrialEnd']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
      dateFormat: $SettingsTable.$converterdateFormat.fromJson(
        serializer.fromJson<String>(json['dateFormat']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'defaultCurrency': serializer.toJson<String>(defaultCurrency),
      'theme': serializer.toJson<String>(theme),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
      'remindOnDay': serializer.toJson<bool>(remindOnDay),
      'remind3Days': serializer.toJson<bool>(remind3Days),
      'remind7Days': serializer.toJson<bool>(remind7Days),
      'remindTrialEnd': serializer.toJson<bool>(remindTrialEnd),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
      'dateFormat': serializer.toJson<String>(
        $SettingsTable.$converterdateFormat.toJson(dateFormat),
      ),
    };
  }

  AppSettings copyWith({
    int? id,
    String? defaultCurrency,
    String? theme,
    int? reminderMinute,
    bool? remindOnDay,
    bool? remind3Days,
    bool? remind7Days,
    bool? remindTrialEnd,
    Value<DateTime?> lastBackupAt = const Value.absent(),
    DayFormat? dateFormat,
  }) => AppSettings(
    id: id ?? this.id,
    defaultCurrency: defaultCurrency ?? this.defaultCurrency,
    theme: theme ?? this.theme,
    reminderMinute: reminderMinute ?? this.reminderMinute,
    remindOnDay: remindOnDay ?? this.remindOnDay,
    remind3Days: remind3Days ?? this.remind3Days,
    remind7Days: remind7Days ?? this.remind7Days,
    remindTrialEnd: remindTrialEnd ?? this.remindTrialEnd,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    dateFormat: dateFormat ?? this.dateFormat,
  );
  AppSettings copyWithCompanion(SettingsCompanion data) {
    return AppSettings(
      id: data.id.present ? data.id.value : this.id,
      defaultCurrency: data.defaultCurrency.present
          ? data.defaultCurrency.value
          : this.defaultCurrency,
      theme: data.theme.present ? data.theme.value : this.theme,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      remindOnDay: data.remindOnDay.present
          ? data.remindOnDay.value
          : this.remindOnDay,
      remind3Days: data.remind3Days.present
          ? data.remind3Days.value
          : this.remind3Days,
      remind7Days: data.remind7Days.present
          ? data.remind7Days.value
          : this.remind7Days,
      remindTrialEnd: data.remindTrialEnd.present
          ? data.remindTrialEnd.value
          : this.remindTrialEnd,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      dateFormat: data.dateFormat.present
          ? data.dateFormat.value
          : this.dateFormat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettings(')
          ..write('id: $id, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('theme: $theme, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('remindOnDay: $remindOnDay, ')
          ..write('remind3Days: $remind3Days, ')
          ..write('remind7Days: $remind7Days, ')
          ..write('remindTrialEnd: $remindTrialEnd, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('dateFormat: $dateFormat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    defaultCurrency,
    theme,
    reminderMinute,
    remindOnDay,
    remind3Days,
    remind7Days,
    remindTrialEnd,
    lastBackupAt,
    dateFormat,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettings &&
          other.id == this.id &&
          other.defaultCurrency == this.defaultCurrency &&
          other.theme == this.theme &&
          other.reminderMinute == this.reminderMinute &&
          other.remindOnDay == this.remindOnDay &&
          other.remind3Days == this.remind3Days &&
          other.remind7Days == this.remind7Days &&
          other.remindTrialEnd == this.remindTrialEnd &&
          other.lastBackupAt == this.lastBackupAt &&
          other.dateFormat == this.dateFormat);
}

class SettingsCompanion extends UpdateCompanion<AppSettings> {
  final Value<int> id;
  final Value<String> defaultCurrency;
  final Value<String> theme;
  final Value<int> reminderMinute;
  final Value<bool> remindOnDay;
  final Value<bool> remind3Days;
  final Value<bool> remind7Days;
  final Value<bool> remindTrialEnd;
  final Value<DateTime?> lastBackupAt;
  final Value<DayFormat> dateFormat;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.theme = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.remindOnDay = const Value.absent(),
    this.remind3Days = const Value.absent(),
    this.remind7Days = const Value.absent(),
    this.remindTrialEnd = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.dateFormat = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.defaultCurrency = const Value.absent(),
    this.theme = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.remindOnDay = const Value.absent(),
    this.remind3Days = const Value.absent(),
    this.remind7Days = const Value.absent(),
    this.remindTrialEnd = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.dateFormat = const Value.absent(),
  });
  static Insertable<AppSettings> custom({
    Expression<int>? id,
    Expression<String>? defaultCurrency,
    Expression<String>? theme,
    Expression<int>? reminderMinute,
    Expression<bool>? remindOnDay,
    Expression<bool>? remind3Days,
    Expression<bool>? remind7Days,
    Expression<bool>? remindTrialEnd,
    Expression<DateTime>? lastBackupAt,
    Expression<String>? dateFormat,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (defaultCurrency != null) 'default_currency': defaultCurrency,
      if (theme != null) 'theme': theme,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (remindOnDay != null) 'remind_on_day': remindOnDay,
      if (remind3Days != null) 'remind3_days': remind3Days,
      if (remind7Days != null) 'remind7_days': remind7Days,
      if (remindTrialEnd != null) 'remind_trial_end': remindTrialEnd,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (dateFormat != null) 'date_format': dateFormat,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? defaultCurrency,
    Value<String>? theme,
    Value<int>? reminderMinute,
    Value<bool>? remindOnDay,
    Value<bool>? remind3Days,
    Value<bool>? remind7Days,
    Value<bool>? remindTrialEnd,
    Value<DateTime?>? lastBackupAt,
    Value<DayFormat>? dateFormat,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
      theme: theme ?? this.theme,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      remindOnDay: remindOnDay ?? this.remindOnDay,
      remind3Days: remind3Days ?? this.remind3Days,
      remind7Days: remind7Days ?? this.remind7Days,
      remindTrialEnd: remindTrialEnd ?? this.remindTrialEnd,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      dateFormat: dateFormat ?? this.dateFormat,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (defaultCurrency.present) {
      map['default_currency'] = Variable<String>(defaultCurrency.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (remindOnDay.present) {
      map['remind_on_day'] = Variable<bool>(remindOnDay.value);
    }
    if (remind3Days.present) {
      map['remind3_days'] = Variable<bool>(remind3Days.value);
    }
    if (remind7Days.present) {
      map['remind7_days'] = Variable<bool>(remind7Days.value);
    }
    if (remindTrialEnd.present) {
      map['remind_trial_end'] = Variable<bool>(remindTrialEnd.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    if (dateFormat.present) {
      map['date_format'] = Variable<String>(
        $SettingsTable.$converterdateFormat.toSql(dateFormat.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('defaultCurrency: $defaultCurrency, ')
          ..write('theme: $theme, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('remindOnDay: $remindOnDay, ')
          ..write('remind3Days: $remind3Days, ')
          ..write('remind7Days: $remind7Days, ')
          ..write('remindTrialEnd: $remindTrialEnd, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('dateFormat: $dateFormat')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $FlairsTable flairs = $FlairsTable(this);
  late final $PaymentMethodsTable paymentMethods = $PaymentMethodsTable(this);
  late final $SubscriptionsTable subscriptions = $SubscriptionsTable(this);
  late final $SubscriptionFlairsTable subscriptionFlairs =
      $SubscriptionFlairsTable(this);
  late final $SubscriptionRemindersTable subscriptionReminders =
      $SubscriptionRemindersTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $PriceChangesTable priceChanges = $PriceChangesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categories,
    flairs,
    paymentMethods,
    subscriptions,
    subscriptionFlairs,
    subscriptionReminders,
    payments,
    priceChanges,
    settings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscriptions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'payment_methods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscriptions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subscriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscription_flairs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'flairs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscription_flairs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subscriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('subscription_reminders', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subscriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('payments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'subscriptions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('price_changes', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      required String name,
      required int color,
      required String icon,
      Value<bool> inSubscriptions,
      Value<bool> inExpenses,
      Value<bool> inBudget,
      Value<bool> archived,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> color,
      Value<String> icon,
      Value<bool> inSubscriptions,
      Value<bool> inExpenses,
      Value<bool> inBudget,
      Value<bool> archived,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, ItemCategory> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SubscriptionsTable, List<Subscription>>
  _subscriptionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.subscriptions,
    aliasName: 'categories__id__subscriptions__category_id',
  );

  $$SubscriptionsTableProcessedTableManager get subscriptionsRefs {
    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subscriptionsRefsTable($_db));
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

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inSubscriptions => $composableBuilder(
    column: $table.inSubscriptions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inExpenses => $composableBuilder(
    column: $table.inExpenses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inBudget => $composableBuilder(
    column: $table.inBudget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subscriptionsRefs(
    Expression<bool> Function($$SubscriptionsTableFilterComposer f) f,
  ) {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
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

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inSubscriptions => $composableBuilder(
    column: $table.inSubscriptions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inExpenses => $composableBuilder(
    column: $table.inExpenses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inBudget => $composableBuilder(
    column: $table.inBudget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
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

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<bool> get inSubscriptions => $composableBuilder(
    column: $table.inSubscriptions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get inExpenses => $composableBuilder(
    column: $table.inExpenses,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get inBudget =>
      $composableBuilder(column: $table.inBudget, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> subscriptionsRefs<T extends Object>(
    Expression<T> Function($$SubscriptionsTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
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
          ItemCategory,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (ItemCategory, $$CategoriesTableReferences),
          ItemCategory,
          PrefetchHooks Function({bool subscriptionsRefs})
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
                Value<int> color = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<bool> inSubscriptions = const Value.absent(),
                Value<bool> inExpenses = const Value.absent(),
                Value<bool> inBudget = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                color: color,
                icon: icon,
                inSubscriptions: inSubscriptions,
                inExpenses: inExpenses,
                inBudget: inBudget,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int color,
                required String icon,
                Value<bool> inSubscriptions = const Value.absent(),
                Value<bool> inExpenses = const Value.absent(),
                Value<bool> inBudget = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                color: color,
                icon: icon,
                inSubscriptions: inSubscriptions,
                inExpenses: inExpenses,
                inBudget: inBudget,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionsRefs) db.subscriptions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionsRefs)
                    await $_getPrefetchedData<
                      ItemCategory,
                      $CategoriesTable,
                      Subscription
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._subscriptionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).subscriptionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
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
      ItemCategory,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (ItemCategory, $$CategoriesTableReferences),
      ItemCategory,
      PrefetchHooks Function({bool subscriptionsRefs})
    >;
typedef $$FlairsTableCreateCompanionBuilder =
    FlairsCompanion Function({
      Value<int> id,
      required String name,
      required int color,
      Value<bool> archived,
    });
typedef $$FlairsTableUpdateCompanionBuilder =
    FlairsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> color,
      Value<bool> archived,
    });

final class $$FlairsTableReferences
    extends BaseReferences<_$AppDatabase, $FlairsTable, Flair> {
  $$FlairsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SubscriptionFlairsTable, List<SubscriptionFlair>>
  _subscriptionFlairsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.subscriptionFlairs,
        aliasName: 'flairs__id__subscription_flairs__flair_id',
      );

  $$SubscriptionFlairsTableProcessedTableManager get subscriptionFlairsRefs {
    final manager = $$SubscriptionFlairsTableTableManager(
      $_db,
      $_db.subscriptionFlairs,
    ).filter((f) => f.flairId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _subscriptionFlairsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FlairsTableFilterComposer
    extends Composer<_$AppDatabase, $FlairsTable> {
  $$FlairsTableFilterComposer({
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

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subscriptionFlairsRefs(
    Expression<bool> Function($$SubscriptionFlairsTableFilterComposer f) f,
  ) {
    final $$SubscriptionFlairsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptionFlairs,
      getReferencedColumn: (t) => t.flairId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionFlairsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptionFlairs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlairsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlairsTable> {
  $$FlairsTableOrderingComposer({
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

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlairsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlairsTable> {
  $$FlairsTableAnnotationComposer({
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

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> subscriptionFlairsRefs<T extends Object>(
    Expression<T> Function($$SubscriptionFlairsTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionFlairsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.subscriptionFlairs,
          getReferencedColumn: (t) => t.flairId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionFlairsTableAnnotationComposer(
                $db: $db,
                $table: $db.subscriptionFlairs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$FlairsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlairsTable,
          Flair,
          $$FlairsTableFilterComposer,
          $$FlairsTableOrderingComposer,
          $$FlairsTableAnnotationComposer,
          $$FlairsTableCreateCompanionBuilder,
          $$FlairsTableUpdateCompanionBuilder,
          (Flair, $$FlairsTableReferences),
          Flair,
          PrefetchHooks Function({bool subscriptionFlairsRefs})
        > {
  $$FlairsTableTableManager(_$AppDatabase db, $FlairsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlairsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlairsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlairsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => FlairsCompanion(
                id: id,
                name: name,
                color: color,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int color,
                Value<bool> archived = const Value.absent(),
              }) => FlairsCompanion.insert(
                id: id,
                name: name,
                color: color,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$FlairsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionFlairsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionFlairsRefs) db.subscriptionFlairs,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionFlairsRefs)
                    await $_getPrefetchedData<
                      Flair,
                      $FlairsTable,
                      SubscriptionFlair
                    >(
                      currentTable: table,
                      referencedTable: $$FlairsTableReferences
                          ._subscriptionFlairsRefsTable(db),
                      managerFromTypedResult: (p0) => $$FlairsTableReferences(
                        db,
                        table,
                        p0,
                      ).subscriptionFlairsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.flairId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FlairsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlairsTable,
      Flair,
      $$FlairsTableFilterComposer,
      $$FlairsTableOrderingComposer,
      $$FlairsTableAnnotationComposer,
      $$FlairsTableCreateCompanionBuilder,
      $$FlairsTableUpdateCompanionBuilder,
      (Flair, $$FlairsTableReferences),
      Flair,
      PrefetchHooks Function({bool subscriptionFlairsRefs})
    >;
typedef $$PaymentMethodsTableCreateCompanionBuilder =
    PaymentMethodsCompanion Function({
      Value<int> id,
      required String name,
      Value<bool> archived,
    });
typedef $$PaymentMethodsTableUpdateCompanionBuilder =
    PaymentMethodsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> archived,
    });

final class $$PaymentMethodsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentMethodsTable, PaymentMethod> {
  $$PaymentMethodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$SubscriptionsTable, List<Subscription>>
  _subscriptionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.subscriptions,
    aliasName: 'payment_methods__id__subscriptions__payment_method_id',
  );

  $$SubscriptionsTableProcessedTableManager get subscriptionsRefs {
    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.paymentMethodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_subscriptionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PaymentMethodsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableFilterComposer({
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

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> subscriptionsRefs(
    Expression<bool> Function($$SubscriptionsTableFilterComposer f) f,
  ) {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.paymentMethodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentMethodsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableOrderingComposer({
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

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentMethodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableAnnotationComposer({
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

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  Expression<T> subscriptionsRefs<T extends Object>(
    Expression<T> Function($$SubscriptionsTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.paymentMethodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentMethodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentMethodsTable,
          PaymentMethod,
          $$PaymentMethodsTableFilterComposer,
          $$PaymentMethodsTableOrderingComposer,
          $$PaymentMethodsTableAnnotationComposer,
          $$PaymentMethodsTableCreateCompanionBuilder,
          $$PaymentMethodsTableUpdateCompanionBuilder,
          (PaymentMethod, $$PaymentMethodsTableReferences),
          PaymentMethod,
          PrefetchHooks Function({bool subscriptionsRefs})
        > {
  $$PaymentMethodsTableTableManager(
    _$AppDatabase db,
    $PaymentMethodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentMethodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentMethodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentMethodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> archived = const Value.absent(),
              }) => PaymentMethodsCompanion(
                id: id,
                name: name,
                archived: archived,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> archived = const Value.absent(),
              }) => PaymentMethodsCompanion.insert(
                id: id,
                name: name,
                archived: archived,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentMethodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (subscriptionsRefs) db.subscriptions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (subscriptionsRefs)
                    await $_getPrefetchedData<
                      PaymentMethod,
                      $PaymentMethodsTable,
                      Subscription
                    >(
                      currentTable: table,
                      referencedTable: $$PaymentMethodsTableReferences
                          ._subscriptionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PaymentMethodsTableReferences(
                            db,
                            table,
                            p0,
                          ).subscriptionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.paymentMethodId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PaymentMethodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentMethodsTable,
      PaymentMethod,
      $$PaymentMethodsTableFilterComposer,
      $$PaymentMethodsTableOrderingComposer,
      $$PaymentMethodsTableAnnotationComposer,
      $$PaymentMethodsTableCreateCompanionBuilder,
      $$PaymentMethodsTableUpdateCompanionBuilder,
      (PaymentMethod, $$PaymentMethodsTableReferences),
      PaymentMethod,
      PrefetchHooks Function({bool subscriptionsRefs})
    >;
typedef $$SubscriptionsTableCreateCompanionBuilder =
    SubscriptionsCompanion Function({
      Value<int> id,
      required String name,
      required SubscriptionStatus status,
      required CycleUnit cycleUnit,
      required int cycleCount,
      required Day nextDate,
      required int billingDay,
      Value<Day?> resumeDate,
      required bool autoRenew,
      Value<int?> price,
      required String currency,
      Value<double?> rate,
      Value<int?> categoryId,
      Value<int?> paymentMethodId,
      Value<String> notes,
    });
typedef $$SubscriptionsTableUpdateCompanionBuilder =
    SubscriptionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<SubscriptionStatus> status,
      Value<CycleUnit> cycleUnit,
      Value<int> cycleCount,
      Value<Day> nextDate,
      Value<int> billingDay,
      Value<Day?> resumeDate,
      Value<bool> autoRenew,
      Value<int?> price,
      Value<String> currency,
      Value<double?> rate,
      Value<int?> categoryId,
      Value<int?> paymentMethodId,
      Value<String> notes,
    });

final class $$SubscriptionsTableReferences
    extends BaseReferences<_$AppDatabase, $SubscriptionsTable, Subscription> {
  $$SubscriptionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('subscriptions__category_id__categories__id');

  $$CategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<int>('category_id');
    if ($_column == null) return null;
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

  static $PaymentMethodsTable _paymentMethodIdTable(_$AppDatabase db) => db
      .paymentMethods
      .createAlias('subscriptions__payment_method_id__payment_methods__id');

  $$PaymentMethodsTableProcessedTableManager? get paymentMethodId {
    final $_column = $_itemColumn<int>('payment_method_id');
    if ($_column == null) return null;
    final manager = $$PaymentMethodsTableTableManager(
      $_db,
      $_db.paymentMethods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentMethodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SubscriptionFlairsTable, List<SubscriptionFlair>>
  _subscriptionFlairsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.subscriptionFlairs,
        aliasName: 'subscriptions__id__subscription_flairs__subscription_id',
      );

  $$SubscriptionFlairsTableProcessedTableManager get subscriptionFlairsRefs {
    final manager = $$SubscriptionFlairsTableTableManager(
      $_db,
      $_db.subscriptionFlairs,
    ).filter((f) => f.subscriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _subscriptionFlairsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SubscriptionRemindersTable,
    List<SubscriptionReminder>
  >
  _subscriptionRemindersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.subscriptionReminders,
        aliasName: 'subscriptions__id__subscription_reminders__subscription_id',
      );

  $$SubscriptionRemindersTableProcessedTableManager
  get subscriptionRemindersRefs {
    final manager = $$SubscriptionRemindersTableTableManager(
      $_db,
      $_db.subscriptionReminders,
    ).filter((f) => f.subscriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _subscriptionRemindersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: 'subscriptions__id__payments__subscription_id',
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.subscriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PriceChangesTable, List<PriceChange>>
  _priceChangesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.priceChanges,
    aliasName: 'subscriptions__id__price_changes__subscription_id',
  );

  $$PriceChangesTableProcessedTableManager get priceChangesRefs {
    final manager = $$PriceChangesTableTableManager(
      $_db,
      $_db.priceChanges,
    ).filter((f) => f.subscriptionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_priceChangesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SubscriptionsTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<SubscriptionStatus, SubscriptionStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<CycleUnit, CycleUnit, String> get cycleUnit =>
      $composableBuilder(
        column: $table.cycleUnit,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Day, Day, String> get nextDate =>
      $composableBuilder(
        column: $table.nextDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get billingDay => $composableBuilder(
    column: $table.billingDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Day?, Day, String> get resumeDate =>
      $composableBuilder(
        column: $table.resumeDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get autoRenew => $composableBuilder(
    column: $table.autoRenew,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rate => $composableBuilder(
    column: $table.rate,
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

  $$PaymentMethodsTableFilterComposer get paymentMethodId {
    final $$PaymentMethodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentMethodId,
      referencedTable: $db.paymentMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentMethodsTableFilterComposer(
            $db: $db,
            $table: $db.paymentMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> subscriptionFlairsRefs(
    Expression<bool> Function($$SubscriptionFlairsTableFilterComposer f) f,
  ) {
    final $$SubscriptionFlairsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.subscriptionFlairs,
      getReferencedColumn: (t) => t.subscriptionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionFlairsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptionFlairs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> subscriptionRemindersRefs(
    Expression<bool> Function($$SubscriptionRemindersTableFilterComposer f) f,
  ) {
    final $$SubscriptionRemindersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.subscriptionReminders,
          getReferencedColumn: (t) => t.subscriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionRemindersTableFilterComposer(
                $db: $db,
                $table: $db.subscriptionReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.subscriptionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> priceChangesRefs(
    Expression<bool> Function($$PriceChangesTableFilterComposer f) f,
  ) {
    final $$PriceChangesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceChanges,
      getReferencedColumn: (t) => t.subscriptionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceChangesTableFilterComposer(
            $db: $db,
            $table: $db.priceChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SubscriptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableOrderingComposer({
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

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycleUnit => $composableBuilder(
    column: $table.cycleUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextDate => $composableBuilder(
    column: $table.nextDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get billingDay => $composableBuilder(
    column: $table.billingDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resumeDate => $composableBuilder(
    column: $table.resumeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoRenew => $composableBuilder(
    column: $table.autoRenew,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rate => $composableBuilder(
    column: $table.rate,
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

  $$PaymentMethodsTableOrderingComposer get paymentMethodId {
    final $$PaymentMethodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentMethodId,
      referencedTable: $db.paymentMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentMethodsTableOrderingComposer(
            $db: $db,
            $table: $db.paymentMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionsTable> {
  $$SubscriptionsTableAnnotationComposer({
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

  GeneratedColumnWithTypeConverter<SubscriptionStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CycleUnit, String> get cycleUnit =>
      $composableBuilder(column: $table.cycleUnit, builder: (column) => column);

  GeneratedColumn<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Day, String> get nextDate =>
      $composableBuilder(column: $table.nextDate, builder: (column) => column);

  GeneratedColumn<int> get billingDay => $composableBuilder(
    column: $table.billingDay,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Day?, String> get resumeDate =>
      $composableBuilder(
        column: $table.resumeDate,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get autoRenew =>
      $composableBuilder(column: $table.autoRenew, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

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

  $$PaymentMethodsTableAnnotationComposer get paymentMethodId {
    final $$PaymentMethodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentMethodId,
      referencedTable: $db.paymentMethods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentMethodsTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentMethods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> subscriptionFlairsRefs<T extends Object>(
    Expression<T> Function($$SubscriptionFlairsTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionFlairsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.subscriptionFlairs,
          getReferencedColumn: (t) => t.subscriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionFlairsTableAnnotationComposer(
                $db: $db,
                $table: $db.subscriptionFlairs,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> subscriptionRemindersRefs<T extends Object>(
    Expression<T> Function($$SubscriptionRemindersTableAnnotationComposer a) f,
  ) {
    final $$SubscriptionRemindersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.subscriptionReminders,
          getReferencedColumn: (t) => t.subscriptionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SubscriptionRemindersTableAnnotationComposer(
                $db: $db,
                $table: $db.subscriptionReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.subscriptionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> priceChangesRefs<T extends Object>(
    Expression<T> Function($$PriceChangesTableAnnotationComposer a) f,
  ) {
    final $$PriceChangesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.priceChanges,
      getReferencedColumn: (t) => t.subscriptionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PriceChangesTableAnnotationComposer(
            $db: $db,
            $table: $db.priceChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SubscriptionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionsTable,
          Subscription,
          $$SubscriptionsTableFilterComposer,
          $$SubscriptionsTableOrderingComposer,
          $$SubscriptionsTableAnnotationComposer,
          $$SubscriptionsTableCreateCompanionBuilder,
          $$SubscriptionsTableUpdateCompanionBuilder,
          (Subscription, $$SubscriptionsTableReferences),
          Subscription,
          PrefetchHooks Function({
            bool categoryId,
            bool paymentMethodId,
            bool subscriptionFlairsRefs,
            bool subscriptionRemindersRefs,
            bool paymentsRefs,
            bool priceChangesRefs,
          })
        > {
  $$SubscriptionsTableTableManager(_$AppDatabase db, $SubscriptionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<SubscriptionStatus> status = const Value.absent(),
                Value<CycleUnit> cycleUnit = const Value.absent(),
                Value<int> cycleCount = const Value.absent(),
                Value<Day> nextDate = const Value.absent(),
                Value<int> billingDay = const Value.absent(),
                Value<Day?> resumeDate = const Value.absent(),
                Value<bool> autoRenew = const Value.absent(),
                Value<int?> price = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<double?> rate = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<int?> paymentMethodId = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SubscriptionsCompanion(
                id: id,
                name: name,
                status: status,
                cycleUnit: cycleUnit,
                cycleCount: cycleCount,
                nextDate: nextDate,
                billingDay: billingDay,
                resumeDate: resumeDate,
                autoRenew: autoRenew,
                price: price,
                currency: currency,
                rate: rate,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required SubscriptionStatus status,
                required CycleUnit cycleUnit,
                required int cycleCount,
                required Day nextDate,
                required int billingDay,
                Value<Day?> resumeDate = const Value.absent(),
                required bool autoRenew,
                Value<int?> price = const Value.absent(),
                required String currency,
                Value<double?> rate = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<int?> paymentMethodId = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SubscriptionsCompanion.insert(
                id: id,
                name: name,
                status: status,
                cycleUnit: cycleUnit,
                cycleCount: cycleCount,
                nextDate: nextDate,
                billingDay: billingDay,
                resumeDate: resumeDate,
                autoRenew: autoRenew,
                price: price,
                currency: currency,
                rate: rate,
                categoryId: categoryId,
                paymentMethodId: paymentMethodId,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SubscriptionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                paymentMethodId = false,
                subscriptionFlairsRefs = false,
                subscriptionRemindersRefs = false,
                paymentsRefs = false,
                priceChangesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (subscriptionFlairsRefs) db.subscriptionFlairs,
                    if (subscriptionRemindersRefs) db.subscriptionReminders,
                    if (paymentsRefs) db.payments,
                    if (priceChangesRefs) db.priceChanges,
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
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable:
                                        $$SubscriptionsTableReferences
                                            ._categoryIdTable(db),
                                    referencedColumn:
                                        $$SubscriptionsTableReferences
                                            ._categoryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (paymentMethodId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.paymentMethodId,
                                    referencedTable:
                                        $$SubscriptionsTableReferences
                                            ._paymentMethodIdTable(db),
                                    referencedColumn:
                                        $$SubscriptionsTableReferences
                                            ._paymentMethodIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (subscriptionFlairsRefs)
                        await $_getPrefetchedData<
                          Subscription,
                          $SubscriptionsTable,
                          SubscriptionFlair
                        >(
                          currentTable: table,
                          referencedTable: $$SubscriptionsTableReferences
                              ._subscriptionFlairsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubscriptionsTableReferences(
                                db,
                                table,
                                p0,
                              ).subscriptionFlairsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subscriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (subscriptionRemindersRefs)
                        await $_getPrefetchedData<
                          Subscription,
                          $SubscriptionsTable,
                          SubscriptionReminder
                        >(
                          currentTable: table,
                          referencedTable: $$SubscriptionsTableReferences
                              ._subscriptionRemindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubscriptionsTableReferences(
                                db,
                                table,
                                p0,
                              ).subscriptionRemindersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subscriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedData<
                          Subscription,
                          $SubscriptionsTable,
                          Payment
                        >(
                          currentTable: table,
                          referencedTable: $$SubscriptionsTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubscriptionsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subscriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (priceChangesRefs)
                        await $_getPrefetchedData<
                          Subscription,
                          $SubscriptionsTable,
                          PriceChange
                        >(
                          currentTable: table,
                          referencedTable: $$SubscriptionsTableReferences
                              ._priceChangesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SubscriptionsTableReferences(
                                db,
                                table,
                                p0,
                              ).priceChangesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.subscriptionId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SubscriptionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionsTable,
      Subscription,
      $$SubscriptionsTableFilterComposer,
      $$SubscriptionsTableOrderingComposer,
      $$SubscriptionsTableAnnotationComposer,
      $$SubscriptionsTableCreateCompanionBuilder,
      $$SubscriptionsTableUpdateCompanionBuilder,
      (Subscription, $$SubscriptionsTableReferences),
      Subscription,
      PrefetchHooks Function({
        bool categoryId,
        bool paymentMethodId,
        bool subscriptionFlairsRefs,
        bool subscriptionRemindersRefs,
        bool paymentsRefs,
        bool priceChangesRefs,
      })
    >;
typedef $$SubscriptionFlairsTableCreateCompanionBuilder =
    SubscriptionFlairsCompanion Function({
      required int subscriptionId,
      required int flairId,
      Value<int> rowid,
    });
typedef $$SubscriptionFlairsTableUpdateCompanionBuilder =
    SubscriptionFlairsCompanion Function({
      Value<int> subscriptionId,
      Value<int> flairId,
      Value<int> rowid,
    });

final class $$SubscriptionFlairsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SubscriptionFlairsTable,
          SubscriptionFlair
        > {
  $$SubscriptionFlairsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SubscriptionsTable _subscriptionIdTable(_$AppDatabase db) => db
      .subscriptions
      .createAlias('subscription_flairs__subscription_id__subscriptions__id');

  $$SubscriptionsTableProcessedTableManager get subscriptionId {
    final $_column = $_itemColumn<int>('subscription_id')!;

    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subscriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FlairsTable _flairIdTable(_$AppDatabase db) =>
      db.flairs.createAlias('subscription_flairs__flair_id__flairs__id');

  $$FlairsTableProcessedTableManager get flairId {
    final $_column = $_itemColumn<int>('flair_id')!;

    final manager = $$FlairsTableTableManager(
      $_db,
      $_db.flairs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flairIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SubscriptionFlairsTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionFlairsTable> {
  $$SubscriptionFlairsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SubscriptionsTableFilterComposer get subscriptionId {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlairsTableFilterComposer get flairId {
    final $$FlairsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flairId,
      referencedTable: $db.flairs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlairsTableFilterComposer(
            $db: $db,
            $table: $db.flairs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionFlairsTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionFlairsTable> {
  $$SubscriptionFlairsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SubscriptionsTableOrderingComposer get subscriptionId {
    final $$SubscriptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableOrderingComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlairsTableOrderingComposer get flairId {
    final $$FlairsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flairId,
      referencedTable: $db.flairs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlairsTableOrderingComposer(
            $db: $db,
            $table: $db.flairs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionFlairsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionFlairsTable> {
  $$SubscriptionFlairsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SubscriptionsTableAnnotationComposer get subscriptionId {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlairsTableAnnotationComposer get flairId {
    final $$FlairsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flairId,
      referencedTable: $db.flairs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlairsTableAnnotationComposer(
            $db: $db,
            $table: $db.flairs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionFlairsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionFlairsTable,
          SubscriptionFlair,
          $$SubscriptionFlairsTableFilterComposer,
          $$SubscriptionFlairsTableOrderingComposer,
          $$SubscriptionFlairsTableAnnotationComposer,
          $$SubscriptionFlairsTableCreateCompanionBuilder,
          $$SubscriptionFlairsTableUpdateCompanionBuilder,
          (SubscriptionFlair, $$SubscriptionFlairsTableReferences),
          SubscriptionFlair,
          PrefetchHooks Function({bool subscriptionId, bool flairId})
        > {
  $$SubscriptionFlairsTableTableManager(
    _$AppDatabase db,
    $SubscriptionFlairsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionFlairsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubscriptionFlairsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubscriptionFlairsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> subscriptionId = const Value.absent(),
                Value<int> flairId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionFlairsCompanion(
                subscriptionId: subscriptionId,
                flairId: flairId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int subscriptionId,
                required int flairId,
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionFlairsCompanion.insert(
                subscriptionId: subscriptionId,
                flairId: flairId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SubscriptionFlairsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionId = false, flairId = false}) {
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
                    if (subscriptionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.subscriptionId,
                                referencedTable:
                                    $$SubscriptionFlairsTableReferences
                                        ._subscriptionIdTable(db),
                                referencedColumn:
                                    $$SubscriptionFlairsTableReferences
                                        ._subscriptionIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (flairId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.flairId,
                                referencedTable:
                                    $$SubscriptionFlairsTableReferences
                                        ._flairIdTable(db),
                                referencedColumn:
                                    $$SubscriptionFlairsTableReferences
                                        ._flairIdTable(db)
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

typedef $$SubscriptionFlairsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionFlairsTable,
      SubscriptionFlair,
      $$SubscriptionFlairsTableFilterComposer,
      $$SubscriptionFlairsTableOrderingComposer,
      $$SubscriptionFlairsTableAnnotationComposer,
      $$SubscriptionFlairsTableCreateCompanionBuilder,
      $$SubscriptionFlairsTableUpdateCompanionBuilder,
      (SubscriptionFlair, $$SubscriptionFlairsTableReferences),
      SubscriptionFlair,
      PrefetchHooks Function({bool subscriptionId, bool flairId})
    >;
typedef $$SubscriptionRemindersTableCreateCompanionBuilder =
    SubscriptionRemindersCompanion Function({
      required int subscriptionId,
      required int daysBefore,
      Value<int> rowid,
    });
typedef $$SubscriptionRemindersTableUpdateCompanionBuilder =
    SubscriptionRemindersCompanion Function({
      Value<int> subscriptionId,
      Value<int> daysBefore,
      Value<int> rowid,
    });

final class $$SubscriptionRemindersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SubscriptionRemindersTable,
          SubscriptionReminder
        > {
  $$SubscriptionRemindersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SubscriptionsTable _subscriptionIdTable(_$AppDatabase db) =>
      db.subscriptions.createAlias(
        'subscription_reminders__subscription_id__subscriptions__id',
      );

  $$SubscriptionsTableProcessedTableManager get subscriptionId {
    final $_column = $_itemColumn<int>('subscription_id')!;

    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subscriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SubscriptionRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $SubscriptionRemindersTable> {
  $$SubscriptionRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => ColumnFilters(column),
  );

  $$SubscriptionsTableFilterComposer get subscriptionId {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $SubscriptionRemindersTable> {
  $$SubscriptionRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  $$SubscriptionsTableOrderingComposer get subscriptionId {
    final $$SubscriptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableOrderingComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SubscriptionRemindersTable> {
  $$SubscriptionRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => column,
  );

  $$SubscriptionsTableAnnotationComposer get subscriptionId {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SubscriptionRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SubscriptionRemindersTable,
          SubscriptionReminder,
          $$SubscriptionRemindersTableFilterComposer,
          $$SubscriptionRemindersTableOrderingComposer,
          $$SubscriptionRemindersTableAnnotationComposer,
          $$SubscriptionRemindersTableCreateCompanionBuilder,
          $$SubscriptionRemindersTableUpdateCompanionBuilder,
          (SubscriptionReminder, $$SubscriptionRemindersTableReferences),
          SubscriptionReminder,
          PrefetchHooks Function({bool subscriptionId})
        > {
  $$SubscriptionRemindersTableTableManager(
    _$AppDatabase db,
    $SubscriptionRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubscriptionRemindersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SubscriptionRemindersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SubscriptionRemindersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> subscriptionId = const Value.absent(),
                Value<int> daysBefore = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionRemindersCompanion(
                subscriptionId: subscriptionId,
                daysBefore: daysBefore,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int subscriptionId,
                required int daysBefore,
                Value<int> rowid = const Value.absent(),
              }) => SubscriptionRemindersCompanion.insert(
                subscriptionId: subscriptionId,
                daysBefore: daysBefore,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SubscriptionRemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionId = false}) {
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
                    if (subscriptionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.subscriptionId,
                                referencedTable:
                                    $$SubscriptionRemindersTableReferences
                                        ._subscriptionIdTable(db),
                                referencedColumn:
                                    $$SubscriptionRemindersTableReferences
                                        ._subscriptionIdTable(db)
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

typedef $$SubscriptionRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SubscriptionRemindersTable,
      SubscriptionReminder,
      $$SubscriptionRemindersTableFilterComposer,
      $$SubscriptionRemindersTableOrderingComposer,
      $$SubscriptionRemindersTableAnnotationComposer,
      $$SubscriptionRemindersTableCreateCompanionBuilder,
      $$SubscriptionRemindersTableUpdateCompanionBuilder,
      (SubscriptionReminder, $$SubscriptionRemindersTableReferences),
      SubscriptionReminder,
      PrefetchHooks Function({bool subscriptionId})
    >;
typedef $$PaymentsTableCreateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      required int subscriptionId,
      required Day date,
      Value<int?> amount,
      required String currency,
      Value<double?> rate,
    });
typedef $$PaymentsTableUpdateCompanionBuilder =
    PaymentsCompanion Function({
      Value<int> id,
      Value<int> subscriptionId,
      Value<Day> date,
      Value<int?> amount,
      Value<String> currency,
      Value<double?> rate,
    });

final class $$PaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentsTable, Payment> {
  $$PaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SubscriptionsTable _subscriptionIdTable(_$AppDatabase db) => db
      .subscriptions
      .createAlias('payments__subscription_id__subscriptions__id');

  $$SubscriptionsTableProcessedTableManager get subscriptionId {
    final $_column = $_itemColumn<int>('subscription_id')!;

    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subscriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<Day, Day, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnFilters(column),
  );

  $$SubscriptionsTableFilterComposer get subscriptionId {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rate => $composableBuilder(
    column: $table.rate,
    builder: (column) => ColumnOrderings(column),
  );

  $$SubscriptionsTableOrderingComposer get subscriptionId {
    final $$SubscriptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableOrderingComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Day, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<double> get rate =>
      $composableBuilder(column: $table.rate, builder: (column) => column);

  $$SubscriptionsTableAnnotationComposer get subscriptionId {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, $$PaymentsTableReferences),
          Payment,
          PrefetchHooks Function({bool subscriptionId})
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> subscriptionId = const Value.absent(),
                Value<Day> date = const Value.absent(),
                Value<int?> amount = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<double?> rate = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                subscriptionId: subscriptionId,
                date: date,
                amount: amount,
                currency: currency,
                rate: rate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int subscriptionId,
                required Day date,
                Value<int?> amount = const Value.absent(),
                required String currency,
                Value<double?> rate = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                subscriptionId: subscriptionId,
                date: date,
                amount: amount,
                currency: currency,
                rate: rate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionId = false}) {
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
                    if (subscriptionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.subscriptionId,
                                referencedTable: $$PaymentsTableReferences
                                    ._subscriptionIdTable(db),
                                referencedColumn: $$PaymentsTableReferences
                                    ._subscriptionIdTable(db)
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

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, $$PaymentsTableReferences),
      Payment,
      PrefetchHooks Function({bool subscriptionId})
    >;
typedef $$PriceChangesTableCreateCompanionBuilder =
    PriceChangesCompanion Function({
      required int subscriptionId,
      required Day startDate,
      required int price,
      required String currency,
      Value<int> rowid,
    });
typedef $$PriceChangesTableUpdateCompanionBuilder =
    PriceChangesCompanion Function({
      Value<int> subscriptionId,
      Value<Day> startDate,
      Value<int> price,
      Value<String> currency,
      Value<int> rowid,
    });

final class $$PriceChangesTableReferences
    extends BaseReferences<_$AppDatabase, $PriceChangesTable, PriceChange> {
  $$PriceChangesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SubscriptionsTable _subscriptionIdTable(_$AppDatabase db) => db
      .subscriptions
      .createAlias('price_changes__subscription_id__subscriptions__id');

  $$SubscriptionsTableProcessedTableManager get subscriptionId {
    final $_column = $_itemColumn<int>('subscription_id')!;

    final manager = $$SubscriptionsTableTableManager(
      $_db,
      $_db.subscriptions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_subscriptionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PriceChangesTableFilterComposer
    extends Composer<_$AppDatabase, $PriceChangesTable> {
  $$PriceChangesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<Day, Day, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  $$SubscriptionsTableFilterComposer get subscriptionId {
    final $$SubscriptionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableFilterComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $PriceChangesTable> {
  $$PriceChangesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  $$SubscriptionsTableOrderingComposer get subscriptionId {
    final $$SubscriptionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableOrderingComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PriceChangesTable> {
  $$PriceChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<Day, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  $$SubscriptionsTableAnnotationComposer get subscriptionId {
    final $$SubscriptionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.subscriptionId,
      referencedTable: $db.subscriptions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SubscriptionsTableAnnotationComposer(
            $db: $db,
            $table: $db.subscriptions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PriceChangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PriceChangesTable,
          PriceChange,
          $$PriceChangesTableFilterComposer,
          $$PriceChangesTableOrderingComposer,
          $$PriceChangesTableAnnotationComposer,
          $$PriceChangesTableCreateCompanionBuilder,
          $$PriceChangesTableUpdateCompanionBuilder,
          (PriceChange, $$PriceChangesTableReferences),
          PriceChange,
          PrefetchHooks Function({bool subscriptionId})
        > {
  $$PriceChangesTableTableManager(_$AppDatabase db, $PriceChangesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PriceChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PriceChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PriceChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> subscriptionId = const Value.absent(),
                Value<Day> startDate = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PriceChangesCompanion(
                subscriptionId: subscriptionId,
                startDate: startDate,
                price: price,
                currency: currency,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int subscriptionId,
                required Day startDate,
                required int price,
                required String currency,
                Value<int> rowid = const Value.absent(),
              }) => PriceChangesCompanion.insert(
                subscriptionId: subscriptionId,
                startDate: startDate,
                price: price,
                currency: currency,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PriceChangesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({subscriptionId = false}) {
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
                    if (subscriptionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.subscriptionId,
                                referencedTable: $$PriceChangesTableReferences
                                    ._subscriptionIdTable(db),
                                referencedColumn: $$PriceChangesTableReferences
                                    ._subscriptionIdTable(db)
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

typedef $$PriceChangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PriceChangesTable,
      PriceChange,
      $$PriceChangesTableFilterComposer,
      $$PriceChangesTableOrderingComposer,
      $$PriceChangesTableAnnotationComposer,
      $$PriceChangesTableCreateCompanionBuilder,
      $$PriceChangesTableUpdateCompanionBuilder,
      (PriceChange, $$PriceChangesTableReferences),
      PriceChange,
      PrefetchHooks Function({bool subscriptionId})
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String> defaultCurrency,
      Value<String> theme,
      Value<int> reminderMinute,
      Value<bool> remindOnDay,
      Value<bool> remind3Days,
      Value<bool> remind7Days,
      Value<bool> remindTrialEnd,
      Value<DateTime?> lastBackupAt,
      Value<DayFormat> dateFormat,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String> defaultCurrency,
      Value<String> theme,
      Value<int> reminderMinute,
      Value<bool> remindOnDay,
      Value<bool> remind3Days,
      Value<bool> remind7Days,
      Value<bool> remindTrialEnd,
      Value<DateTime?> lastBackupAt,
      Value<DayFormat> dateFormat,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<String> get defaultCurrency => $composableBuilder(
    column: $table.defaultCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remind3Days => $composableBuilder(
    column: $table.remind3Days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remind7Days => $composableBuilder(
    column: $table.remind7Days,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get remindTrialEnd => $composableBuilder(
    column: $table.remindTrialEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DayFormat, DayFormat, String> get dateFormat =>
      $composableBuilder(
        column: $table.dateFormat,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<String> get defaultCurrency => $composableBuilder(
    column: $table.defaultCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remind3Days => $composableBuilder(
    column: $table.remind3Days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remind7Days => $composableBuilder(
    column: $table.remind7Days,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get remindTrialEnd => $composableBuilder(
    column: $table.remindTrialEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateFormat => $composableBuilder(
    column: $table.dateFormat,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get defaultCurrency => $composableBuilder(
    column: $table.defaultCurrency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindOnDay => $composableBuilder(
    column: $table.remindOnDay,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remind3Days => $composableBuilder(
    column: $table.remind3Days,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remind7Days => $composableBuilder(
    column: $table.remind7Days,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get remindTrialEnd => $composableBuilder(
    column: $table.remindTrialEnd,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DayFormat, String> get dateFormat =>
      $composableBuilder(
        column: $table.dateFormat,
        builder: (column) => column,
      );
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          AppSettings,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            AppSettings,
            BaseReferences<_$AppDatabase, $SettingsTable, AppSettings>,
          ),
          AppSettings,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> defaultCurrency = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> remindOnDay = const Value.absent(),
                Value<bool> remind3Days = const Value.absent(),
                Value<bool> remind7Days = const Value.absent(),
                Value<bool> remindTrialEnd = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DayFormat> dateFormat = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                defaultCurrency: defaultCurrency,
                theme: theme,
                reminderMinute: reminderMinute,
                remindOnDay: remindOnDay,
                remind3Days: remind3Days,
                remind7Days: remind7Days,
                remindTrialEnd: remindTrialEnd,
                lastBackupAt: lastBackupAt,
                dateFormat: dateFormat,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> defaultCurrency = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> remindOnDay = const Value.absent(),
                Value<bool> remind3Days = const Value.absent(),
                Value<bool> remind7Days = const Value.absent(),
                Value<bool> remindTrialEnd = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
                Value<DayFormat> dateFormat = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                defaultCurrency: defaultCurrency,
                theme: theme,
                reminderMinute: reminderMinute,
                remindOnDay: remindOnDay,
                remind3Days: remind3Days,
                remind7Days: remind7Days,
                remindTrialEnd: remindTrialEnd,
                lastBackupAt: lastBackupAt,
                dateFormat: dateFormat,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      AppSettings,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (AppSettings, BaseReferences<_$AppDatabase, $SettingsTable, AppSettings>),
      AppSettings,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$FlairsTableTableManager get flairs =>
      $$FlairsTableTableManager(_db, _db.flairs);
  $$PaymentMethodsTableTableManager get paymentMethods =>
      $$PaymentMethodsTableTableManager(_db, _db.paymentMethods);
  $$SubscriptionsTableTableManager get subscriptions =>
      $$SubscriptionsTableTableManager(_db, _db.subscriptions);
  $$SubscriptionFlairsTableTableManager get subscriptionFlairs =>
      $$SubscriptionFlairsTableTableManager(_db, _db.subscriptionFlairs);
  $$SubscriptionRemindersTableTableManager get subscriptionReminders =>
      $$SubscriptionRemindersTableTableManager(_db, _db.subscriptionReminders);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$PriceChangesTableTableManager get priceChanges =>
      $$PriceChangesTableTableManager(_db, _db.priceChanges);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
