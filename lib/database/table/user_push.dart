import 'package:drift/drift.dart';

class UserPush extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text().customConstraint('REFERENCES user (id)')();
  TextColumn get deviceName => text()();
  TextColumn get token => text()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {userId, deviceName},
  ];
}
