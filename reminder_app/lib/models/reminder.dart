class Reminder {
  final int id;
  final String title;
  final String body;
  final DateTime scheduledDate;

  Reminder({
    required this.id,
    required this.title,
    required this.body,
    required this.scheduledDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'scheduledDate': scheduledDate.toIso8601String(),
    };
  }

  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      scheduledDate: DateTime.parse(json['scheduledDate']),
    );
  }

  Reminder copyWith({
    int? id,
    String? title,
    String? body,
    DateTime? scheduledDate,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      scheduledDate: scheduledDate ?? this.scheduledDate,
    );
  }
}
