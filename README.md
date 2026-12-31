# SputnikN chat client
SpitnikN sdk chat client written with Flutter

### Repositories overview
The chat ecosystem consists of several dependent repositories:<br>
- [Transport Contract code gen](https://github.com/AlexanderBykin/sputnikn-chat-contract) - Transport gRPC contract generator between Client and Server;<br>
- [Chat server](https://github.com/AlexanderBykin/sputnikn-chat-server-go) - High loaded and scalable chat server written with Golang;<br>
- [Client chat SDK](https://github.com/AlexanderBykin/sputnikn-chat-client) - SDK client chat library for embedding in third-party applications written in Flutter;<br>
- [Sample application](https://github.com/AlexanderBykin/sputnikn-chat-sample) - An example of a chat application using the SDK client library written with Flutter;<br>

### Code generation
To generate classes once run in console:<br>
`flutter pub run build_runner build --delete-conflicting-outputs`

### Threads and read markers
The local database mirrors the server schema: `room_event_message.parent_message_id` links a reply to its root message, and `room_read_marker` stores both room-level markers (`parentMessageId` is `null`) and thread markers. `room_member.lastReadMarker` was removed. The schema version is 2 and the migration copies old room-level markers into `room_read_marker`.

To send a thread reply, pass `parentMessageId` to `ChatClient.addRoomEventMessage`. To update a thread read marker, pass the root message id as `parentMessageId` to `ChatClient.setRoomReadMarker`; omitting it updates the main feed marker. `SyncRoomFilter.parentMessageId` selects messages of a specific thread.

`RoomDetail.readMarkers` contains the current user's room and thread markers. The SDK stores these markers locally when handling `ListRooms`, `CreateRoom`, `RoomStateChangedResponse` and streamed room-state events, and returns them from offline room details.
