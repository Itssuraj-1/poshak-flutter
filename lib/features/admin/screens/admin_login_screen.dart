import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../widgets/admin_auth_card.dart';
import '../widgets/admin_widgets.dart';
import 'admin_register_screen.dart';
import 'admin_shell.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });

    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;

    final ok = AdminStore.instance.login(_email.text.trim(), _password.text);

    if (ok) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const AdminShell()));
    } else {
      setState(() {
        _loading = false;
        _error = 'Invalid email or password';
      });
    }
  }

  Future<void> _openRegister() async {
    final email = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const AdminRegisterScreen()),
    );
    if (email == null || !mounted) return;
    _email.text = email;
    _password.clear();
    setState(() => _error = null);
    showMessage(context, 'Account created. Please log in.');
  }

  @override
  Widget build(BuildContext context) {
    return AdminAuthCard(
      formKey: _formKey,
      title: 'Poshak Admin Panel',
      subtitle: 'Sign in to manage your store',
      error: _error,
      button: 'Login',
      loading: _loading,
      onSubmit: _login,
      fields: [
        TextFormField(
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            prefixIcon: Icon(Icons.mail_outline),
            border: OutlineInputBorder(),
          ),
          validator: (v) {
            final value = v?.trim() ?? '';
            if (value.isEmpty) return 'Enter your email';
            if (!value.contains('@')) return 'Enter a valid email';
            return null;
          },
        ),
        TextFormField(
          controller: _password,
          obscureText: _obscure,
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: const Icon(Icons.lock_outline),
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: Icon(
                _obscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          validator: (v) => (v == null || v.length < 6)
              ? 'Password must be at least 6 characters'
              : null,
          onFieldSubmitted: (_) => _login(),
        ),
      ],
      footer: TextButton(
        onPressed: _loading ? null : _openRegister,
        child: const Text('Register as Admin'),
      ),
    );
  }
}
