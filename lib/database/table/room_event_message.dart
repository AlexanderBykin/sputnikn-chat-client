import 'package:drift/drift.dart';

class RoomEventMessage extends Table {
  TextColumn get id => text()();
  TextColumn get roomId => text().customConstraint('REFERENCES room (id)')();
  TextColumn get userId => text().customConstraint('REFERENCES user (id)')();
  TextColumn get content => text()();
  IntColumn get version => integer()();
  DateTimeColumn get dateCreate => dateTime()();
  DateTimeColumn get dateEdit => dateTime()();
  TextColumn get parentMessageId => text().nullable().customConstraint('REFERENCES room_event_message (id)')();

  @override
  Set<Column> get primaryKey => {id};
}
