import 'package:material_ui/material_ui.dart';

import 'admin_widgets.dart';

/// Dialog around a form. [onSave] runs after the fields validate and save.
class AdminFormDialog extends StatefulWidget {
  final String title;
  final List<Widget> fields;
  final VoidCallback onSave;

  const AdminFormDialog({
    super.key,
    required this.title,
    required this.fields,
    required this.onSave,
  });

  @override
  State<AdminFormDialog> createState() => _AdminFormDialogState();
}

class _AdminFormDialogState extends State<AdminFormDialog> {
  final _formKey = GlobalKey<FormState>();

  void _save() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    widget.onSave();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SizedBox(
      width: 420,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 16,
            children: widget.fields,
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      AdminButton(label: 'Save', onPressed: _save),
    ],
  );
}
