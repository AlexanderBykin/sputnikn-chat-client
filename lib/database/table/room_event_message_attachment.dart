import 'package:drift/drift.dart';

class RoomEventMessageAttachment extends Table {
  TextColumn get id => text()();
  TextColumn get roomEventMessageId => text().customConstraint('REFERENCES room_event_message (id)')();
  TextColumn get chatAttachmentId => text()();
  TextColumn get mimeType => text()();
  DateTimeColumn get dateCreate => dateTime()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {roomEventMessageId, chatAttachmentId},
  ];
}
