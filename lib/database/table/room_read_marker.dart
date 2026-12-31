import 'package:drift/drift.dart';

@TableIndex.sql(
  'CREATE UNIQUE INDEX IF NOT EXISTS ux_room_read_marker_room_level '
  'ON room_read_marker (room_id, user_id) WHERE parent_message_id IS NULL',
)
class RoomReadMarker extends Table {
  TextColumn get roomId => text().customConstraint('REFERENCES room (id)')();
  TextColumn get parentMessageId => text().nullable().customConstraint('REFERENCES room_event_message (id)')();
  TextColumn get userId => text().customConstraint('REFERENCES user (id)')();
  DateTimeColumn get lastReadMarker => dateTime()();
  DateTimeColumn get dateCreate => dateTime()();
  DateTimeColumn get dateUpdate => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {roomId, userId, parentMessageId},
  ];
}
