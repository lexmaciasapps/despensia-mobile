import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Login screen — entry point for the app.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: '');
    _passwordController = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _errorMessage = null;
    });

    final authStateNotifier = ref.read(authStateNotifierProvider.notifier);
    await authStateNotifier.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    // Check the new state after login attempt.
    final asyncValue = ref.read(authStateNotifierProvider);

    if (asyncValue.hasError) {
      setState(() => _errorMessage = 'Login failed: ${asyncValue.error}');
      return;
    }

    if (!mounted) return;

    // TODO: Navigate to home/dashboard after successful login.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Login simulated — mock auth active')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final asyncValue = ref.watch(authStateNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header section with logo/icon placeholder.
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.eco_outlined, size: 72.0, color: AppTheme.primary),
                        const SizedBox(height: 16),
                        Text(
                          'Welcome to Despensia',
                          style: AppTheme.headlineMedium.copyWith(color: AppTheme.onSurfaceColor),
                        ),
                      ],
                    ),
                  ),
                ),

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
                  hintText: 'Ingresa tu contraseña',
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

                // Submit button with loading state from auth provider.
                SubmitButton(
                  text: 'Sign In',
                  isLoading: asyncValue.isLoading,
                  onPressed: _handleSubmit,
                ),

                const Spacer(),

                // Bottom link to register.
                TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/register'),
                  child: const Text("Don't have an account? Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
