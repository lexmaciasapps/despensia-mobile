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
  final _nameController = TextEditingController();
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
          padding: const EdgeInsets.all(24),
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
                  if (value.length < 6) return 'Min. 6 caracteres';
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // Submit button.
              SubmitButton(
                text: 'Create Account',
                isLoading: _isLoading,
                onPressed: () => _handleSubmit(context),
              ),

              const Spacer(),

              // Bottom link to login.
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Already have an account? Sign In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
