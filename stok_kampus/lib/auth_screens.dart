import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'models.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.inventory});

  final Inventory? inventory;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  Role? _role;
  String? _error;

  void _login() {
    if (!_form.currentState!.validate()) return;
    final role = _role!;
    final username = _username.text.trim();
    if (username != role.username || _password.text != role.password) {
      setState(
        () => _error = 'Username atau password tidak cocok dengan status.',
      );
      return;
    }

    FocusScope.of(context).unfocus();
    _password.clear();
    setState(() => _error = null);
    final inventory = widget.inventory ?? Inventory();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => DashboardScreen(
          username: username,
          role: role,
          inventory: inventory,
          onLogout: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => LoginScreen(inventory: inventory),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _AuthPage(
      title: 'Login',
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 56,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Stok Kampus',
              style: theme.textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const Text(
              'Masuk untuk melihat inventaris.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _username,
              decoration: const InputDecoration(
                labelText: 'Username',
                prefixIcon: Icon(Icons.person_outline),
              ),
              textInputAction: TextInputAction.next,
              validator: (text) =>
                  text == null || text.trim().isEmpty ? 'Isi username.' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
              validator: (text) =>
                  text == null || text.isEmpty ? 'Isi password.' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Role>(
              decoration: const InputDecoration(
                labelText: 'Status',
                prefixIcon: Icon(Icons.badge_outlined),
              ),
              items: [
                for (final role in Role.values)
                  DropdownMenuItem(value: role, child: Text(role.label)),
              ],
              onChanged: (role) => setState(() {
                _role = role;
                _error = null;
              }),
              validator: (role) =>
                  role == null ? 'Pilih status Admin atau User.' : null,
            ),
            if (_error case final error?) ...[
              const SizedBox(height: 12),
              Text(error, style: TextStyle(color: theme.colorScheme.error)),
            ],
            const SizedBox(height: 20),
            FilledButton(onPressed: _login, child: const Text('Masuk')),
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const RegisterScreen()),
              ),
              child: const Text('Buka halaman Register'),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _AuthPage(
      title: 'Register',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Pendaftaran akun',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text('Halaman ini hanya menampilkan formulir pendaftaran.'),
          const SizedBox(height: 24),
          const TextField(
            decoration: InputDecoration(labelText: 'Nama lengkap'),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(labelText: 'Username'),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: 'Password'),
          ),
          const SizedBox(height: 20),
          // Soal meminta tombol dapat diklik tanpa menjalankan aksi.
          FilledButton(onPressed: () {}, child: const Text('Daftar')),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Kembali ke Login'),
          ),
        ],
      ),
    );
  }
}

class _AuthPage extends StatelessWidget {
  const _AuthPage({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
