import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Registration screen — create a new account.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: '');
    _emailController = TextEditingController(text: '');
    _passwordController = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _errorMessage = null);

    final authStateNotifier = ref.read(authStateNotifierProvider.notifier);
    await authStateNotifier.register(
      _emailController.text.trim(),
      _passwordController.text,
    );

    final asyncValue = ref.read(authStateNotifierProvider);

    if (asyncValue.hasError) {
      setState(() => _errorMessage = 'Registration failed: ${asyncValue.error}');
      return;
    }

    if (!mounted) return;

    // TODO: Navigate to home/dashboard after successful registration.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration simulated — mock auth active')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asyncValue = ref.watch(authStateNotifierProvider);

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
                Text(
                  'Join Despensia',
                  style: AppTheme.headlineMedium.copyWith(color: AppTheme.onSurfaceColor),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),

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

                AuthTextField(
                  labelText: 'Password',
                  hintText: 'Mínimo 8 caracteres',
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

                // Error message display.
                if (_errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color.fromARGB((256 * 0.1).round(), 0xE5, 0x39, 0x35),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.errorColor, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, size: 20.0, color: AppTheme.errorColor),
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

                SubmitButton(
                  text: 'Create Account',
                  isLoading: asyncValue.isLoading,
                  onPressed: _handleSubmit,
                ),

                const Spacer(),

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
