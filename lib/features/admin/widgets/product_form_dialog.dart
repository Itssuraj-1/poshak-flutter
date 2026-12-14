import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import 'admin_form_dialog.dart';
import 'admin_widgets.dart';

/// Adds a product, or edits [product] when given.
void showProductForm(BuildContext context, [AdminProduct? product]) {
  final store = AdminStore.instance;
  var name = '', sku = '', price = 0, stock = 0;
  var categoryId = product?.categoryId;

  showDialog<void>(
    context: context,
    builder: (_) => AdminFormDialog(
      title: product == null ? 'Add Product' : 'Edit Product',
      fields: [
        TextFormField(
          initialValue: product?.name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: requiredText,
          onSaved: (v) => name = v!.trim(),
        ),
        TextFormField(
          initialValue: product?.sku,
          decoration: const InputDecoration(labelText: 'SKU'),
          validator: (v) {
            final value = v!.trim().toLowerCase();
            final taken = store.products.any(
              (p) => p.id != product?.id && p.sku.toLowerCase() == value,
            );
            return requiredText(v) ?? (taken ? 'SKU already in use' : null);
          },
          onSaved: (v) => sku = v!.trim(),
        ),
        DropdownButtonFormField<String>(
          initialValue: categoryId,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Category'),
          items: [
            for (final c in store.categories)
              DropdownMenuItem(value: c.id, child: Text(c.name)),
          ],
          validator: requiredText,
          onChanged: (v) => categoryId = v,
        ),
        TextFormField(
          initialValue: product?.price.toString(),
          decoration: const InputDecoration(labelText: 'Price (NPR)'),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: wholeNumber(min: 1),
          onSaved: (v) => price = int.parse(v!),
        ),
        TextFormField(
          initialValue: product?.stock.toString(),
          decoration: const InputDecoration(labelText: 'Stock'),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: wholeNumber(min: 0),
          onSaved: (v) => stock = int.parse(v!),
        ),
      ],
      onSave: () {
        final saved = AdminProduct(
          id: product?.id ?? store.newId(),
          name: name,
          sku: sku,
          categoryId: categoryId!,
          price: price,
          stock: stock,
          isActive: product?.isActive ?? true,
        );
        product == null ? store.addProduct(saved) : store.updateProduct(saved);
      },
    ),
  );
}
