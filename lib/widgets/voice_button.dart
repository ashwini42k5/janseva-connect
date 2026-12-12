import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceButton extends StatefulWidget {
  final void Function(String text) onText;
  const VoiceButton({super.key, required this.onText});

  @override
  State<VoiceButton> createState() => _VoiceButtonState();
}

class _VoiceButtonState extends State<VoiceButton> {
  final SpeechToText _speech = SpeechToText();
  bool _ready = false;
  bool _listening = false;

  @override
  void dispose() {
    _speech.cancel();
    super.dispose();
  }

  void _msg(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _toggle() async {
    final kn = Localizations.localeOf(context).languageCode == 'kn';
    final unavailable = kn
        ? 'ಧ್ವನಿ ಇನ್‌ಪುಟ್ ಲಭ್ಯವಿಲ್ಲ. ಮೈಕ್ರೋಫೋನ್ ಅನುಮತಿ ನೀಡಿ.'
        : 'Voice input is not available. Please allow microphone access.';
    final noKannada = kn
        ? 'ಈ ಸಾಧನದಲ್ಲಿ ಕನ್ನಡ ಧ್ವನಿ ಲಭ್ಯವಿಲ್ಲ. ಡೀಫಾಲ್ಟ್ ಭಾಷೆ ಬಳಸಲಾಗುತ್ತದೆ.'
        : '';

    if (_listening) {
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }

    if (!_ready) {
      try {
        _ready = await _speech.initialize(
          onStatus: (status) {
            if ((status == 'done' || status == 'notListening') && mounted) {
              setState(() => _listening = false);
            }
          },
          onError: (_) {
            if (mounted) setState(() => _listening = false);
          },
        );
      } catch (_) {
        _ready = false;
      }
      if (!_ready) {
        _msg(unavailable);
        return;
      }
    }

    String? localeId;
    try {
      final locales = await _speech.locales();
      for (final l in locales) {
        final id = l.localeId.toLowerCase().replaceAll('-', '_');
        if (kn ? id.startsWith('kn') : id == 'en_in') {
          localeId = l.localeId;
          break;
        }
      }
    } catch (_) {}
    if (localeId == null && kIsWeb) localeId = kn ? 'kn-IN' : 'en-IN';
    if (localeId == null && kn && !kIsWeb) _msg(noKannada);

    if (!mounted) return;
    setState(() => _listening = true);
    await _speech.listen(
      onResult: (r) {
        widget.onText(r.recognizedWords);
        if (r.finalResult && mounted) setState(() => _listening = false);
      },
      localeId: localeId,
      listenFor: const Duration(seconds: 20),
      pauseFor: const Duration(seconds: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kn = Localizations.localeOf(context).languageCode == 'kn';
    return IconButton(
      tooltip: kn ? 'ಧ್ವನಿಯಿಂದ ಹುಡುಕಿ' : 'Speak',
      icon: Icon(
        _listening ? Icons.stop_circle : Icons.mic,
        color: _listening ? Colors.red : null,
      ),
      onPressed: _toggle,
    );
  }
}