import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../l10n/app_localizations.dart';
import '../services/admin_service.dart';
import '../services/auth_service.dart';
import 'admin_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email ?? '';
    final displayName = user?.displayName ?? '';

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('profile_title'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 12),
          const Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Color(0xFF1B5E20),
              child: Icon(Icons.person, size: 48, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(displayName.isNotEmpty ? displayName : email,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600)),
          ),
          if (displayName.isNotEmpty)
            Center(
              child: Text(email,
                  style: const TextStyle(color: Colors.black54)),
            ),
          const SizedBox(height: 24),
          Card(
            child: ValueListenableBuilder<Set<String>>(
              valueListenable: savedSchemes,
              builder: (context, saved, _) => ListTile(
                leading: const Icon(Icons.favorite),
                title: Text(context.tr('saved_schemes')),
                trailing: Text('${saved.length}',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: isAdmin,
            builder: (context, admin, _) {
              if (!admin) return const SizedBox.shrink();
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.admin_panel_settings),
                  title: const Text('Admin panel'),
                  subtitle: const Text('Add, edit or delete schemes'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminScreen()),
                  ),
                ),
              );
            },
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language),
              title: Text(context.tr('language')),
              trailing: const LanguageToggle(),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lock_reset),
              title: Text(context.tr('reset_password')),
              subtitle: Text(context.tr('reset_hint')),
              onTap: () async {
                final sentText = context.tr('reset_sent');
                final err = await AuthService().resetPassword(email);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(err ?? '$sentText $email'),
                ));
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text(context.tr('logout'),
                  style: const TextStyle(color: Colors.red)),
              onTap: () => AuthService().signOut(),
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text('Janseva Connect v1.0',
                style: TextStyle(color: Colors.black45)),
          ),
        ],
      ),
    );
  }
}