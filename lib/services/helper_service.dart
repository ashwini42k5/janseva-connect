import '../models/scheme.dart';

class HelperReply {
  final String text;
  final List<Scheme> schemes;
  const HelperReply(this.text, [this.schemes = const []]);
}

class _Scored {
  final Scheme scheme;
  final int score;
  final bool titleHit;
  const _Scored(this.scheme, this.score, this.titleHit);
}

const _stopWords = <String>{
  'the', 'and', 'for', 'with', 'what', 'which', 'are', 'can', 'you', 'how',
  'who', 'get', 'have', 'need', 'want', 'any', 'some', 'about', 'that',
  'this', 'from', 'scheme', 'schemes', 'yojana', 'tell', 'show', 'give',
  'please', 'there', 'does', 'your', 'also', 'than', 'then', 'them', 'they',
  'when', 'where', 'will', 'would', 'could', 'should', 'like', 'into', 'just',
  'know', 'help', 'looking', 'find', 'available', 'government', 'govt',
  'apply', 'document', 'documents', 'eligibility', 'eligible', 'benefits',
  'benefit', 'steps', 'process', 'procedure', 'hello', 'namaste',
  'namaskara', 'hey', 'good', 'morning', 'evening', 'thanks', 'thank',
  'ಹೇಗೆ', 'ಅರ್ಜಿ', 'ಇದೆ', 'ಬೇಕು', 'ನಾನು', 'ನನಗೆ', 'ಏನು', 'ಯಾವ', 'ನಮಸ್ಕಾರ',
  'ಧನ್ಯವಾದ', 'ಧನ್ಯವಾದಗಳು',
};

const _categoryWords = <String, List<String>>{
  'Farmers': [
    'farmer', 'farm', 'agri', 'crop', 'kisan', 'ರೈತ', 'ಕೃಷಿ', 'ಬೆಳೆ', 'ಭೂಮಿ'
  ],
  'Students': [
    'student', 'scholarship', 'college', 'school', 'education', 'study',
    'ವಿದ್ಯಾರ್ಥಿ', 'ಶಿಕ್ಷಣ', 'ಕಾಲೇಜು'
  ],
  'Women': [
    'woman', 'women', 'girl', 'daughter', 'lady', 'mother', 'female',
    'ಮಹಿಳೆ', 'ಹೆಣ್ಣು', 'ಮಗಳು', 'ತಾಯಿ'
  ],
  'Health': [
    'health', 'hospital', 'medical', 'treatment', 'doctor', 'insurance',
    'medicine', 'ಆರೋಗ್ಯ', 'ಆಸ್ಪತ್ರೆ', 'ಚಿಕಿತ್ಸೆ', 'ವಿಮೆ'
  ],
  'Housing': [
    'house', 'housing', 'home', 'electricity', 'power', 'ration', 'rice',
    'food', 'grain', 'ಮನೆ', 'ವಿದ್ಯುತ್', 'ಪಡಿತರ', 'ಅಕ್ಕಿ', 'ಆಹಾರ'
  ],
  'Jobs': [
    'job', 'work', 'employ', 'unemploy', 'loan', 'business', 'skill',
    'training', 'shop', 'ಉದ್ಯೋಗ', 'ಕೆಲಸ', 'ಸಾಲ', 'ವ್ಯಾಪಾರ', 'ತರಬೇತಿ',
    'ನಿರುದ್ಯೋಗ'
  ],
};

bool _isKannada(String t) => RegExp(r'[\u0C80-\u0CFF]').hasMatch(t);

bool _isStop(String t) => _stopWords.contains(t) || t.startsWith('ಯೋಜನೆ');

List<String> _variants(String t) {
  final v = <String>[t];
  if (_isKannada(t)) {
    if (t.length >= 5) v.add(t.substring(0, t.length - 2));
  } else if (t.length > 3 && t.endsWith('s')) {
    v.add(t.substring(0, t.length - 1));
  }
  return v;
}

bool _has(String text, String token) =>
    _variants(token).any((v) => text.contains(v));

bool _any(String q, List<String> words) => words.any((w) => q.contains(w));

String _lower(Object? v) => (v ?? '').toString().toLowerCase();

HelperReply answerQuestion(String question, List<Scheme> schemes, String lang) {
  final kn = lang == 'kn';
  final q = question.toLowerCase().trim();

  final tokens = q
      .split(RegExp(r'[^a-z0-9\u0C80-\u0CFF]+'))
      .where((t) => t.length >= 3 && !_isStop(t))
      .toList();

  final greet = RegExp(r'\b(hi|hello|hey|namaste|namaskara|thanks|thank)\b')
          .hasMatch(q) ||
      q.contains('ನಮಸ್ಕಾರ') ||
      q.contains('ಧನ್ಯವಾದ');

  if (tokens.isEmpty) {
    return HelperReply(greet ? _greeting(kn) : _fallback(kn));
  }

  // Which categories does the question mention?
  final cats = <String>{};
  _categoryWords.forEach((cat, words) {
    if (tokens.any((t) => words.any((w) => t.contains(w)))) cats.add(cat);
  });

  final scored = <_Scored>[];
  for (final s in schemes) {
    final title = '${s.title} ${_lower(s.kn['title'])}'.toLowerCase();
    final desc = '${s.desc} ${_lower(s.kn['desc'])}'.toLowerCase();
    final more =
        '${s.benefits} ${s.eligibility} ${_lower(s.kn['benefits'])} ${_lower(s.kn['eligibility'])}'
            .toLowerCase();

    var score = 0;
    var titleHit = false;
    for (final t in tokens) {
      if (_has(title, t)) {
        score += 6;
        titleHit = true;
      } else if (_has(desc, t)) {
        score += 3;
      } else if (_has(more, t)) {
        score += 1;
      }
    }
    if (cats.contains(s.category)) score += 4;
    if (score > 0) scored.add(_Scored(s, score, titleHit));
  }

  if (scored.isEmpty) return HelperReply(_fallback(kn));
  scored.sort((a, b) => b.score.compareTo(a.score));

  final wantsDocs =
      _any(q, ['document', 'papers', 'proof', 'certificate', 'ದಾಖಲೆ']);
  final wantsApply = _any(q, [
    'apply',
    'how to',
    'steps',
    'register',
    'procedure',
    'ಅರ್ಜಿ',
    'ಹೇಗೆ',
    'ನೋಂದ'
  ]);
  final wantsElig = _any(q, ['eligib', 'qualify', 'who can', 'ಅರ್ಹ']);
  final wantsBenefit = _any(
      q, ['benefit', 'amount', 'how much', 'money', 'ಪ್ರಯೋಜನ', 'ಎಷ್ಟು', 'ಹಣ']);

  final top = scored.first;
  if (top.titleHit &&
      (wantsDocs || wantsApply || wantsElig || wantsBenefit)) {
    final s = top.scheme;
    final name = s.titleL(lang);
    final String body;
    if (wantsDocs) {
      body = '${kn ? '$name ಗೆ ಬೇಕಾದ ದಾಖಲೆಗಳು' : 'Documents needed for $name'}:\n${s.documentsL(lang)}';
    } else if (wantsApply) {
      final steps = s.stepsL(lang);
      final list = [
        for (var i = 0; i < steps.length; i++) '${i + 1}. ${steps[i]}'
      ].join('\n');
      body = '${kn ? '$name ಗೆ ಅರ್ಜಿ ಸಲ್ಲಿಸುವ ವಿಧಾನ' : 'How to apply for $name'}:\n$list';
    } else if (wantsElig) {
      body = '${kn ? '$name ಗೆ ಯಾರು ಅರ್ಹರು' : 'Who can get $name'}:\n${s.eligibilityL(lang)}';
    } else {
      body = '${kn ? '$name ನ ಪ್ರಯೋಜನಗಳು' : 'Benefits of $name'}:\n${s.benefitsL(lang)}';
    }
    final tip = kn
        ? '\n\nಅಧಿಕೃತ ವೆಬ್‌ಸೈಟ್ ಲಿಂಕ್‌ಗಾಗಿ ಕಾರ್ಡ್ ಒತ್ತಿ.'
        : '\n\nTap the card for the official website link.';
    return HelperReply(body + tip, [s]);
  }

  final matches = scored.take(4).map((e) => e.scheme).toList();
  final intro = kn
      ? 'ನಿಮ್ಮ ಪ್ರಶ್ನೆಗೆ ಹೊಂದುವ ಯೋಜನೆಗಳು ಇಲ್ಲಿವೆ. ಪೂರ್ಣ ವಿವರಕ್ಕಾಗಿ ಕಾರ್ಡ್ ಒತ್ತಿ.'
      : 'These schemes may match your question. Tap a card for full details.';
  return HelperReply(intro, matches);
}

String _greeting(bool kn) => kn
    ? 'ನಮಸ್ಕಾರ! ನಾನು ಜನಸೇವಾ ಸಹಾಯಕ. ಯೋಜನೆಗಳ ಬಗ್ಗೆ ಕೇಳಿ, ಉದಾಹರಣೆಗೆ "ವಿದ್ಯಾರ್ಥಿಗಳಿಗೆ ವಿದ್ಯಾರ್ಥಿವೇತನ" ಅಥವಾ "ಪಿಎಂ-ಕಿಸಾನ್‌ಗೆ ಅರ್ಜಿ ಹೇಗೆ".'
    : 'Hello! I am the Janseva helper. Ask me about schemes, for example "scholarship for students", "loan to start a business" or "how to apply for PM-KISAN".';

String _fallback(bool kn) => kn
    ? 'ಹೊಂದುವ ಯೋಜನೆ ಸಿಗಲಿಲ್ಲ. ರೈತ, ವಿದ್ಯಾರ್ಥಿ, ಮಹಿಳೆ, ಆರೋಗ್ಯ, ಮನೆ, ಉದ್ಯೋಗ ಅಥವಾ ಸಾಲ ಎಂಬ ಪದಗಳನ್ನು ಬಳಸಿ ನೋಡಿ. ರಾಜ್ಯದ ಯೋಜನೆಗಳಿಗಾಗಿ ಮುಖಪುಟದಲ್ಲಿ ನಿಮ್ಮ ರಾಜ್ಯವನ್ನು ಆರಿಸಿ.'
    : 'I could not find a matching scheme. Try words like farmer, student, women, health, housing, job or loan. To see state schemes, choose your state on the Home tab.';