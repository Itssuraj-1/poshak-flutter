import 'package:flutter/foundation.dart';
import '../models/admin_models.dart';

/// Shared admin data. Mock for now; replace the lists with API calls later.
class AdminStore extends ChangeNotifier {
  AdminStore._();
  static final AdminStore instance = AdminStore._();

  static const int lowStockThreshold = 10;

  final List<AdminCategory> categories = [
    const AdminCategory(id: 'c1', name: "Women's Clothing"),
    const AdminCategory(id: 'c2', name: "Men's Clothing"),
    const AdminCategory(id: 'c3', name: 'Traditional Wear'),
    const AdminCategory(id: 'c4', name: 'Outerwear'),
    const AdminCategory(id: 'c5', name: 'Bags'),
  ];

  final List<AdminProduct> products = [
    const AdminProduct(id: 'p1', name: "Women's Summer Sleeveless Dress",
        sku: 'WSD-001', categoryId: 'c1', price: 1500, stock: 45),
    const AdminProduct(id: 'p2', name: 'Casual Shirt',
        sku: 'CS-002', categoryId: 'c2', price: 1200, stock: 60),
    const AdminProduct(id: 'p3', name: 'Wool Blend Coat',
        sku: 'WBC-004', categoryId: 'c4', price: 3200, stock: 15, isActive: false),
    const AdminProduct(id: 'p4', name: 'Leather Handbag',
        sku: 'LH-005', categoryId: 'c5', price: 2500, stock: 25),
    const AdminProduct(id: 'p5', name: 'Red Bridal Sari Set',
        sku: 'RBS-006', categoryId: 'c3', price: 8500, stock: 6),
  ];

  final List<AdminCustomer> customers = [
    AdminCustomer(id: 'u1', name: 'Samrina Prajapati',
        email: 'samrina@example.com', phone: '9801234567',
        joinedAt: DateTime(2026, 9, 2)),
    AdminCustomer(id: 'u2', name: 'Kripa Dongol',
        email: 'kripa@example.com', phone: '9812345678',
        joinedAt: DateTime(2026, 10, 14)),
    AdminCustomer(id: 'u3', name: 'Sadhana Bika',
        email: 'sadhana@example.com', phone: '9823456789',
        joinedAt: DateTime(2026, 11, 20)),
  ];

  final List<AdminOrder> orders = [
    AdminOrder(id: 'ORD-25391', customerName: 'Samrina Prajapati',
        itemCount: 1, total: 1600, status: OrderStatus.shipped,
        date: DateTime(2026, 12, 12)),
    AdminOrder(id: 'ORD-25390', customerName: 'Kripa Dongol',
        itemCount: 3, total: 4000, status: OrderStatus.pending,
        date: DateTime(2026, 12, 11)),
    AdminOrder(id: 'ORD-25388', customerName: 'Sadhana Bika',
        itemCount: 2, total: 5800, status: OrderStatus.delivered,
        date: DateTime(2026, 12, 8)),
    AdminOrder(id: 'ORD-25385', customerName: 'Kripa Dongol',
        itemCount: 1, total: 2600, status: OrderStatus.cancelled,
        date: DateTime(2026, 12, 5)),
  ];

  // ---------- summaries ----------
  int get totalOrders => orders.length;
  int get totalCustomers => customers.length;
  int get totalRevenue => orders
      .where((o) => o.status != OrderStatus.cancelled)
      .fold(0, (sum, o) => sum + o.total);

  List<AdminProduct> get lowStockProducts =>
      products.where((p) => p.stock <= lowStockThreshold).toList();

  List<AdminOrder> get recentOrders {
    final sorted = [...orders]..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(5).toList();
  }

  String categoryName(String id) => categories
      .firstWhere((c) => c.id == id,
          orElse: () => const AdminCategory(id: '', name: 'Uncategorized'))
      .name;

  String newId() => DateTime.now().microsecondsSinceEpoch.toString();

  // ---------- products ----------
  void addProduct(AdminProduct p) {
    products.add(p);
    notifyListeners();
  }

  void updateProduct(AdminProduct p) {
    final i = products.indexWhere((x) => x.id == p.id);
    if (i < 0) return;
    products[i] = p;
    notifyListeners();
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  void setStock(String productId, int stock) {
    final i = products.indexWhere((p) => p.id == productId);
    if (i < 0 || stock < 0) return;
    products[i] = products[i].copyWith(stock: stock);
    notifyListeners();
  }

  // ---------- categories ----------
  void addCategory(AdminCategory c) {
    categories.add(c);
    notifyListeners();
  }

  void updateCategory(AdminCategory c) {
    final i = categories.indexWhere((x) => x.id == c.id);
    if (i < 0) return;
    categories[i] = c;
    notifyListeners();
  }

  /// Returns false if products still use this category.
  bool deleteCategory(String id) {
    if (products.any((p) => p.categoryId == id)) return false;
    categories.removeWhere((c) => c.id == id);
    notifyListeners();
    return true;
  }

  // ---------- orders & customers ----------
  void setOrderStatus(String orderId, OrderStatus status) {
    final i = orders.indexWhere((o) => o.id == orderId);
    if (i < 0) return;
    orders[i] = orders[i].copyWith(status: status);
    notifyListeners();
  }

  void setCustomerActive(String customerId, bool active) {
    final i = customers.indexWhere((c) => c.id == customerId);
    if (i < 0) return;
    customers[i] = customers[i].copyWith(isActive: active);
    notifyListeners();
  }
}