import 'package:flutter/material.dart';
import 'package:despensia_mobile/core/theme/app_theme.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:despensia_mobile/features/auth/presentation/widgets/submit_button.dart';

/// Login screen — entry point for the app.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _handleSubmit(BuildContext context) async {
    setState(() => _isLoading = true);
    // Navigation and auth state management will be wired in Slice 5.
    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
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
                      Icon(Icons.eco_outlined, size: 72, color: AppTheme.primary),
                      const SizedBox(height: 16),
                      Text(
                        'Welcome to Despensia',
                        style: AppTheme.headlineMedium.copyWith(color: AppTheme.onSurfaceColor),
                      ),
                    ],
                  ),
                ),
              ),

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
                  if (value.length < 6) return 'Min. 6 caracteres';
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // Submit button.
              SubmitButton(
                text: 'Sign In',
                isLoading: _isLoading,
                onPressed: () => _handleSubmit(context),
              ),

              const Spacer(),

              // Bottom link to register.
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushNamed('/register');
                },
                child: const Text("Don't have an account? Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
