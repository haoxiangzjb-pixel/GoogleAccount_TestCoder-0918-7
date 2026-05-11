namespace java com.example.chat
namespace py chat

struct ChatMessage {
    1: string id,
    2: string sender,
    3: string content,
    4: i64 timestamp,
    5: optional string room_id,
    6: optional MessageType type,
}

enum MessageType {
    TEXT = 0,
    IMAGE = 1,
    VIDEO = 2,
    AUDIO = 3,
    SYSTEM = 4,
}

service ChatService {
    void sendMessage(1: ChatMessage message),
    list<ChatMessage> getMessages(1: string room_id, 2: i32 limit),
}
