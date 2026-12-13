import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/admin/widgets/status_chip.dart';
import 'package:poshak_flutter/features/user/screens/login_screen.dart';
import 'package:poshak_flutter/main.dart';

void main() {
  testWidgets('admin logs in from the login screen and can navigate back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PoshakApp());
    expect(find.byType(LoginScreen), findsOneWidget);
    await tester.ensureVisible(find.text('Login as Admin'));
    await tester.tap(find.text('Login as Admin'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'admin@poshak.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'admin123');
    await tester.ensureVisible(find.text('Login'));
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Admin Dashboard'), findsOneWidget);
    expect(find.widgetWithText(StatusChip, 'Shipped'), findsOneWidget);
    expect(find.widgetWithText(StatusChip, '6 left'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stock'));
    await tester.pumpAndSettle();
    expect(find.textContaining('coming soon'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Admin Dashboard'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
