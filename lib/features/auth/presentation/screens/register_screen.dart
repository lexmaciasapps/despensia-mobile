import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/submit_button.dart';

/// Registration screen — create a new account.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: '');
  final _emailController = TextEditingController(text: '');
  final _passwordController = TextEditingController(text: '');
  String? _errorMessage;
  bool _isLoading = false;

  void _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    // TODO (Slice 5): Wire up auth_state_provider.login/register here.
    // For now, simulate a delay to demonstrate loading/error states.
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoading = false);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registration not yet wired — check auth_state_provider')),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Create Account'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header section.
                Text(
                  'Join Despensia',
                  style: AppTheme.headlineMedium.copyWith(color: AppTheme.onSurfaceColor),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

                // Name field.
                AuthTextField(
                  labelText: 'Name',
                  hintText: 'Tu nombre completo',
                  prefixIcon: Icons.person_outline,
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Email field.
                AuthTextField(
                  labelText: 'Email',
                  hintText: 'tu@email.com',
                  prefixIcon: Icons.email_outlined,
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    if (!value.contains('@')) return 'Invalid email';
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Password field.
                AuthTextField(
                  labelText: 'Password',
                  hintText: 'Mínimo 6 caracteres',
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                  controller: _passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Required';
                    if (value.length < 8) return 'Min. 8 caracteres';
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // Error message display (for network/auth errors).
                if (_errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color.fromARGB((256 * 0.1).round(), 0xE5, 0x39, 0x35), // errorColor at ~10% opacity
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.errorColor, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: AppTheme.errorColor, size: 20.0),
                        const SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: TextStyle(color: AppTheme.errorColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Submit button.
                SubmitButton(
                  text: 'Create Account',
                  isLoading: _isLoading,
                  onPressed: _handleSubmit,
                ),

                const Spacer(),

                // Bottom link to login.
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Already have an account? Sign In'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
