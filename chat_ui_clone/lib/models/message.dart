enum MessageStatus { sending, sent, delivered, read }

class Message {
  final String id;
  final String text;
  final DateTime timestamp;
  final bool isMe;
  final String senderName;
  final String? avatarUrl;
  final MessageStatus status;

  Message({
    required this.id,
    required this.text,
    required this.timestamp,
    required this.isMe,
    required this.senderName,
    this.avatarUrl,
    this.status = MessageStatus.sent,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      text: json['text'],
      timestamp: DateTime.parse(json['timestamp']),
      isMe: json['isMe'],
      senderName: json['senderName'],
      avatarUrl: json['avatarUrl'],
      status: MessageStatus.values.firstWhere(
        (e) => e.toString() == 'MessageStatus.${json['status']}',
        orElse: () => MessageStatus.sent,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'isMe': isMe,
      'senderName': senderName,
      'avatarUrl': avatarUrl,
      'status': status.toString().split('.').last,
    };
  }
}
