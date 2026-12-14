import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import 'admin_form_dialog.dart';
import 'admin_widgets.dart';

/// Adds a category, or edits [category] when given.
void showCategoryForm(BuildContext context, [AdminCategory? category]) {
  final store = AdminStore.instance;
  var name = '', description = '';

  showDialog<void>(
    context: context,
    builder: (_) => AdminFormDialog(
      title: category == null ? 'Add Category' : 'Edit Category',
      fields: [
        TextFormField(
          initialValue: category?.name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: (v) {
            final value = v!.trim().toLowerCase();
            final taken = store.categories.any(
              (c) => c.id != category?.id && c.name.toLowerCase() == value,
            );
            return requiredText(v) ??
                (taken ? 'Category already exists' : null);
          },
          onSaved: (v) => name = v!.trim(),
        ),
        TextFormField(
          initialValue: category?.description,
          decoration: const InputDecoration(
            labelText: 'Description (optional)',
          ),
          onSaved: (v) => description = v!.trim(),
        ),
      ],
      onSave: () {
        final saved = AdminCategory(
          id: category?.id ?? store.newId(),
          name: name,
          description: description,
        );
        category == null
            ? store.addCategory(saved)
            : store.updateCategory(saved);
      },
    ),
  );
}
