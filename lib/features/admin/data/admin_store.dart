import 'package:flutter/foundation.dart';
import '../models/admin_models.dart';

/// Shared admin data. Mock for now; replace the lists with API calls later.
class AdminStore extends ChangeNotifier {
  /// Replaceable so each test can start from fresh data.
  static AdminStore instance = AdminStore();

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
    AdminOrder(id: 'ORD-25391', customerId: 'u1', customerName: 'Samrina Prajapati',
        items: const [
          AdminOrderItem(productId: 'p1', name: "Women's Summer Sleeveless Dress",
              categoryId: 'c1', unitPrice: 1500),
        ],
        status: OrderStatus.shipped,
        paymentMethod: PaymentMethod.esewa,
        paymentStatus: PaymentStatus.paid,
        date: DateTime(2026, 12, 12)),
    AdminOrder(id: 'ORD-25390', customerId: 'u2', customerName: 'Kripa Dongol',
        items: const [
          AdminOrderItem(productId: 'p2', name: 'Casual Shirt',
              categoryId: 'c2', unitPrice: 1200, quantity: 2),
          AdminOrderItem(productId: 'p1', name: "Women's Summer Sleeveless Dress",
              categoryId: 'c1', unitPrice: 1500),
        ],
        status: OrderStatus.pending,
        paymentMethod: PaymentMethod.cod,
        paymentStatus: PaymentStatus.pending,
        date: DateTime(2026, 12, 11)),
    AdminOrder(id: 'ORD-25388', customerId: 'u3', customerName: 'Sadhana Bika',
        items: const [
          AdminOrderItem(productId: 'p3', name: 'Wool Blend Coat',
              categoryId: 'c4', unitPrice: 3200),
          AdminOrderItem(productId: 'p4', name: 'Leather Handbag',
              categoryId: 'c5', unitPrice: 2500),
        ],
        status: OrderStatus.delivered,
        paymentMethod: PaymentMethod.khalti,
        paymentStatus: PaymentStatus.paid,
        date: DateTime(2026, 12, 8)),
    AdminOrder(id: 'ORD-25385', customerId: 'u2', customerName: 'Kripa Dongol',
        items: const [
          AdminOrderItem(productId: 'p4', name: 'Leather Handbag',
              categoryId: 'c5', unitPrice: 2500),
        ],
        status: OrderStatus.cancelled,
        paymentMethod: PaymentMethod.esewa,
        paymentStatus: PaymentStatus.refunded,
        date: DateTime(2026, 12, 5)),
  ];

  final List<AdminCoupon> coupons = [
    AdminCoupon(id: 'd1', code: 'POSHAK10', percentOff: 10,
        expiresAt: DateTime(2027, 12, 31)),
    AdminCoupon(id: 'd2', code: 'DASHAIN20', percentOff: 20,
        expiresAt: DateTime(2026, 10, 31)),
  ];

  // TODO: replace accounts and the code with real admin authentication on a
  // server. Anything in the app's code can be read by whoever has the app.
  static const registrationCode = 'POSHAK-ADMIN';

  final List<({AdminProfile profile, String password})> _accounts = [
    (
      profile: const AdminProfile(
          name: 'Poshak Admin', email: 'admin@poshak.com', phone: '9800000000'),
      password: 'admin123',
    ),
  ];

  /// Index in [_accounts] of the admin who is logged in.
  int _current = 0;

  AdminProfile get profile => _accounts[_current].profile;

  int lowStockThreshold = 10;

  // ---------- summaries ----------
  int get totalOrders => orders.length;
  int get totalCustomers => customers.length;
  Iterable<AdminOrder> get sales => orders.where((o) => o.isSale);
  int get totalRevenue => sales.fold(0, (sum, o) => sum + o.total);

  /// Cancelled orders that were never paid are not owed, so they are left out.
  int paymentTotal(PaymentStatus status) => orders
      .where((o) =>
          o.paymentStatus == status &&
          (status != PaymentStatus.pending ||
              o.status != OrderStatus.cancelled))
      .fold(0, (sum, o) => sum + o.total);

  /// Sales per category id, highest first. Excludes shipping.
  List<MapEntry<String, int>> get salesByCategory {
    final totals = <String, int>{};
    for (final i in sales.expand((o) => o.items)) {
      totals[i.categoryId] = (totals[i.categoryId] ?? 0) + i.total;
    }
    return totals.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  /// The five products with the most units sold.
  List<({String name, int units, int revenue})> get topProducts {
    final totals = <String, ({String name, int units, int revenue})>{};
    for (final i in sales.expand((o) => o.items)) {
      final t = totals[i.productId];
      totals[i.productId] = (
        name: i.name,
        units: (t?.units ?? 0) + i.quantity,
        revenue: (t?.revenue ?? 0) + i.total,
      );
    }
    final sorted = totals.values.toList()
      ..sort((a, b) => b.units.compareTo(a.units));
    return sorted.take(5).toList();
  }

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

  void advancePayment(String orderId) {
    final i = orders.indexWhere((o) => o.id == orderId);
    if (i < 0) return;
    final next = orders[i].nextPaymentStatus;
    if (next == null) return;
    orders[i] = orders[i].copyWith(paymentStatus: next);
    notifyListeners();
  }

  List<AdminOrder> ordersOf(String customerId) =>
      orders.where((o) => o.customerId == customerId).toList();

  void setCustomerActive(String customerId, bool active) {
    final i = customers.indexWhere((c) => c.id == customerId);
    if (i < 0) return;
    customers[i] = customers[i].copyWith(isActive: active);
    notifyListeners();
  }

  // ---------- coupons ----------
  void addCoupon(AdminCoupon c) {
    coupons.add(c);
    notifyListeners();
  }

  void updateCoupon(AdminCoupon c) {
    final i = coupons.indexWhere((x) => x.id == c.id);
    if (i < 0) return;
    coupons[i] = c;
    notifyListeners();
  }

  void deleteCoupon(String id) {
    coupons.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  // ---------- profile & settings ----------
  int _accountIndex(String email) => _accounts.indexWhere(
      (a) => a.profile.email.toLowerCase() == email.toLowerCase());

  /// Makes the matching admin the current one. Returns false if none matches.
  bool login(String email, String password) {
    final i = _accountIndex(email);
    if (i < 0 || _accounts[i].password != password) return false;
    _current = i;
    return true;
  }

  /// Returns an error message, or null once the account is created.
  String? register(AdminProfile profile, String password, String code) {
    if (code != registrationCode) return 'Invalid registration code';
    if (_accountIndex(profile.email) >= 0) return 'Email already registered';
    _accounts.add((profile: profile, password: password));
    return null;
  }

  /// Emails waiting for the registration code, oldest first.
  // shortcut: kept in memory, so only admins on this device see requests; move to the server with accounts.
  final List<String> codeRequests = [];

  void requestCode(String email) {
    final lower = email.toLowerCase();
    if (codeRequests.any((e) => e.toLowerCase() == lower)) return;
    codeRequests.add(email);
    notifyListeners();
  }

  void removeCodeRequest(String email) {
    codeRequests.remove(email);
    notifyListeners();
  }

  /// Returns false if another admin already uses the email.
  bool updateProfile(AdminProfile p) {
    final i = _accountIndex(p.email);
    if (i >= 0 && i != _current) return false;
    _accounts[_current] = (profile: p, password: _accounts[_current].password);
    notifyListeners();
    return true;
  }

  /// Returns false if [current] is wrong.
  bool changePassword(String current, String next) {
    if (current != _accounts[_current].password) return false;
    _accounts[_current] = (profile: profile, password: next);
    return true;
  }

  void setLowStockThreshold(int value) {
    lowStockThreshold = value;
    notifyListeners();
  }
}
