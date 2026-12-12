import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/schemes_store.dart';
import '../l10n/app_localizations.dart';
import '../models/scheme.dart';
import 'scheme_detail_screen.dart';
import '../widgets/deadline_badge.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('saved_title'))),
      body: ValueListenableBuilder<List<Scheme>>(
        valueListenable: schemesNotifier,
        builder: (context, schemes, _) {
          return ValueListenableBuilder<Set<String>>(
            valueListenable: savedSchemes,
            builder: (context, saved, _) {
              final lang = Localizations.localeOf(context).languageCode;
              final items =
                  schemes.where((s) => saved.contains(s.title)).toList();
              if (items.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.favorite_border,
                            size: 64,
                            color: Theme.of(context).colorScheme.primary),
                        const SizedBox(height: 12),
                        Text(context.tr('no_saved'),
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(
                          context.tr('no_saved_hint'),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return ListView(
                padding: const EdgeInsets.all(16),
                children: items
                    .map((s) => Card(
                          elevation: 0,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: ListTile(
                            title: Text(s.titleL(lang),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                                                        subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.descL(lang)),
                                DeadlineBadge(scheme: s, compact: true),
                              ],
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      SchemeDetailScreen(scheme: s)),
                            ),
                          ),
                        ))
                    .toList(),
              );
            },
          );
        },
      ),
    );
  }
}