import 'package:get/get.dart';
import '../model/notification_model.dart';

class NotificationController extends GetxController {
  /// Shortcut so any screen can reach the shared controller.
  static NotificationController get instance =>
      Get.put(NotificationController(), permanent: true);

  final filters = ['All', 'Orders', 'Payments', 'Offers'];
  final selectedFilter = 'All'.obs;

  final notifications = <NotificationModel>[
    NotificationModel(
      id: 1,
      type: NotificationType.order,
      title: 'Order Confirmed',
      message: 'Your order #POS-2026-001 has been placed successfully.',
      time: '2 min ago',
    ),
    NotificationModel(
      id: 2,
      type: NotificationType.payment,
      title: 'Payment Received',
      message: 'We received your payment of Rs. 4000 via eSewa.',
      time: '5 min ago',
    ),
    NotificationModel(
      id: 3,
      type: NotificationType.status,
      title: 'Order Shipped',
      message: 'Your order #POS-2026-001 has been shipped and is on the way.',
      time: '1 hour ago',
    ),
    NotificationModel(
      id: 4,
      type: NotificationType.promo,
      title: 'Festive Offer',
      message: 'Use code POSHAK10 to get 10% off on your next order.',
      time: 'Yesterday',
      isRead: true,
    ),
    NotificationModel(
      id: 5,
      type: NotificationType.status,
      title: 'Order Delivered',
      message: 'Your order #POS-2026-002 has been delivered. Enjoy!',
      time: '2 days ago',
      isRead: true,
    ),
    NotificationModel(
      id: 6,
      type: NotificationType.promo,
      title: 'New Arrivals',
      message: 'Fresh kurtas and dresses just landed. Check them out.',
      time: '3 days ago',
      isRead: true,
    ),
  ].obs;

  List<NotificationModel> get filtered {
    switch (selectedFilter.value) {
      case 'Orders':
        return notifications
            .where((n) =>
                n.type == NotificationType.order ||
                n.type == NotificationType.status)
            .toList();
      case 'Payments':
        return notifications
            .where((n) => n.type == NotificationType.payment)
            .toList();
      case 'Offers':
        return notifications
            .where((n) => n.type == NotificationType.promo)
            .toList();
      default:
        return notifications.toList();
    }
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  void setFilter(String filter) => selectedFilter.value = filter;

  /// Called by other screens when something happens (payment, order, etc.).
  void addNotification({
    required NotificationType type,
    required String title,
    required String message,
  }) {
    notifications.insert(
      0,
      NotificationModel(
        id: DateTime.now().millisecondsSinceEpoch,
        type: type,
        title: title,
        message: message,
        time: 'Just now',
      ),
    );
  }

  void markAsRead(NotificationModel item) {
    item.isRead = true;
    notifications.refresh();
  }

  void markAllAsRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifications.refresh();
  }
}