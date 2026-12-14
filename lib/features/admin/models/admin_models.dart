enum OrderStatus {
  pending('Pending'),
  packed('Packed'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const OrderStatus(this.label);
  final String label;
}

enum PaymentMethod {
  esewa('eSewa'),
  khalti('Khalti'),
  fonepay('Fonepay'),
  cod('Cash on Delivery');

  const PaymentMethod(this.label);
  final String label;
}

enum PaymentStatus {
  pending('Pending'),
  paid('Paid'),
  refunded('Refunded');

  const PaymentStatus(this.label);
  final String label;
}

class AdminCategory {
  final String id;
  final String name;
  final String description;

  const AdminCategory({
    required this.id,
    required this.name,
    this.description = '',
  });
}

class AdminProduct {
  final String id;
  final String name;
  final String sku;
  final String categoryId;
  final int price;
  final int stock;
  final bool isActive;

  const AdminProduct({
    required this.id,
    required this.name,
    required this.sku,
    required this.categoryId,
    required this.price,
    required this.stock,
    this.isActive = true,
  });

  AdminProduct copyWith({
    String? name,
    String? sku,
    String? categoryId,
    int? price,
    int? stock,
    bool? isActive,
  }) =>
      AdminProduct(
        id: id,
        name: name ?? this.name,
        sku: sku ?? this.sku,
        categoryId: categoryId ?? this.categoryId,
        price: price ?? this.price,
        stock: stock ?? this.stock,
        isActive: isActive ?? this.isActive,
      );
}

class AdminCustomer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final bool isActive;
  final DateTime joinedAt;

  const AdminCustomer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.joinedAt,
    this.isActive = true,
  });

  AdminCustomer copyWith({bool? isActive}) => AdminCustomer(
        id: id,
        name: name,
        email: email,
        phone: phone,
        joinedAt: joinedAt,
        isActive: isActive ?? this.isActive,
      );
}

/// Name, price and category are copied at purchase time, so later product edits
/// or deletions don't rewrite past orders.
class AdminOrderItem {
  final String productId;
  final String name;
  final String categoryId;
  final int unitPrice;
  final int quantity;

  const AdminOrderItem({
    required this.productId,
    required this.name,
    required this.categoryId,
    required this.unitPrice,
    this.quantity = 1,
  });

  int get total => unitPrice * quantity;
}

class AdminOrder {
  final String id;
  final String customerId;
  final String customerName;
  final List<AdminOrderItem> items;
  final int shippingFee;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final PaymentStatus paymentStatus;
  final DateTime date;

  const AdminOrder({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.items,
    required this.status,
    required this.paymentMethod,
    required this.date,
    this.paymentStatus = PaymentStatus.pending,
    this.shippingFee = 100,
  });

  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);
  int get subtotal => items.fold(0, (sum, i) => sum + i.total);
  int get total => subtotal + shippingFee;

  /// Whether the order counts towards revenue and sales reports.
  bool get isSale =>
      status != OrderStatus.cancelled &&
      paymentStatus != PaymentStatus.refunded;

  /// The only payment change allowed from here, or null if there is none.
  PaymentStatus? get nextPaymentStatus => switch (paymentStatus) {
    PaymentStatus.pending =>
      status == OrderStatus.cancelled ? null : PaymentStatus.paid,
    PaymentStatus.paid => PaymentStatus.refunded,
    PaymentStatus.refunded => null,
  };

  AdminOrder copyWith({OrderStatus? status, PaymentStatus? paymentStatus}) =>
      AdminOrder(
        id: id,
        customerId: customerId,
        customerName: customerName,
        items: items,
        shippingFee: shippingFee,
        paymentMethod: paymentMethod,
        date: date,
        status: status ?? this.status,
        paymentStatus: paymentStatus ?? this.paymentStatus,
      );
}

class AdminCoupon {
  final String id;
  final String code;
  final int percentOff;
  final DateTime expiresAt;
  final bool isActive;

  const AdminCoupon({
    required this.id,
    required this.code,
    required this.percentOff,
    required this.expiresAt,
    this.isActive = true,
  });

  /// A coupon stays valid through the whole of its expiry day.
  bool get isExpired => !DateTime.now().isBefore(
    DateTime(expiresAt.year, expiresAt.month, expiresAt.day + 1),
  );

  AdminCoupon copyWith({bool? isActive}) => AdminCoupon(
    id: id,
    code: code,
    percentOff: percentOff,
    expiresAt: expiresAt,
    isActive: isActive ?? this.isActive,
  );
}

class AdminProfile {
  final String name;
  final String email;
  final String phone;

  const AdminProfile({
    required this.name,
    required this.email,
    required this.phone,
  });
}

/// 2026-12-05
String formatDate(DateTime date) => date.toIso8601String().substring(0, 10);

/// 245800 -> "NPR 245,800"
String formatNpr(int amount) {
  final digits = amount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  return 'NPR $digits';
}
