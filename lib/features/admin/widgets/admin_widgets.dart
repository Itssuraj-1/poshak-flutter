import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../theme/admin_colors.dart';

/// Standard admin page: title, optional action button, and content that
/// rebuilds whenever the store changes.
class AdminPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? action;
  final List<Widget> Function(AdminStore store) builder;

  const AdminPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.builder,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AdminColors.text,
              ),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.black54)),
            if (action != null) ...[const SizedBox(height: 16), action!],
            const SizedBox(height: 24),
            ...builder(store),
          ],
        ),
      ),
    );
  }
}

class AdminSection extends StatelessWidget {
  final String? title;
  final Widget child;
  const AdminSection({super.key, this.title, required this.child});

  /// A list of rows, or the [empty] text when there are none.
  AdminSection.list({
    super.key,
    this.title,
    required List<Widget> rows,
    required String empty,
  }) : child = rows.isEmpty
           ? Padding(padding: const EdgeInsets.all(16), child: Text(empty))
           : Column(children: rows);

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    // Material, not Container: ListTile paints its ink on it.
    child: Material(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AdminColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                title!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          child,
        ],
      ),
    ),
  );
}

class AdminButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const AdminButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) => FilledButton(
    style: FilledButton.styleFrom(backgroundColor: AdminColors.brown),
    onPressed: onPressed,
    child: Text(label),
  );
}

class AdminSearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  const AdminSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextField(
      decoration: InputDecoration(
        labelText: hint,
        prefixIcon: const Icon(Icons.search),
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
      ),
      onChanged: onChanged,
    ),
  );
}

class FilterBar<T> extends StatelessWidget {
  final Map<T, String> options;
  final T selected;
  final ValueChanged<T> onSelected;
  const FilterBar({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final MapEntry(:key, :value) in options.entries)
          ChoiceChip(
            label: Text(value),
            selected: key == selected,
            onSelected: (_) => onSelected(key),
          ),
      ],
    ),
  );
}

/// Three-dot menu at the end of a row.
class RowMenu extends StatelessWidget {
  final Map<String, VoidCallback> actions;
  const RowMenu({super.key, required this.actions});

  @override
  Widget build(BuildContext context) => PopupMenuButton<VoidCallback>(
    tooltip: 'Actions',
    onSelected: (action) => action(),
    itemBuilder: (_) => [
      for (final MapEntry(:key, :value) in actions.entries)
        PopupMenuItem(value: value, child: Text(key)),
    ],
  );
}

Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red.shade800),
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

Future<bool> confirmDelete(BuildContext context, String name) => confirm(
  context,
  title: 'Delete $name?',
  message: 'This cannot be undone.',
  action: 'Delete',
);

void showMessage(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

// ---------- form validators ----------
String? requiredText(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

String? Function(String?) wholeNumber({required int min, int? max}) => (v) {
  final n = int.tryParse(v ?? '');
  if (n == null) return 'Enter a whole number';
  if (n < min) return 'Must be at least $min';
  if (max != null && n > max) return 'Must be at most $max';
  return null;
};
