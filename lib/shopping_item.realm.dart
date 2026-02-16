// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ShoppingItem extends _ShoppingItem
    with RealmEntity, RealmObjectBase, RealmObject {
  ShoppingItem(
    String id,
    String name,
    bool isSelected,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'name', name);
    RealmObjectBase.set(this, 'isSelected', isSelected);
  }

  ShoppingItem._();

  @override
  String get id => RealmObjectBase.get<String>(this, 'id') as String;
  @override
  set id(String value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get name => RealmObjectBase.get<String>(this, 'name') as String;
  @override
  set name(String value) => RealmObjectBase.set(this, 'name', value);

  @override
  bool get isSelected => RealmObjectBase.get<bool>(this, 'isSelected') as bool;
  @override
  set isSelected(bool value) => RealmObjectBase.set(this, 'isSelected', value);

  @override
  Stream<RealmObjectChanges<ShoppingItem>> get changes =>
      RealmObjectBase.getChanges<ShoppingItem>(this);

  @override
  Stream<RealmObjectChanges<ShoppingItem>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ShoppingItem>(this, keyPaths);

  @override
  ShoppingItem freeze() => RealmObjectBase.freezeObject<ShoppingItem>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'name': name.toEJson(),
      'isSelected': isSelected.toEJson(),
    };
  }

  static EJsonValue _toEJson(ShoppingItem value) => value.toEJson();
  static ShoppingItem _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'name': EJsonValue name,
        'isSelected': EJsonValue isSelected,
      } =>
        ShoppingItem(
          fromEJson(id),
          fromEJson(name),
          fromEJson(isSelected),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ShoppingItem._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ShoppingItem, 'ShoppingItem', [
      SchemaProperty('id', RealmPropertyType.string, primaryKey: true),
      SchemaProperty('name', RealmPropertyType.string),
      SchemaProperty('isSelected', RealmPropertyType.bool),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
