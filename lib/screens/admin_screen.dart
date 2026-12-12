import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../data/schemes_store.dart';
import '../models/scheme.dart';
import '../services/admin_service.dart';
import 'scheme_form_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  Future<void> deleteScheme(BuildContext context, Scheme s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete scheme?'),
        content: Text('"${s.title}" will be removed for all users.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Delete')),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await FirebaseFirestore.instance
          .collection('schemes')
          .doc(schemeDocId(s.title, s.state))
          .delete();
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete. Check admin access.')),
      );
    }
  }

  Future<void> uploadSamples(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Upload sample schemes?'),
        content: const Text(
            'This re-uploads the built-in sample schemes and replaces any edits you made to them.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Upload')),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await seedSchemes();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Schemes uploaded')));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Upload failed. Check admin access.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isAdmin,
      builder: (context, admin, _) {
        if (!admin) {
          return Scaffold(
            appBar: AppBar(title: const Text('Admin panel')),
            body: const Center(child: Text('You do not have admin access.')),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Admin panel'),
            actions: [
              IconButton(
                icon: const Icon(Icons.cloud_upload),
                tooltip: 'Upload sample schemes',
                onPressed: () => uploadSamples(context),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            icon: const Icon(Icons.add),
            label: const Text('Add scheme'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SchemeFormScreen()),
            ),
          ),
          body: ValueListenableBuilder<List<Scheme>>(
            valueListenable: schemesNotifier,
            builder: (context, schemes, _) {
              if (schemes.isEmpty) {
                return const Center(child: Text('No schemes yet'));
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                children: [
                  Text('${schemes.length} schemes',
                      style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 8),
                  ...schemes.map(
                    (s) => Card(
                      elevation: 0,
                      color: Colors.white,
                      child: ListTile(
                        title: Text(s.title,
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                          '${s.state == 'All' ? 'Central' : s.state} · ${s.category}',
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SchemeFormScreen(existing: s)),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              tooltip: 'Edit',
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        SchemeFormScreen(existing: s)),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              tooltip: 'Delete',
                              onPressed: () => deleteScheme(context, s),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}