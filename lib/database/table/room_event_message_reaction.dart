import 'package:drift/drift.dart';

class RoomEventMessageReaction extends Table {
  TextColumn get id => text()();
  TextColumn get roomEventMessageId => text().customConstraint('REFERENCES room_event_message (id)')();
  TextColumn get userId => text().customConstraint('REFERENCES user (id)')();
  TextColumn get content => text()();
  DateTimeColumn get dateCreate => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {roomEventMessageId, userId},
  ];
}
