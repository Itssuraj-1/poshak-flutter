import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_form_dialog.dart';
import '../widgets/admin_widgets.dart';

class StockManagementScreen extends StatefulWidget {
  const StockManagementScreen({super.key});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  bool _lowOnly = false;

  void _editQuantity(AdminStore store, AdminProduct p) {
    showDialog<void>(
      context: context,
      builder: (_) {
        var stock = p.stock;
        return AdminFormDialog(
          title: p.name,
          fields: [
            TextFormField(
              initialValue: '${p.stock}',
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Quantity in stock'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: wholeNumber(min: 0),
              onSaved: (v) => stock = int.parse(v!),
            ),
          ],
          onSave: () => store.setStock(p.id, stock),
        );
      },
    );
  }

  Widget _row(AdminStore store, AdminProduct p) {
    final low = p.stock <= store.lowStockThreshold;
    return ListTile(
      title: Text(p.name),
      subtitle: Text(
        low ? '${p.sku} • Low stock' : p.sku,
        style: low ? TextStyle(color: Colors.red.shade800) : null,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Decrease ${p.name}',
            icon: const Icon(Icons.remove),
            onPressed: p.stock == 0
                ? null
                : () => store.setStock(p.id, p.stock - 1),
          ),
          Tooltip(
            message: 'Set quantity',
            child: TextButton(
              onPressed: () => _editQuantity(store, p),
              child: Text('${p.stock}'),
            ),
          ),
          IconButton(
            tooltip: 'Increase ${p.name}',
            icon: const Icon(Icons.add),
            onPressed: () => store.setStock(p.id, p.stock + 1),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Stock Management',
    subtitle: 'Tap a quantity to set it directly.',
    builder: (store) => [
      FilterBar(
        options: {
          false: 'All',
          true: 'Low stock (${store.lowStockProducts.length})',
        },
        selected: _lowOnly,
        onSelected: (v) => setState(() => _lowOnly = v),
      ),
      AdminSection.list(
        empty: _lowOnly ? 'All products are well stocked.' : 'No products yet.',
        rows: [
          for (final p in _lowOnly ? store.lowStockProducts : store.products)
            _row(store, p),
        ],
      ),
    ],
  );
}
