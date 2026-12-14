import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/product_form_dialog.dart';
import '../widgets/status_chip.dart';

class ProductManagementScreen extends StatefulWidget {
  const ProductManagementScreen({super.key});

  @override
  State<ProductManagementScreen> createState() =>
      _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  String _query = '';

  Widget _row(AdminStore store, AdminProduct p) => ListTile(
    title: Text(p.name),
    subtitle: Text(
      '${p.sku} • ${store.categoryName(p.categoryId)}\n'
      '${formatNpr(p.price)} • ${p.stock} in stock',
    ),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusChip.active(p.isActive),
        RowMenu(
          actions: {
            'Edit': () => showProductForm(context, p),
            p.isActive ? 'Deactivate' : 'Activate': () =>
                store.updateProduct(p.copyWith(isActive: !p.isActive)),
            'Delete': () async {
              if (await confirmDelete(context, p.name)) {
                store.deleteProduct(p.id);
              }
            },
          },
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Product Management',
    subtitle: 'Add, edit and remove products.',
    action: AdminButton(
      label: 'Add Product',
      onPressed: () => showProductForm(context),
    ),
    builder: (store) => [
      AdminSearchField(
        hint: 'Search by name or SKU',
        onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
      ),
      AdminSection.list(
        empty: 'No products found.',
        rows: [
          for (final p in store.products)
            if (p.name.toLowerCase().contains(_query) ||
                p.sku.toLowerCase().contains(_query))
              _row(store, p),
        ],
      ),
    ],
  );
}
