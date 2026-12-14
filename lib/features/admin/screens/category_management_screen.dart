import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/category_form_dialog.dart';

class CategoryManagementScreen extends StatelessWidget {
  const CategoryManagementScreen({super.key});

  Future<void> _delete(
    BuildContext context,
    AdminStore store,
    AdminCategory c,
    int productCount,
  ) async {
    if (productCount > 0) {
      showMessage(
        context,
        '${c.name} still has $productCount product(s). '
        'Move or delete them first.',
      );
      return;
    }
    if (await confirmDelete(context, c.name)) store.deleteCategory(c.id);
  }

  Widget _row(BuildContext context, AdminStore store, AdminCategory c) {
    final count = store.products.where((p) => p.categoryId == c.id).length;
    return ListTile(
      title: Text(c.name),
      subtitle: Text(
        [
          '$count product(s)',
          if (c.description.isNotEmpty) c.description,
        ].join(' • '),
      ),
      trailing: RowMenu(
        actions: {
          'Edit': () => showCategoryForm(context, c),
          'Delete': () => _delete(context, store, c, count),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Category Management',
    subtitle: 'Organise products into categories.',
    action: AdminButton(
      label: 'Add Category',
      onPressed: () => showCategoryForm(context),
    ),
    builder: (store) => [
      AdminSection.list(
        empty: 'No categories yet.',
        rows: [for (final c in store.categories) _row(context, store, c)],
      ),
    ],
  );
}
