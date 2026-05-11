namespace py chat
namespace java com.example.chat

enum MessageType {
  TEXT = 0,
  IMAGE = 1,
  VIDEO = 2,
  AUDIO = 3,
  SYSTEM = 4,
}

struct ChatMessage {
  1: required i64 id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string room_id,
  6: optional MessageType type,
}

service ChatService {
  void sendMessage(1: ChatMessage message),
  list<ChatMessage> getMessages(1: string room_id, 2: i32 limit),
}
