enum OrderStatus {
  pending('Pending'),
  packed('Packed'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const OrderStatus(this.label);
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

class AdminOrder {
  final String id;
  final String customerName;
  final int itemCount;
  final int total;
  final OrderStatus status;
  final DateTime date;

  const AdminOrder({
    required this.id,
    required this.customerName,
    required this.itemCount,
    required this.total,
    required this.status,
    required this.date,
  });

  AdminOrder copyWith({OrderStatus? status}) => AdminOrder(
        id: id,
        customerName: customerName,
        itemCount: itemCount,
        total: total,
        date: date,
        status: status ?? this.status,
      );
}

/// 245800 -> "NPR 245,800"
String formatNpr(int amount) {
  final digits = amount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  return 'NPR $digits';
}