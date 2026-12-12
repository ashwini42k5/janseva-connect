import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/schemes_store.dart';
import '../models/scheme.dart';
import '../services/helper_service.dart';
import '../widgets/voice_button.dart';
import 'scheme_detail_screen.dart';

class _Msg {
  final bool fromUser;
  final String text;
  final List<Scheme> schemes;
  _Msg(this.fromUser, this.text, [this.schemes = const []]);
}

class HelperScreen extends StatefulWidget {
  const HelperScreen({super.key});

  @override
  State<HelperScreen> createState() => _HelperScreenState();
}

class _HelperScreenState extends State<HelperScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _messages = [];

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void send(String raw) {
    final text = raw.trim();
    if (text.isEmpty) return;

    final lang = Localizations.localeOf(context).languageCode;
    final st = userState.value;
    final visible = schemesNotifier.value
        .where((s) => s.state == 'All' || s.state == st)
        .toList();
    final reply = answerQuestion(text, visible, lang);

    setState(() {
      _messages.add(_Msg(true, text));
      _messages.add(_Msg(false, reply.text, reply.schemes));
    });
    _input.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget bubble(_Msg m, String lang) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: m.fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Column(
          crossAxisAlignment:
              m.fromUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: m.fromUser
                    ? scheme.primaryContainer
                    : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(m.text),
            ),
            ...m.schemes.map(
              (s) => Card(
                child: ListTile(
                  dense: true,
                  title: Text(s.titleL(lang),
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(s.descL(lang)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SchemeDetailScreen(scheme: s),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final kn = lang == 'kn';

    final suggestions = kn
        ? [
            'ವಿದ್ಯಾರ್ಥಿಗಳಿಗೆ ವಿದ್ಯಾರ್ಥಿವೇತನ',
            'ವ್ಯಾಪಾರ ಆರಂಭಿಸಲು ಸಾಲ',
            'ಪಿಎಂ-ಕಿಸಾನ್‌ಗೆ ಅರ್ಜಿ ಹೇಗೆ?',
          ]
        : [
            'Scholarship for students',
            'Loan to start a business',
            'How to apply for PM-KISAN',
          ];

    return Scaffold(
      appBar: AppBar(title: Text(kn ? 'ಜನಸೇವಾ ಸಹಾಯಕ' : 'Janseva Helper')),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.support_agent,
                              size: 64,
                              color: Theme.of(context).colorScheme.primary),
                          const SizedBox(height: 12),
                          Text(
                            kn
                                ? 'ಯೋಜನೆಗಳ ಬಗ್ಗೆ ಏನನ್ನಾದರೂ ಕೇಳಿ. ಟೈಪ್ ಮಾಡಿ ಅಥವಾ ಮೈಕ್ ಒತ್ತಿ ಮಾತನಾಡಿ.'
                                : 'Ask me anything about schemes. Type, or tap the mic and speak.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: suggestions
                                .map((s) => ActionChip(
                                      label: Text(s),
                                      onPressed: () => send(s),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView(
                    controller: _scroll,
                    padding: const EdgeInsets.all(16),
                    children: _messages.map((m) => bubble(m, lang)).toList(),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            child: Text(
              kn
                  ? 'ಉತ್ತರಗಳು ಈ ಅಪ್ಲಿಕೇಶನ್‌ನ ಯೋಜನೆಗಳ ಮಾಹಿತಿಯಿಂದ ಬರುತ್ತವೆ. ಅರ್ಜಿ ಸಲ್ಲಿಸುವ ಮೊದಲು ಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್‌ನಲ್ಲಿ ಖಚಿತಪಡಿಸಿಕೊಳ್ಳಿ.'
                  : 'Answers come from the schemes in this app. Please confirm on the official website before applying.',
              style: const TextStyle(fontSize: 11, color: Color(0xFF7A7A7A)),
              textAlign: TextAlign.center,
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      textInputAction: TextInputAction.send,
                      onSubmitted: send,
                      decoration: InputDecoration(
                        hintText: kn ? 'ನಿಮ್ಮ ಪ್ರಶ್ನೆ ಬರೆಯಿರಿ' : 'Type your question',
                        suffixIcon: VoiceButton(
                          onText: (t) {
                            _input.text = t;
                            _input.selection = TextSelection.collapsed(
                                offset: _input.text.length);
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    icon: const Icon(Icons.send),
                    onPressed: () => send(_input.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}