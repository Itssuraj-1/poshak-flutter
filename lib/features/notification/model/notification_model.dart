enum NotificationType { order, payment, status, promo }

class NotificationModel {
  final int id;
  final NotificationType type;
  final String title;
  final String message;
  final String time;
  bool isRead;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
  });
}