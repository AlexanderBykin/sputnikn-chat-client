import 'package:drift/drift.dart';
import 'package:sputnikn_chat_client/common/extensions/extensions.dart';
import 'package:sputnikn_chat_client/common/utils/src/member_status_util.dart';
import 'package:sputnikn_chat_client/database/table/tables.dart';
import 'package:sputnikn_chat_client/generated/contract.pb.dart';
import 'package:sputnikn_chat_client/sputnikn_chat_client.dart';

part 'chat_database.g.dart';

@DriftDatabase(
  tables: [
    Room,
    User,
    RoomEventMessage,
    RoomEventMessageAttachment,
    RoomEventMessageReaction,
    RoomEventSystem,
    RoomMember,
    RoomReadMarker,
    UserPush,
  ],
)
class ChatDatabase extends _$ChatDatabase {
  ChatDatabase(super.e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(roomEventMessage, roomEventMessage.parentMessageId);
        await m.createTable(roomReadMarker);
        await customStatement('''
              INSERT INTO room_read_marker (
                room_id, parent_message_id, user_id, last_read_marker, date_create
              )
              SELECT room_id, NULL, user_id, COALESCE(last_read_marker, date_create), date_create
              FROM room_member
            ''');
        await customStatement(
          'CREATE UNIQUE INDEX IF NOT EXISTS ux_room_read_marker_room_level '
          'ON room_read_marker (room_id, user_id) WHERE parent_message_id IS NULL',
        );
        await m.dropColumn(roomMember, 'last_read_marker');
      }
    },
  );

  Future<List<RoomData>> getUserRooms(
    String userId,
    Set<String> roomIds,
  ) async {
    final query =
        select(room).join([
          innerJoin(roomMember, roomMember.roomId.equalsExp(room.id)),
          innerJoin(user, roomMember.userId.equalsExp(user.id)),
        ])..where(
          user.id.equals(userId) & (roomIds.isNotEmpty ? room.id.isIn(roomIds) : const Variable(1).equals(1)),
        );
    return query.get().then((value) {
      return value.map((e) => e.readTable<Room, RoomData>(room)).toList();
    });
  }

  Future<List<UserData>> getUsersByRooms(Set<String> roomIds) {
    final query = select(user, distinct: true).join([
      innerJoin(roomMember, roomMember.userId.equalsExp(user.id)),
      innerJoin(room, roomMember.roomId.equalsExp(room.id)),
    ])..where(room.id.isIn(roomIds));
    return query.get().then((value) {
      return value.map((e) => e.readTable<User, UserData>(user)).toList();
    });
  }

  Future<List<RoomDetail>> getUserRoomsAsRoomDetail(
    String userId,
    Set<String> roomIds,
  ) async {
    final userRooms = await getUserRooms(userId, roomIds);
    final usersByRooms = await getUsersByRooms(userRooms.map((e) => e.id).toSet());
    final roomMembers = await getRoomMembersByRooms(userRooms.map((e) => e.id).toSet());
    final roomReadMarkers = await getRoomReadMarkersByRooms(
      userRooms.map((e) => e.id).toSet(),
    );

    return userRooms.map((room) {
      return RoomDetail(
        roomId: room.id,
        title: room.title,
        avatar: room.avatar,
        members: roomMembers
            .where(
              (roomMember) => usersByRooms.any((user) {
                return roomMember.roomId == room.id && roomMember.userId == user.id;
              }),
            )
            .map((roomMember) {
              final user = usersByRooms.firstWhere((user) => user.id == roomMember.userId);
              return RoomMemberDetail(
                userId: user.id,
                fullName: user.fullName,
                isOnline: false,
                memberStatus: MemberStatusUtil.toProto(roomMember.memberStatus),
                avatar: user.avatar,
              );
            })
            .toList(),
        readMarkers: roomReadMarkers
            .where((marker) => marker.roomId == room.id && marker.userId == userId)
            .map(
              (marker) => RoomReadMarkerDetail(
                userId: marker.userId,
                parentMessageId: marker.parentMessageId,
                lastReadMarker: marker.lastReadMarker.toTimestamp(),
              ),
            )
            .toList(),
        eventMessageUnreadCount: 0,
        eventSystemUnreadCount: 0,
      );
    }).toList();
  }

  Future<int> upsertUser(UserData data) {
    return into(user).insertOnConflictUpdate(data);
  }

  Future<void> upsertUsers(List<UserData> data) {
    return batch((batch) {
      return batch.insertAllOnConflictUpdate(user, data);
    });
  }

  Future<int> upsertRoom(RoomData data) {
    return into(room).insertOnConflictUpdate(data);
  }

  Future<void> upsertRooms(List<RoomData> data) {
    return batch((batch) {
      return batch.insertAllOnConflictUpdate(room, data);
    });
  }

  Future<int> deleteRoom(RoomData data) {
    return (delete(room)..where((t) => t.id.equals(data.id))).go();
  }

  Future<List<RoomMemberData>> getRoomMembersByRooms(Set<String> roomIds) {
    final query = select(roomMember).join([
      innerJoin(room, roomMember.roomId.equalsExp(room.id)),
    ])..where(room.id.isIn(roomIds));
    return query.get().then((value) {
      return value.map((e) => e.readTable<RoomMember, RoomMemberData>(roomMember)).toList();
    });
  }

  Future<List<RoomReadMarkerData>> getRoomReadMarkersByRooms(
    Set<String> roomIds, {
    bool onlyMain = false,
  }) {
    final query = select(roomReadMarker)..where((t) => t.roomId.isIn(roomIds));
    if (onlyMain) {
      query.where((t) => t.parentMessageId.isNull());
    }
    return query.get();
  }

  Future<int> upsertRoomReadMarker(RoomReadMarkerData data) {
    return into(roomReadMarker).insert(
      data,
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<void> upsertRoomReadMarkers(List<RoomReadMarkerData> data) {
    return batch((batch) {
      batch.insertAll(roomReadMarker, data, mode: InsertMode.insertOrReplace);
    });
  }

  Future<int> upsertRoomMember(RoomMemberData data) {
    return into(roomMember).insertOnConflictUpdate(data);
  }

  Future<void> upsertRoomMembers(List<RoomMemberData> data) {
    return batch((batch) {
      return batch.insertAllOnConflictUpdate(roomMember, data);
    });
  }

  Future<int> deleteRoomMember(RoomMemberData data) {
    return (delete(roomMember)..where((t) => t.roomId.equals(data.roomId) & t.userId.equals(data.userId))).go();
  }

  Future<int> upsertEventMessage(RoomEventMessageData data) {
    return into(roomEventMessage).insertOnConflictUpdate(data);
  }

  Future<void> upsertEventMessages(List<RoomEventMessageData> data) {
    return batch((batch) {
      return batch.insertAllOnConflictUpdate(roomEventMessage, data);
    });
  }

  Future<int> deleteEventMessage(RoomEventMessageData data) {
    return (delete(roomEventMessage)..where((t) => t.id.equals(data.id))).go();
  }

  Future<void> upsertEventSystems(List<RoomEventSystemData> data) {
    return batch((batch) {
      return batch.insertAllOnConflictUpdate(roomEventSystem, data);
    });
  }
}
