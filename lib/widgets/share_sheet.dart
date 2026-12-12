import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/scheme.dart';

const appLink = 'https://janseva-connect.web.app';

String shareText(Scheme s, String lang) {
  final kn = lang == 'kn';
  final b = StringBuffer();
  b.writeln(s.titleL(lang));
  b.writeln(s.descL(lang));
  b.writeln();
  b.writeln('${kn ? 'ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್' : 'Official website'}: ${s.url}');
  if (s.deadline.isNotEmpty) {
    b.writeln('${kn ? 'ಕೊನೆಯ ದಿನಾಂಕ' : 'Last date'}: ${s.deadline}');
  }
  b.writeln();
  b.write(
      '${kn ? 'ಜನಸೇವಾ ಕನೆಕ್ಟ್‌ನಲ್ಲಿ ಇನ್ನಷ್ಟು ಯೋಜನೆಗಳು' : 'More schemes on Janseva Connect'}: $appLink');
  return b.toString();
}

Future<void> showShareSheet(BuildContext context, Scheme s) {
  final lang = Localizations.localeOf(context).languageCode;
  final kn = lang == 'kn';
  final text = shareText(s, lang);

  return showModalBottomSheet(
    context: context,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              kn ? 'ಯೋಜನೆಯನ್ನು ಹಂಚಿಕೊಳ್ಳಿ' : 'Share this scheme',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.chat),
            title: const Text('WhatsApp'),
            onTap: () async {
              Navigator.pop(ctx);
              await launchUrl(
                Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}'),
                mode: LaunchMode.externalApplication,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.copy),
            title: Text(kn ? 'ಪಠ್ಯ ನಕಲಿಸಿ' : 'Copy text'),
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (ctx.mounted) Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(kn ? 'ನಕಲಿಸಲಾಗಿದೆ' : 'Copied')),
                );
              }
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}