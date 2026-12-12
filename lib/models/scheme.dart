// Schemes closing within this many days get a "Closing soon" badge.
const int closingSoonDays = 15;

class Scheme {
  final String title;
  final String category;
  final String level;
  final String state; // 'All' for central schemes, or a state name
  final String desc;
  final String benefits;
  final String eligibility;
  final String documents;
  final List<String> steps;
  final String url;
  final String deadline; // 'yyyy-MM-dd', or '' when there is no last date
  final Map<String, dynamic> kn;

  const Scheme({
    required this.title,
    required this.category,
    required this.level,
    required this.desc,
    required this.benefits,
    required this.eligibility,
    required this.documents,
    required this.steps,
    required this.url,
    this.state = 'All',
    this.deadline = '',
    this.kn = const {},
  });

  factory Scheme.fromMap(Map<String, dynamic> m) => Scheme(
        title: m['title'] ?? '',
        category: m['category'] ?? '',
        level: m['level'] ?? 'Central',
        state: m['state'] ?? 'All',
        desc: m['desc'] ?? '',
        benefits: m['benefits'] ?? '',
        eligibility: m['eligibility'] ?? '',
        documents: m['documents'] ?? '',
        steps: List<String>.from(m['steps'] ?? []),
        url: m['url'] ?? '',
        deadline: (m['deadline'] ?? '').toString(),
        kn: Map<String, dynamic>.from(m['kn'] ?? {}),
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'category': category,
        'level': level,
        'state': state,
        'desc': desc,
        'benefits': benefits,
        'eligibility': eligibility,
        'documents': documents,
        'steps': steps,
        'url': url,
        'deadline': deadline,
        'kn': kn,
      };

  // Days left until the last date (negative if it has passed), or null.
  int? get daysLeft {
    final d = DateTime.tryParse(deadline);
    if (d == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return DateTime(d.year, d.month, d.day).difference(today).inDays;
  }

  bool get closingSoon {
    final d = daysLeft;
    return d != null && d >= 0 && d <= closingSoonDays;
  }

  String _pick(String lang, String key, String en) {
    if (lang == 'kn') {
      final v = kn[key];
      if (v is String && v.trim().isNotEmpty) return v;
    }
    return en;
  }

  String titleL(String lang) => _pick(lang, 'title', title);
  String descL(String lang) => _pick(lang, 'desc', desc);
  String benefitsL(String lang) => _pick(lang, 'benefits', benefits);
  String eligibilityL(String lang) =>
      _pick(lang, 'eligibility', eligibility);
  String documentsL(String lang) => _pick(lang, 'documents', documents);

  List<String> stepsL(String lang) {
    if (lang == 'kn') {
      final v = kn['steps'];
      if (v is List && v.isNotEmpty) {
        return v.map((e) => e.toString()).toList();
      }
    }
    return steps;
  }
}