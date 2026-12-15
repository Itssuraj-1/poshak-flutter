import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_auth_card.dart';
import '../widgets/admin_widgets.dart';

/// Creates an admin account, then pops with its email.
class AdminRegisterScreen extends StatefulWidget {
  const AdminRegisterScreen({super.key});

  @override
  State<AdminRegisterScreen> createState() => _AdminRegisterScreenState();
}

class _AdminRegisterScreenState extends State<AdminRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '', _email = '', _phone = '', _password = '', _code = '';
  bool _obscure = true;
  String? _error;

  void _register() {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    final error = AdminStore.instance.register(
      AdminProfile(name: _name, email: _email, phone: _phone),
      _password,
      _code,
    );
    if (error == null) {
      Navigator.of(context).pop(_email);
    } else {
      setState(() => _error = error);
    }
  }

  Future<void> _requestCode() async {
    final email = await showDialog<String>(
      context: context,
      builder: (_) => const _RequestCodeDialog(),
    );
    if (email == null || !mounted) return;
    AdminStore.instance.requestCode(email);
    showMessage(context, 'Request sent. An admin will email the code to $email.');
  }

  InputDecoration _decoration(String label, IconData icon) => InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon),
    border: const OutlineInputBorder(),
  );

  @override
  Widget build(BuildContext context) => AdminAuthCard(
    formKey: _formKey,
    title: 'Register as Admin',
    subtitle: 'Create an account to manage the store',
    error: _error,
    button: 'Create Account',
    onSubmit: _register,
    fields: [
      TextFormField(
        decoration: _decoration('Full name', Icons.person_outline),
        textCapitalization: TextCapitalization.words,
        validator: requiredText,
        onSaved: (v) => _name = v!.trim(),
      ),
      TextFormField(
        decoration: _decoration('Email', Icons.mail_outline),
        keyboardType: TextInputType.emailAddress,
        validator: (v) =>
            v!.trim().contains('@') ? null : 'Enter a valid email',
        onSaved: (v) => _email = v!.trim(),
      ),
      TextFormField(
        decoration: _decoration('Phone', Icons.phone_outlined),
        keyboardType: TextInputType.phone,
        validator: requiredText,
        onSaved: (v) => _phone = v!.trim(),
      ),
      TextFormField(
        obscureText: _obscure,
        decoration: _decoration('Password', Icons.lock_outline).copyWith(
          suffixIcon: IconButton(
            tooltip: _obscure ? 'Show password' : 'Hide password',
            icon: Icon(
              _obscure
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
            onPressed: () => setState(() => _obscure = !_obscure),
          ),
        ),
        validator: (v) {
          // Fields validate in order, so the confirm field can compare.
          _password = v!;
          return _password.length < 6
              ? 'Password must be at least 6 characters'
              : null;
        },
      ),
      TextFormField(
        obscureText: _obscure,
        decoration: _decoration('Confirm password', Icons.lock_outline),
        validator: (v) => v == _password ? null : 'Passwords do not match',
      ),
      TextFormField(
        decoration: _decoration(
          'Registration code',
          Icons.key_outlined,
        ).copyWith(
          helperText: "Don't have one? Request it from an admin.",
          suffixIcon: TextButton(
            onPressed: _requestCode,
            child: const Text('Request code'),
          ),
        ),
        validator: requiredText,
        onSaved: (v) => _code = v!.trim(),
      ),
    ],
    footer: TextButton(
      onPressed: () => Navigator.of(context).pop(),
      child: const Text('Already have an account? Login'),
    ),
  );
}

/// Asks for the email the code should be sent to, and pops with it.
class _RequestCodeDialog extends StatelessWidget {
  const _RequestCodeDialog();

  @override
  Widget build(BuildContext context) {
    var email = '';
    return Form(
      child: Builder(
        builder: (context) {
          void submit() {
            final form = Form.of(context);
            if (!form.validate()) return;
            form.save();
            Navigator.pop(context, email);
          }

          return AlertDialog(
            title: const Text('Request registration code'),
            content: TextFormField(
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Your email',
                helperText: 'An admin will email the code here.',
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (v) =>
                  v!.trim().contains('@') ? null : 'Enter a valid email',
              onSaved: (v) => email = v!.trim(),
              onFieldSubmitted: (_) => submit(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              AdminButton(label: 'Send Request', onPressed: submit),
            ],
          );
        },
      ),
    );
  }
}
