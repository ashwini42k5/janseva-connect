import 'package:flutter/material.dart';
import '../data/saved_store.dart';
import '../data/schemes_store.dart';
import '../l10n/app_localizations.dart';
import '../models/scheme.dart';
import '../services/eligibility_checker.dart';
import 'scheme_detail_screen.dart';
import 'state_picker.dart';

class EligibilityScreen extends StatefulWidget {
  const EligibilityScreen({super.key});

  @override
  State<EligibilityScreen> createState() => _EligibilityScreenState();
}

class _EligibilityScreenState extends State<EligibilityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _age = TextEditingController();
  final _income = TextEditingController();

  String gender = 'Male';
  String occupation = 'Student';
  String area = 'Urban';
  bool noPuccaHouse = false;
  bool hasGirlChild = false;
  bool isScSt = false;
  bool isFamilyHead = false;
  String rationCard = 'None';
  bool isUnemployedGrad = false;
  List<Scheme>? results;

  static const occupations = [
    'Student',
    'Farmer',
    'Self-employed',
    'Job seeker',
    'Homemaker',
    'Other',
  ];

  static const rationCards = ['None', 'APL', 'BPL'];

  @override
  void dispose() {
    _age.dispose();
    _income.dispose();
    super.dispose();
  }

  void check() {
    if (!_formKey.currentState!.validate()) return;
    final st = userState.value;
    final stateName = (st == null || st == 'All') ? null : st;
    final showStateQs = stateName != null && statesWithRules.contains(stateName);

    final profile = UserProfile(
      age: int.parse(_age.text.trim()),
      gender: gender,
      occupation: occupation,
      income: int.parse(_income.text.trim()),
      area: area,
      noPuccaHouse: noPuccaHouse,
      hasGirlChildUnder10: hasGirlChild,
      isScSt: isScSt,
      state: stateName,
      isFamilyHead: showStateQs && gender == 'Female' && isFamilyHead,
      rationCard: showStateQs ? rationCard : 'None',
      isUnemployedGrad: showStateQs && isUnemployedGrad,
    );
    setState(() {
      results = eligibleSchemes(profile, schemesNotifier.value);
    });
  }

  Widget label(String text) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
      );

  String rcLabel(BuildContext context, String rc) {
    switch (rc) {
      case 'APL':
        return context.tr('rc_apl');
      case 'BPL':
        return context.tr('rc_bpl');
      default:
        return context.tr('rc_none');
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;

    return ValueListenableBuilder<String?>(
      valueListenable: userState,
      builder: (context, st, _) {
        final hasState = st != null && st != 'All';
        final showStateQs = hasState && statesWithRules.contains(st);

        return Scaffold(
          appBar: AppBar(title: Text(context.tr('elig_title'))),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(context.tr('elig_intro')),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: ActionChip(
                  avatar: const Icon(Icons.location_on, size: 18),
                  label: Text(hasState ? st : context.tr('select_state')),
                  onPressed: () => showStatePicker(context),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.tr('elig_state_hint'),
                style: const TextStyle(fontSize: 12, color: Color(0xFF7A7A7A)),
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    label(context.tr('age')),
                    TextFormField(
                      controller: _age,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: context.tr('age_hint'),
                      ),
                      validator: (v) {
                        final n = int.tryParse((v ?? '').trim());
                        if (n == null || n < 1 || n > 120) {
                          return context.tr('age_err');
                        }
                        return null;
                      },
                    ),
                    label(context.tr('gender')),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                            value: 'Male', label: Text(context.tr('male'))),
                        ButtonSegment(
                            value: 'Female', label: Text(context.tr('female'))),
                        ButtonSegment(
                            value: 'Other', label: Text(context.tr('other'))),
                      ],
                      selected: {gender},
                      onSelectionChanged: (s) =>
                          setState(() => gender = s.first),
                    ),
                    label(context.tr('occupation')),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: occupations
                          .map((o) => ChoiceChip(
                                label: Text(context.tr('occ_$o')),
                                selected: occupation == o,
                                onSelected: (_) =>
                                    setState(() => occupation = o),
                              ))
                          .toList(),
                    ),
                    label(context.tr('income')),
                    TextFormField(
                      controller: _income,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: context.tr('income_hint'),
                      ),
                      validator: (v) {
                        final n = int.tryParse((v ?? '').trim());
                        if (n == null || n < 0) {
                          return context.tr('income_err');
                        }
                        return null;
                      },
                    ),
                    label(context.tr('area')),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment(
                            value: 'Urban', label: Text(context.tr('urban'))),
                        ButtonSegment(
                            value: 'Rural', label: Text(context.tr('rural'))),
                      ],
                      selected: {area},
                      onSelectionChanged: (s) =>
                          setState(() => area = s.first),
                    ),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('no_pucca')),
                      value: noPuccaHouse,
                      onChanged: (v) => setState(() => noPuccaHouse = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('girl_child')),
                      value: hasGirlChild,
                      onChanged: (v) => setState(() => hasGirlChild = v),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(context.tr('sc_st')),
                      value: isScSt,
                      onChanged: (v) => setState(() => isScSt = v),
                    ),
                    if (showStateQs) ...[
                      const Divider(height: 32),
                      Text(
                        '${context.tr('state_questions')} ($st)',
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      label(context.tr('ration_card')),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: rationCards
                            .map((rc) => ChoiceChip(
                                  label: Text(rcLabel(context, rc)),
                                  selected: rationCard == rc,
                                  onSelected: (_) =>
                                      setState(() => rationCard = rc),
                                ))
                            .toList(),
                      ),
                      if (gender == 'Female')
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(context.tr('family_head')),
                          value: isFamilyHead,
                          onChanged: (v) => setState(() => isFamilyHead = v),
                        ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(context.tr('unemployed_grad')),
                        value: isUnemployedGrad,
                        onChanged: (v) =>
                            setState(() => isUnemployedGrad = v),
                      ),
                    ],
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: check,
                        child: Text(context.tr('check_btn')),
                      ),
                    ),
                  ],
                ),
              ),
              if (results != null) ...[
                const SizedBox(height: 24),
                Text(
                  results!.isEmpty
                      ? context.tr('no_match')
                      : '${context.tr('match_count')}: ${results!.length}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...results!.map((s) => Card(
                      child: ListTile(
                        title: Text(s.titleL(lang)),
                        subtitle: Text(
                          s.state == 'All'
                              ? s.descL(lang)
                              : '${s.state} · ${s.descL(lang)}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => SchemeDetailScreen(scheme: s)),
                        ),
                      ),
                    )),
                const SizedBox(height: 8),
                Text(
                  context.tr('elig_note'),
                  style: const TextStyle(
                      fontSize: 12, color: Color(0xFF7A7A7A)),
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}