import 'package:flutter/material.dart';
import '/core/shared/repositories/auth_repository.dart';
import '/core/theme/colours.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  final TextEditingController _emailControl = TextEditingController();
  final TextEditingController _pwControl = TextEditingController();

  final _repo = AuthRepository();

  Future<void> _authenticateUser() async {
    if (_emailControl.text.isEmpty || _pwControl.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Login Failed'),
          content: Text('Please enter both email and password.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    try {
      await _repo.login(_emailControl.text, _pwControl.text);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Welcome back!')));

      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Login Failed'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailControl.dispose();
    _pwControl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 32.0,
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                Image.asset(
                  'assets/app_logo.png',
                  width: 250,
                  height: 250,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 24),

                const Text(
                  'USER PORTAL',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColours.background,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: _emailControl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'example@gmail.com',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.email_outlined),
                    border: UnderlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.zero),
                    ),
                    filled: true,
                    fillColor: AppColours.background,
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _pwControl,
                  obscureText: _obscurePassword,
                  autofillHints: null,
                  autocorrect: false,
                  enableSuggestions: false,
                  enableInteractiveSelection: false,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    border: UnderlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.zero),
                    ),
                    filled: true,
                    fillColor: AppColours.background,
                  ),
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      print("Hello, world!");
                    },
                    style: TextButton.styleFrom(
                      alignment: Alignment.centerLeft,
                      minimumSize: Size.zero,
                      padding: EdgeInsets.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      foregroundColor: AppColours.background,
                    ),
                    child: const Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColours.background,
                        decorationThickness: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                ElevatedButton(
                  onPressed: () {
                    _authenticateUser();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    backgroundColor: AppColours.secondary,
                    foregroundColor: AppColours.background,
                  ),

                  child: const Text("LOG IN", style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(height: 24),

                const Text(
                  'New to Health Point Blank? SIGN UP TODAY!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColours.background,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/signup');
                  },
                  style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    backgroundColor: AppColours.secondary,
                    foregroundColor: AppColours.background,
                  ),
                  child: const Text(
                    'CREATE A NEW ACCOUNT',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      backgroundColor: AppColours.primary,
    );
  }
}
