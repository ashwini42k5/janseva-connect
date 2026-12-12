import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/schemes_store.dart';
import '../l10n/app_localizations.dart';
import '../models/scheme.dart';
import '../services/auth_service.dart';
import '../widgets/deadline_badge.dart';
import '../widgets/voice_button.dart';
import 'scheme_detail_screen.dart';
import 'state_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String query = '';
  String? selectedCategory;
  bool onlyClosing = false;

  static const categories = [
    {'name': 'Farmers', 'icon': Icons.agriculture},
    {'name': 'Students', 'icon': Icons.school},
    {'name': 'Women', 'icon': Icons.woman},
    {'name': 'Health', 'icon': Icons.health_and_safety},
    {'name': 'Housing', 'icon': Icons.home},
    {'name': 'Jobs', 'icon': Icons.work},
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Widget banner(int count) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('banner_title'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.tr('banner_sub'),
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                context.tr('schemes'),
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget stateButton(String? st) {
    final String label = (st == null || st == 'All')
        ? context.tr('select_state')
        : st;
    return ActionChip(
      avatar: const Icon(Icons.location_on, size: 18),
      label: Text(label),
      onPressed: () => showStatePicker(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: userState,
      builder: (context, st, _) {
        return ValueListenableBuilder<List<Scheme>>(
          valueListenable: schemesNotifier,
          builder: (context, allList, _) {
            final lang = Localizations.localeOf(context).languageCode;
            final kn = lang == 'kn';
            final q = query.toLowerCase();

            // Central schemes plus the schemes of the user's state.
            final schemes = allList
                .where((s) => s.state == 'All' || s.state == st)
                .toList();

            final results = schemes.where((s) {
              final catOk =
                  selectedCategory == null || s.category == selectedCategory;
              final queryOk = s.title.toLowerCase().contains(q) ||
                  s.titleL(lang).toLowerCase().contains(q);
              final closingOk = !onlyClosing || s.closingSoon;
              return catOk && queryOk && closingOk;
            }).toList();

            return Scaffold(
              appBar: AppBar(
                title: Text(context.tr('app_name')),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.logout),
                    tooltip: context.tr('logout'),
                    onPressed: () => AuthService().signOut(),
                  ),
                ],
              ),
              body: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  banner(schemes.length),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      stateButton(st),
                      FilterChip(
                        avatar: const Icon(Icons.timer, size: 18),
                        label: Text(kn ? 'ಶೀಘ್ರ ಮುಕ್ತಾಯ' : 'Closing soon'),
                        selected: onlyClosing,
                        onSelected: (v) => setState(() => onlyClosing = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => query = v),
                    decoration: InputDecoration(
                      hintText: context.tr('search_schemes'),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: VoiceButton(
                        onText: (t) {
                          _searchCtrl.text = t;
                          _searchCtrl.selection = TextSelection.collapsed(
                              offset: _searchCtrl.text.length);
                          setState(() => query = t);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    context.tr('categories'),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  GridView.extent(
                    maxCrossAxisExtent: 130,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: categories.map((c) {
                      final name = c['name'] as String;
                      final selected = selectedCategory == name;
                      return Card(
                        color: selected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : null,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => setState(
                              () => selectedCategory = selected ? null : name),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                c['icon'] as IconData,
                                size: 32,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(height: 8),
                              Text(context.tr('cat_$name')),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    selectedCategory == null
                        ? context.tr('all_schemes')
                        : '${context.tr('category')}: ${context.tr('cat_$selectedCategory')}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  if (allList.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (results.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(child: Text(context.tr('no_schemes'))),
                    ),
                  ...results.map(
                    (s) => Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        title: Text(
                          s.titleL(lang),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.state == 'All'
                                  ? s.descL(lang)
                                  : '${s.state} · ${s.descL(lang)}',
                            ),
                            DeadlineBadge(scheme: s, compact: true),
                          ],
                        ),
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
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }
}