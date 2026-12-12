import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/saved_store.dart';
import '../l10n/app_localizations.dart';
import '../models/scheme.dart';
import '../widgets/deadline_badge.dart';
import '../widgets/share_sheet.dart';

class SchemeDetailScreen extends StatelessWidget {
  final Scheme scheme;
  const SchemeDetailScreen({super.key, required this.scheme});

  Widget section(BuildContext context, String title, Widget child) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary)),
            const SizedBox(height: 6),
            child,
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final steps = scheme.stepsL(lang);

    return Scaffold(
      appBar: AppBar(
        title: Text(scheme.titleL(lang), overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: lang == 'kn' ? 'ಹಂಚಿಕೊಳ್ಳಿ' : 'Share',
            onPressed: () => showShareSheet(context, scheme),
          ),
          ValueListenableBuilder<Set<String>>(
            valueListenable: savedSchemes,
            builder: (context, saved, _) {
              final isSaved = saved.contains(scheme.title);
              return IconButton(
                icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
                onPressed: () async {
                  final msg = context.tr('save_failed');
                  final ok = await toggleSaved(scheme.title);
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(msg)));
                  }
                },
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Chip(label: Text(context.tr('cat_${scheme.category}'))),
              Chip(label: Text(context.tr('level_${scheme.level}'))),
              DeadlineBadge(scheme: scheme),
            ],
          ),
          const SizedBox(height: 12),
          section(context, context.tr('about'), Text(scheme.descL(lang))),
          section(
              context, context.tr('benefits'), Text(scheme.benefitsL(lang))),
          section(context, context.tr('eligibility'),
              Text(scheme.eligibilityL(lang))),
          section(context, context.tr('documents'),
              Text(scheme.documentsL(lang))),
          section(
            context,
            context.tr('how_to_apply'),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 11,
                          child: Text('${i + 1}',
                              style: const TextStyle(fontSize: 12)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(steps[i])),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Text(
            context.tr('detail_note'),
            style: const TextStyle(fontSize: 12, color: Color(0xFF7A7A7A)),
          ),
          const SizedBox(height: 80),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            icon: const Icon(Icons.open_in_new),
            label: Text(context.tr('apply_btn')),
            onPressed: () => launchUrl(Uri.parse(scheme.url),
                mode: LaunchMode.externalApplication),
          ),
        ),
      ),
    );
  }
}