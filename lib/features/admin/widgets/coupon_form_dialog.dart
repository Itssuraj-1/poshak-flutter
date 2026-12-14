import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import 'admin_form_dialog.dart';
import 'admin_widgets.dart';

/// Adds a coupon, or edits [coupon] when given.
void showCouponForm(BuildContext context, [AdminCoupon? coupon]) {
  final store = AdminStore.instance;
  final today = DateTime.now();
  var code = '', percentOff = 0;
  var expiresAt = coupon?.expiresAt ?? today.add(const Duration(days: 30));

  showDialog<void>(
    context: context,
    builder: (_) => AdminFormDialog(
      title: coupon == null ? 'Add Coupon' : 'Edit Coupon',
      fields: [
        TextFormField(
          initialValue: coupon?.code,
          decoration: const InputDecoration(labelText: 'Code'),
          textCapitalization: TextCapitalization.characters,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
          ],
          validator: (v) {
            final value = v!.toUpperCase();
            final taken = store.coupons.any(
              (c) => c.id != coupon?.id && c.code == value,
            );
            return requiredText(v) ?? (taken ? 'Code already exists' : null);
          },
          onSaved: (v) => code = v!.toUpperCase(),
        ),
        TextFormField(
          initialValue: coupon?.percentOff.toString(),
          decoration: const InputDecoration(labelText: 'Percent off'),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: wholeNumber(min: 1, max: 100),
          onSaved: (v) => percentOff = int.parse(v!),
        ),
        StatefulBuilder(
          builder: (context, setState) => ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Valid until'),
            subtitle: Text(formatDate(expiresAt)),
            trailing: const Icon(Icons.calendar_today_outlined),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: today,
                lastDate: DateTime(today.year + 10),
                // The picker rejects an initial date before firstDate.
                initialDate: expiresAt.isBefore(today) ? today : expiresAt,
              );
              if (picked != null && context.mounted) {
                setState(() => expiresAt = picked);
              }
            },
          ),
        ),
      ],
      onSave: () {
        final saved = AdminCoupon(
          id: coupon?.id ?? store.newId(),
          code: code,
          percentOff: percentOff,
          expiresAt: expiresAt,
          isActive: coupon?.isActive ?? true,
        );
        coupon == null ? store.addCoupon(saved) : store.updateCoupon(saved);
      },
    ),
  );
}
