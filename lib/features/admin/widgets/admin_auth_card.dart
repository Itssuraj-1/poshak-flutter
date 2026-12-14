import 'package:material_ui/material_ui.dart';

import '../theme/admin_colors.dart';

/// Page with the centred form card used by admin login and registration.
class AdminAuthCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String title;
  final String subtitle;
  final String? error;
  final String button;
  final bool loading;
  final VoidCallback onSubmit;
  final List<Widget> fields;
  final Widget footer;

  const AdminAuthCard({
    super.key,
    required this.formKey,
    required this.title,
    required this.subtitle,
    required this.error,
    required this.button,
    required this.onSubmit,
    required this.fields,
    required this.footer,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AdminColors.beige,
    appBar: AppBar(
      backgroundColor: AdminColors.beige,
      foregroundColor: AdminColors.text,
    ),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AdminColors.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.checkroom,
                    size: 40,
                    color: AdminColors.brown,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  for (final field in fields) ...[
                    field,
                    const SizedBox(height: 16),
                  ],
                  if (error != null)
                    Text(error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AdminColors.brown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: loading ? null : onSubmit,
                    child: loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(button),
                  ),
                  const SizedBox(height: 8),
                  footer,
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
