/// Role of the sender of a chat message.
enum MessageRole { user, assistant }

/// Delivery status of a message, used to drive UI feedback
/// (e.g. showing an error icon or a retry option).
enum MessageStatus { sent, sending, error }

/// A single chat message shown in the conversation list.
class Message {
  final String id;
  final MessageRole role;
  final String text;
  final DateTime timestamp;
  final MessageStatus status;

  Message({
    required this.id,
    required this.role,
    required this.text,
    DateTime? timestamp,
    this.status = MessageStatus.sent,
  }) : timestamp = timestamp ?? DateTime.now();

  bool get isUser => role == MessageRole.user;

  Message copyWith({
    String? text,
    MessageStatus? status,
  }) {
    return Message(
      id: id,
      role: role,
      text: text ?? this.text,
      timestamp: timestamp,
      status: status ?? this.status,
    );
  }

  /// Converts this message into the `{role, content}` shape expected by
  /// OpenAI-compatible chat completion APIs.
  Map<String, String> toApiJson() {
    return {
      'role': role == MessageRole.user ? 'user' : 'assistant',
      'content': text,
    };
  }
}
