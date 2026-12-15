import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Profile & Settings',
    subtitle: 'Manage your account and store settings.',
    builder: (store) => [
      _ProfileForm(store),
      const SizedBox(height: 16),
      _PasswordForm(store),
      const SizedBox(height: 16),
      _StockAlertForm(store),
      const SizedBox(height: 16),
      _CodeRequests(store),
    ],
  );
}

/// People who asked for the registration code; the admin emails it to them.
class _CodeRequests extends StatelessWidget {
  final AdminStore store;
  const _CodeRequests(this.store);

  Future<void> _emailCode(BuildContext context, String email) async {
    // Built by hand: Uri.queryParameters encodes spaces as '+', which mail apps show.
    final subject = Uri.encodeComponent('Your Poshak admin registration code');
    final body = Uri.encodeComponent(
      'Hi,\n\nYour admin registration code is: ${AdminStore.registrationCode}\n\n'
      'Enter it on the Register as Admin screen.',
    );
    final sent = await launchUrl(
      Uri.parse('mailto:$email?subject=$subject&body=$body'),
    );
    if (!context.mounted) return;
    if (sent) {
      store.removeCodeRequest(email);
    } else {
      showMessage(context, 'No email app found on this device');
    }
  }

  @override
  Widget build(BuildContext context) => AdminSection.list(
    title: 'Registration Code Requests',
    empty: 'No pending requests.',
    rows: [
      for (final email in store.codeRequests)
        ListTile(
          leading: const Icon(Icons.mail_outline),
          title: Text(email),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => _emailCode(context, email),
                child: const Text('Email code'),
              ),
              IconButton(
                tooltip: 'Dismiss request',
                icon: const Icon(Icons.close),
                onPressed: () => store.removeCodeRequest(email),
              ),
            ],
          ),
        ),
    ],
  );
}

class _SettingsForm extends StatelessWidget {
  final String title;
  final String button;
  final List<Widget> fields;

  /// Runs after the fields validate and save.
  final void Function(FormState form) onSave;

  const _SettingsForm({
    required this.title,
    required this.button,
    required this.fields,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) => AdminSection(
    title: title,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Form(
        child: Builder(
          builder: (context) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              ...fields,
              AdminButton(
                label: button,
                onPressed: () {
                  final form = Form.of(context);
                  if (!form.validate()) return;
                  form.save();
                  onSave(form);
                },
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _ProfileForm extends StatelessWidget {
  final AdminStore store;
  const _ProfileForm(this.store);

  @override
  Widget build(BuildContext context) {
    final profile = store.profile;
    var name = '', email = '', phone = '';
    return _SettingsForm(
      title: 'Profile',
      button: 'Save Profile',
      fields: [
        TextFormField(
          initialValue: profile.name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: requiredText,
          onSaved: (v) => name = v!.trim(),
        ),
        TextFormField(
          initialValue: profile.email,
          decoration: const InputDecoration(
            labelText: 'Email',
            helperText: 'You sign in with this email.',
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (v) =>
              v!.trim().contains('@') ? null : 'Enter a valid email',
          onSaved: (v) => email = v!.trim(),
        ),
        TextFormField(
          initialValue: profile.phone,
          decoration: const InputDecoration(labelText: 'Phone'),
          keyboardType: TextInputType.phone,
          validator: requiredText,
          onSaved: (v) => phone = v!.trim(),
        ),
      ],
      onSave: (_) {
        final saved = store.updateProfile(
          AdminProfile(name: name, email: email, phone: phone),
        );
        showMessage(
          context,
          saved ? 'Profile saved' : 'Another admin already uses this email',
        );
      },
    );
  }
}

class _PasswordForm extends StatelessWidget {
  final AdminStore store;
  const _PasswordForm(this.store);

  @override
  Widget build(BuildContext context) {
    var current = '', next = '';
    return _SettingsForm(
      title: 'Password',
      button: 'Change Password',
      fields: [
        TextFormField(
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Current password'),
          validator: requiredText,
          onSaved: (v) => current = v!,
        ),
        TextFormField(
          obscureText: true,
          decoration: const InputDecoration(labelText: 'New password'),
          validator: (v) {
            // Fields validate in order, so the confirm field can compare.
            next = v!;
            return next.length < 6
                ? 'Password must be at least 6 characters'
                : null;
          },
        ),
        TextFormField(
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Confirm new password'),
          validator: (v) => v == next ? null : 'Passwords do not match',
        ),
      ],
      onSave: (form) {
        if (store.changePassword(current, next)) {
          form.reset();
          showMessage(context, 'Password changed');
        } else {
          showMessage(context, 'Current password is incorrect');
        }
      },
    );
  }
}

class _StockAlertForm extends StatelessWidget {
  final AdminStore store;
  const _StockAlertForm(this.store);

  @override
  Widget build(BuildContext context) {
    var limit = 0;
    return _SettingsForm(
      title: 'Stock Alerts',
      button: 'Save Limit',
      fields: [
        TextFormField(
          initialValue: '${store.lowStockThreshold}',
          decoration: const InputDecoration(
            labelText: 'Low stock limit',
            helperText: 'Products at or below this quantity are flagged.',
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: wholeNumber(min: 0),
          onSaved: (v) => limit = int.parse(v!),
        ),
      ],
      onSave: (_) {
        store.setLowStockThreshold(limit);
        showMessage(context, 'Low stock limit saved');
      },
    );
  }
}
