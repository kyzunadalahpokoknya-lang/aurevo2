import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();
  bool loading = false;
  @override
  void dispose() { email.dispose(); password.dispose(); super.dispose(); }

  Future<void> login() async {
    setState(() => loading = true);
    try {
      await auth.login(email.text, password.text);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
    } on Exception catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))));
    } finally { if (mounted) setState(() => loading = false); }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back))),
    body: ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 35),
      const Text('WELCOME\\nBACK.', style: TextStyle(fontSize: 38, fontWeight: FontWeight.w800, height: 1.05)),
      const SizedBox(height: 12),
      const Text('Sign in to keep your music close.', style: TextStyle(color: Colors.white54)),
      const SizedBox(height: 38),
      TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(prefixIcon: Icon(Icons.mail_outline), hintText: 'Email address')),
      const SizedBox(height: 14),
      TextField(controller: password, obscureText: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline), hintText: 'Password')),
      Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () async {
        if (email.text.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter your email first.')));
          return;
        }
        try { await auth.resetPassword(email.text); if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset email sent.'))); }
        catch (e) { if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))); }
      }, child: const Text('Forgot password?'))),
      const SizedBox(height: 10),
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, padding: const EdgeInsets.all(17)),
        onPressed: loading ? null : login,
        child: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black)) : const Text('SIGN IN'),
      ),
      const SizedBox(height: 14),
      TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: const Text('Create an account')),
      TextButton(onPressed: () => Navigator.pushReplacementNamed(context, '/home'), child: const Text('Continue as guest')),
    ]),
  );
}
