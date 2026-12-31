import 'package:drift/drift.dart';

enum MemberStatus {
  memberStatusTypeInvited,
  memberStatusTypeJoined,
  memberStatusTypeLeft,
  memberStatusTypeKicked,
  memberStatusTypeBanned,
}

class RoomMember extends Table {
  TextColumn get roomId => text().customConstraint('REFERENCES room (id)')();
  TextColumn get userId => text().customConstraint('REFERENCES user (id)')();
  IntColumn get memberStatus => intEnum<MemberStatus>()();
  IntColumn get permission => integer()();
  DateTimeColumn get dateCreate => dateTime()();
  DateTimeColumn get dateUpdate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {roomId, userId};
}
