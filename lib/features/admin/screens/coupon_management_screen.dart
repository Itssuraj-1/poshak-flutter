import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/coupon_form_dialog.dart';
import '../widgets/status_chip.dart';

class CouponManagementScreen extends StatelessWidget {
  const CouponManagementScreen({super.key});

  Widget _row(BuildContext context, AdminStore store, AdminCoupon c) =>
      ListTile(
        title: Text(
          c.code,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${c.percentOff}% off\nValid until ${formatDate(c.expiresAt)}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            c.isExpired
                ? StatusChip(text: 'Expired', color: Colors.blueGrey.shade700)
                : StatusChip.active(c.isActive, inactive: 'Disabled'),
            RowMenu(
              actions: {
                'Edit': () => showCouponForm(context, c),
                c.isActive ? 'Disable' : 'Enable': () =>
                    store.updateCoupon(c.copyWith(isActive: !c.isActive)),
                'Delete': () async {
                  if (await confirmDelete(context, c.code)) {
                    store.deleteCoupon(c.id);
                  }
                },
              },
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Coupon Management',
    subtitle: 'Create and manage discount codes.',
    action: AdminButton(
      label: 'Add Coupon',
      onPressed: () => showCouponForm(context),
    ),
    builder: (store) => [
      AdminSection.list(
        empty: 'No coupons yet.',
        rows: [for (final c in store.coupons) _row(context, store, c)],
      ),
    ],
  );
}
