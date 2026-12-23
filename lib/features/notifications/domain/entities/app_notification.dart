class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime sentAt;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.sentAt,
    this.isRead = false,
  });

  AppNotification copyWith({bool? isRead}) => AppNotification(
    id: id,
    title: title,
    body: body,
    sentAt: sentAt,
    isRead: isRead ?? this.isRead,
  );
}
