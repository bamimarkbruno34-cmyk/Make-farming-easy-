import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _usePhone = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      final identifier = _usePhone
          ? '+237${_identifierController.text.trim()}'
          : _identifierController.text.trim();
      final password = _passwordController.text;

      // TODO: Hook up to your authentication backend
      debugPrint('Logging in with: $identifier | Password length: ${password.length}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Welcome to\nMake Farming Easy',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1B5E20), // Matches your app's green theme
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Toggle between Email and Phone
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Email'), icon: Icon(Icons.email_outlined)),
                    ButtonSegment(value: true, label: Text('Phone'), icon: Icon(Icons.phone_outlined)),
                  ],
                  selected: {_usePhone},
                  onSelectionChanged: (selection) {
                    setState(() {
                      _usePhone = selection.first;
                      _identifierController.clear();
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Email or Phone Field
                TextFormField(
                  controller: _identifierController,
                  keyboardType: _usePhone ? TextInputType.phone : TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: _usePhone ? 'Phone Number' : 'Email Address',
                    hintText: _usePhone ? '6XX XXX XXX' : 'farmer@example.com',
                    prefixText: _usePhone ? '+237 ' : null,
                    prefixIcon: Icon(_usePhone ? Icons.phone : Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty) {
                      return _usePhone ? 'Enter your phone number' : 'Enter your email address';
                    }
                    if (!_usePhone && !text.contains('@')) {
                      return 'Enter a valid email address';
                    }
                    if (_usePhone && text.length < 9) {
                      return 'Enter a valid 9-digit number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Login Button
                ElevatedButton(
                  onPressed: _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Log In', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
