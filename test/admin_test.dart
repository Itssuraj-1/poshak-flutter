import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/admin/data/admin_store.dart';
import 'package:poshak_flutter/features/admin/models/admin_models.dart';
import 'package:poshak_flutter/features/admin/screens/admin_login_screen.dart';
import 'package:poshak_flutter/features/admin/screens/admin_shell.dart';
import 'package:poshak_flutter/features/admin/widgets/stat_card.dart';
import 'package:poshak_flutter/features/admin/widgets/status_chip.dart';

void main() {
  // The default test font is far wider than the real one and overflows rows.
  setUpAll(() async {
    final font = File(
      '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf',
    ).readAsBytesSync();
    await (FontLoader(
      'Roboto',
    )..addFont(Future.value(ByteData.sublistView(font)))).load();
  });

  late AdminStore store;
  setUp(() => store = AdminStore.instance = AdminStore());

  Future<void> open(WidgetTester tester, String page) async {
    // Small phone, where rows are most likely to overflow.
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AdminShell()));
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, page).last);
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> menu(WidgetTester tester, String row, String action) async {
    await tap(
      tester,
      find.descendant(
        of: find.widgetWithText(ListTile, row),
        matching: find.byTooltip('Actions'),
      ),
    );
    await tap(tester, find.text(action));
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  group('store', () {
    test('cancelled and refunded orders do not count as sales', () {
      expect(store.totalRevenue, 1600 + 4000 + 5800);
      store.advancePayment('ORD-25388'); // paid -> refunded
      expect(store.totalRevenue, 1600 + 4000);
      store.setOrderStatus('ORD-25390', OrderStatus.cancelled);
      expect(store.totalRevenue, 1600);
      expect(store.paymentTotal(PaymentStatus.pending), 0);
      expect(store.topProducts.single.units, 1);
    });

    test('sales are grouped by category and product, highest first', () {
      expect(store.salesByCategory.map((e) => (e.key, e.value)), [
        ('c4', 3200),
        ('c1', 3000),
        ('c5', 2500),
        ('c2', 2400),
      ]);
      expect(store.topProducts.take(2).map((p) => p.units), everyElement(2));
    });

    test('payment only moves pending -> paid -> refunded', () {
      AdminOrder order() => store.orders.firstWhere((o) => o.id == 'ORD-25390');
      store.advancePayment('ORD-25390');
      expect(order().paymentStatus, PaymentStatus.paid);
      store.advancePayment('ORD-25390');
      expect(order().paymentStatus, PaymentStatus.refunded);
      store.advancePayment('ORD-25390');
      expect(order().paymentStatus, PaymentStatus.refunded);
    });

    test('a cancelled unpaid order cannot be marked paid', () {
      store.setOrderStatus('ORD-25390', OrderStatus.cancelled);
      store.advancePayment('ORD-25390');
      final order = store.orders.firstWhere((o) => o.id == 'ORD-25390');
      expect(order.paymentStatus, PaymentStatus.pending);
    });

    test('admins keep separate accounts and unique emails', () {
      const sita = AdminProfile(name: 'Sita', email: 's@p.com', phone: '98');
      const code = AdminStore.registrationCode;
      expect(store.register(sita, 'secret1', 'guess'), isNotNull);
      expect(store.login('s@p.com', 'secret1'), isFalse);
      expect(store.register(sita, 'secret1', code), isNull);
      expect(store.register(sita, 'other12', code), isNotNull);

      expect(store.login('S@P.com', 'secret1'), isTrue);
      expect(store.profile.name, 'Sita');
      expect(
        store.updateProfile(
          const AdminProfile(
            name: 'Sita',
            email: 'Admin@poshak.com',
            phone: '98',
          ),
        ),
        isFalse,
      );
      expect(store.changePassword('secret1', 'secret2'), isTrue);
      expect(store.login('admin@poshak.com', 'admin123'), isTrue);
      expect(store.profile.name, 'Poshak Admin');
    });

    test('one code request is kept per email', () {
      store.requestCode('new@p.com');
      store.requestCode('NEW@p.com');
      expect(store.codeRequests, ['new@p.com']);
      store.removeCodeRequest('new@p.com');
      expect(store.codeRequests, isEmpty);
    });

    test('a coupon is valid through its expiry day', () {
      AdminCoupon expiring(DateTime d) =>
          AdminCoupon(id: 'x', code: 'X', percentOff: 5, expiresAt: d);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      expect(expiring(today).isExpired, isFalse);
      expect(
        expiring(DateTime(now.year, now.month, now.day - 1)).isExpired,
        isTrue,
      );
    });
  });

  testWidgets('a new admin registers with the code and logs in', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AdminLoginScreen()));
    await tap(tester, find.text('Register as Admin'));

    await tester.enterText(field('Full name'), 'Sita Rai');
    await tester.enterText(field('Email'), 'sita@poshak.com');
    await tester.enterText(field('Phone'), '9811111111');
    await tester.enterText(field('Password'), 'secret99');
    await tester.enterText(field('Confirm password'), 'secret98');
    await tester.enterText(field('Registration code'), 'guess');
    await tap(tester, find.text('Create Account'));
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(field('Confirm password'), 'secret99');
    await tap(tester, find.text('Create Account'));
    expect(find.text('Invalid registration code'), findsOneWidget);

    await tester.enterText(
      field('Registration code'),
      AdminStore.registrationCode,
    );
    await tap(tester, find.text('Create Account'));
    expect(find.text('Account created. Please log in.'), findsOneWidget);

    // The email is filled in already.
    await tester.enterText(field('Password'), 'secret99');
    await tap(tester, find.text('Login'));
    expect(find.byType(AdminShell), findsOneWidget);
    expect(store.profile.name, 'Sita Rai');
  });

  testWidgets('a code request reaches the admin settings list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AdminLoginScreen()));
    await tap(tester, find.text('Register as Admin'));
    await tap(tester, find.text('Request code'));
    await tester.enterText(field('Your email'), 'gita@poshak.com');
    await tap(tester, find.text('Send Request'));
    expect(find.textContaining('Request sent'), findsOneWidget);
    expect(store.codeRequests, ['gita@poshak.com']);

    await tester.pumpWidget(const SizedBox()); // drop the old route stack
    await open(tester, 'Settings');
    expect(find.text('gita@poshak.com'), findsOneWidget);
    expect(find.text('Email code'), findsOneWidget);
  });

  testWidgets('products: validates, adds, searches, edits and deletes', (
    tester,
  ) async {
    await open(tester, 'Products');
    await tap(tester, find.text('Add Product'));
    await tester.enterText(field('Name'), 'Dhaka Topi');
    await tester.enterText(field('SKU'), 'cs-002');
    await tester.enterText(field('Price (NPR)'), '500');
    await tester.enterText(field('Stock'), '12');
    await tap(tester, find.text('Save'));
    expect(find.text('SKU already in use'), findsOneWidget);
    expect(find.text('Required'), findsOneWidget); // category

    await tester.enterText(field('SKU'), 'DT-007');
    await tap(tester, find.byType(DropdownButtonFormField<String>));
    await tester.tap(find.text('Traditional Wear').last);
    await tester.pumpAndSettle();
    await tap(tester, find.text('Save'));
    expect(store.products.last.name, 'Dhaka Topi');
    expect(store.products.last.categoryId, 'c3');

    await tester.enterText(find.byType(TextField), 'dt-007');
    await tester.pumpAndSettle();
    expect(find.text('Casual Shirt'), findsNothing);

    await menu(tester, 'Dhaka Topi', 'Edit');
    await tester.enterText(field('Price (NPR)'), '650');
    await tap(tester, find.text('Save'));
    expect(store.products.last.price, 650);
    expect(store.products.last.categoryId, 'c3');

    await menu(tester, 'Dhaka Topi', 'Deactivate');
    expect(store.products.last.isActive, isFalse);

    await menu(tester, 'Dhaka Topi', 'Delete');
    await tap(tester, find.text('Delete'));
    expect(store.products.any((p) => p.name == 'Dhaka Topi'), isFalse);
  });

  testWidgets('categories: adds, deletes, and keeps ones in use', (
    tester,
  ) async {
    await open(tester, 'Categories');
    await tap(tester, find.text('Add Category'));
    await tester.enterText(field('Name'), 'Shoes');
    await tap(tester, find.text('Save'));
    expect(store.categories.last.name, 'Shoes');

    await menu(tester, 'Shoes', 'Delete');
    await tap(tester, find.text('Delete'));
    expect(store.categories.any((c) => c.name == 'Shoes'), isFalse);

    await menu(tester, 'Bags', 'Delete');
    expect(find.textContaining('still has 1 product(s)'), findsOneWidget);
    expect(store.categories.any((c) => c.name == 'Bags'), isTrue);
  });

  testWidgets('stock: steps, sets and filters quantities', (tester) async {
    await open(tester, 'Stock');
    await tap(tester, find.byTooltip('Increase Casual Shirt'));
    expect(store.products[1].stock, 61);

    await tap(tester, find.text('61'));
    await tester.enterText(field('Quantity in stock'), '3');
    await tap(tester, find.text('Save'));
    expect(store.products[1].stock, 3);

    await tap(tester, find.text('Low stock (2)'));
    expect(find.text('Casual Shirt'), findsOneWidget);
    expect(find.text('Leather Handbag'), findsNothing);
  });

  testWidgets('orders: filters, opens details and changes status', (
    tester,
  ) async {
    await open(tester, 'Orders');
    await tap(tester, find.widgetWithText(ChoiceChip, 'Pending'));
    expect(find.text('ORD-25391'), findsNothing);

    await tap(tester, find.text('ORD-25390'));
    expect(find.text('Order Details'), findsOneWidget);
    expect(find.text('2 × NPR 1,200'), findsOneWidget);
    expect(find.text('NPR 4,000'), findsOneWidget);

    await tap(tester, find.byType(DropdownButton<OrderStatus>));
    await tester.tap(find.text('Packed').last);
    await tester.pumpAndSettle();
    expect(store.orders[1].status, OrderStatus.packed);
  });

  testWidgets('customers: searches, blocks and shows orders', (tester) async {
    await open(tester, 'Customers');
    await tester.enterText(find.byType(TextField), 'kripa');
    await tester.pumpAndSettle();
    expect(find.text('Sadhana Bika'), findsNothing);

    await menu(tester, 'Kripa Dongol', 'Block');
    expect(find.widgetWithText(StatusChip, 'Blocked'), findsOneWidget);

    await menu(tester, 'Kripa Dongol', 'View orders');
    expect(find.text('ORD-25390'), findsOneWidget);
    expect(find.text('ORD-25385'), findsOneWidget);
    expect(find.text('ORD-25391'), findsNothing);
  });

  testWidgets('payments: marks a pending order as paid', (tester) async {
    await open(tester, 'Payments');
    await tap(tester, find.widgetWithText(ChoiceChip, 'Pending'));
    await tap(tester, find.text('Mark as paid'));
    await tap(tester, find.text('Confirm'));
    expect(store.paymentTotal(PaymentStatus.pending), 0);
    expect(find.text('No payments found.'), findsOneWidget);
  });

  testWidgets('coupons: validates, adds, edits an expired one and disables', (
    tester,
  ) async {
    await open(tester, 'Coupons');
    expect(find.widgetWithText(StatusChip, 'Expired'), findsOneWidget);

    await tap(tester, find.text('Add Coupon'));
    await tester.enterText(field('Code'), 'poshak10');
    await tester.enterText(field('Percent off'), '101');
    await tap(tester, find.text('Save'));
    expect(find.text('Code already exists'), findsOneWidget);
    expect(find.text('Must be at most 100'), findsOneWidget);

    await tester.enterText(field('Code'), 'tihar15');
    await tester.enterText(field('Percent off'), '15');
    await tap(tester, find.text('Save'));
    expect(store.coupons.last.code, 'TIHAR15');

    await menu(tester, 'DASHAIN20', 'Edit');
    await tap(tester, find.text('Valid until'));
    await tap(tester, find.text('OK'));
    await tap(tester, find.text('Save'));
    expect(store.coupons[1].isExpired, isFalse);

    await menu(tester, 'TIHAR15', 'Disable');
    expect(store.coupons.last.isActive, isFalse);
  });

  for (final (page, labels) in [
    (
      'Dashboard',
      ['Total Orders', 'Total Revenue', 'Total Customers', 'Low Stock Items'],
    ),
    ('Payments', ['Collected', 'Awaiting payment', 'Total refunded']),
    ('Reports', ['Revenue', 'Sales', 'Average order value']),
  ]) {
    testWidgets('$page stats are two per row on a phone', (tester) async {
      await open(tester, page);
      final at = [
        for (final label in labels)
          tester.getTopLeft(find.widgetWithText(StatCard, label)),
      ];
      expect(at[0].dy, at[1].dy);
      expect(at[2].dx, at[0].dx);
      expect(at[2].dy, greaterThan(at[0].dy));
      if (at.length > 3) expect(at[3].dy, at[2].dy);
    });
  }

  testWidgets('short pages start at the top on desktop', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: AdminShell()));
    await tap(tester, find.text('Coupons'));
    expect(tester.getTopLeft(find.text('Coupon Management')).dy, 24);
  });

  testWidgets('reports: shows sales figures', (tester) async {
    await open(tester, 'Reports');
    expect(find.text('NPR 11,400'), findsOneWidget);
    expect(find.text('NPR 3,800'), findsOneWidget); // average of 3 sales
    expect(find.text('Outerwear'), findsOneWidget);
    expect(find.text('29% of sales'), findsOneWidget);
  });

  testWidgets('settings: saves profile, password and stock limit', (
    tester,
  ) async {
    await open(tester, 'Settings');
    await tester.enterText(field('Email'), 'owner@poshak.com');
    await tap(tester, find.text('Save Profile'));
    expect(store.profile.email, 'owner@poshak.com');

    await tester.enterText(field('Current password'), 'wrong-one');
    await tester.enterText(field('New password'), 'secret99');
    await tester.enterText(field('Confirm new password'), 'secret98');
    await tap(tester, find.text('Change Password'));
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(field('Confirm new password'), 'secret99');
    await tap(tester, find.text('Change Password'));
    expect(find.text('Current password is incorrect'), findsOneWidget);

    await tester.enterText(field('Current password'), 'admin123');
    await tap(tester, find.text('Change Password'));
    expect(store.login('owner@poshak.com', 'secret99'), isTrue);
    expect(store.login('admin@poshak.com', 'admin123'), isFalse);

    await tester.enterText(field('Low stock limit'), '30');
    await tap(tester, find.text('Save Limit'));
    expect(store.lowStockProducts, hasLength(3));
  });
}
