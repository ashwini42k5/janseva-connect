import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../data/states.dart';
import '../models/scheme.dart';
import '../services/admin_service.dart';

class SchemeFormScreen extends StatefulWidget {
  final Scheme? existing;
  const SchemeFormScreen({super.key, this.existing});

  @override
  State<SchemeFormScreen> createState() => _SchemeFormScreenState();
}

class _SchemeFormScreenState extends State<SchemeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  static const categories = [
    'Farmers',
    'Students',
    'Women',
    'Health',
    'Housing',
    'Jobs',
  ];

  late final TextEditingController _title;
  late final TextEditingController _desc;
  late final TextEditingController _benefits;
  late final TextEditingController _eligibility;
  late final TextEditingController _documents;
  late final TextEditingController _steps;
  late final TextEditingController _url;
  late final TextEditingController _knTitle;
  late final TextEditingController _knDesc;
  late final TextEditingController _knBenefits;
  late final TextEditingController _knEligibility;
  late final TextEditingController _knDocuments;
  late final TextEditingController _knSteps;

  String category = 'Farmers';
  String level = 'Central';
  String state = 'Karnataka';
    bool saving = false;
  String deadline = '';

  @override
  void initState() {
    super.initState();
    final s = widget.existing;
    final kn = s?.kn ?? <String, dynamic>{};

    String knText(String key) {
      final v = kn[key];
      return v is String ? v : '';
    }

    _title = TextEditingController(text: s?.title ?? '');
    _desc = TextEditingController(text: s?.desc ?? '');
    _benefits = TextEditingController(text: s?.benefits ?? '');
    _eligibility = TextEditingController(text: s?.eligibility ?? '');
    _documents = TextEditingController(text: s?.documents ?? '');
    _steps = TextEditingController(text: s?.steps.join('\n') ?? '');
    _url = TextEditingController(text: s?.url ?? 'https://');
    _knTitle = TextEditingController(text: knText('title'));
    _knDesc = TextEditingController(text: knText('desc'));
    _knBenefits = TextEditingController(text: knText('benefits'));
    _knEligibility = TextEditingController(text: knText('eligibility'));
    _knDocuments = TextEditingController(text: knText('documents'));
    _knSteps = TextEditingController(
      text: kn['steps'] is List ? (kn['steps'] as List).join('\n') : '',
    );

    if (s != null) {
      category = categories.contains(s.category) ? s.category : categories.first;
      level = s.level == 'State' ? 'State' : 'Central';
      deadline = s.deadline;
      if (s.state != 'All' && indianStates.contains(s.state)) {
        state = s.state;
      }
    }
  }

  @override
  void dispose() {
    for (final c in [
      _title,
      _desc,
      _benefits,
      _eligibility,
      _documents,
      _steps,
      _url,
      _knTitle,
      _knDesc,
      _knBenefits,
      _knEligibility,
      _knDocuments,
      _knSteps,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  List<String> lines(String text) => text
      .split('\n')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => saving = true);

    final title = _title.text.trim();
    final stateValue = level == 'Central' ? 'All' : state;

    final kn = <String, dynamic>{};
    if (_knTitle.text.trim().isNotEmpty) kn['title'] = _knTitle.text.trim();
    if (_knDesc.text.trim().isNotEmpty) kn['desc'] = _knDesc.text.trim();
    if (_knBenefits.text.trim().isNotEmpty) {
      kn['benefits'] = _knBenefits.text.trim();
    }
    if (_knEligibility.text.trim().isNotEmpty) {
      kn['eligibility'] = _knEligibility.text.trim();
    }
    if (_knDocuments.text.trim().isNotEmpty) {
      kn['documents'] = _knDocuments.text.trim();
    }
    if (lines(_knSteps.text).isNotEmpty) kn['steps'] = lines(_knSteps.text);

    final data = <String, dynamic>{
      'title': title,
      'category': category,
      'level': level,
      'state': stateValue,
      'deadline': deadline,
      'desc': _desc.text.trim(),
      'benefits': _benefits.text.trim(),
      'eligibility': _eligibility.text.trim(),
      'documents': _documents.text.trim(),
      'steps': lines(_steps.text),
      'url': _url.text.trim(),
      'kn': kn,
    };

    try {
      final col = FirebaseFirestore.instance.collection('schemes');
      final newId = schemeDocId(title, stateValue);
      await col.doc(newId).set(data);

      // If the title or state changed, remove the old document.
      final old = widget.existing;
      if (old != null) {
        final oldId = schemeDocId(old.title, old.state);
        if (oldId != newId) await col.doc(oldId).delete();
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save. Check your internet and admin access.'),
        ),
      );
    }
  }

  Widget field(
    TextEditingController c,
    String label, {
    int lines = 1,
    bool required = false,
    String? hint,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        minLines: lines,
        maxLines: lines == 1 ? 1 : lines + 4,
        decoration: InputDecoration(labelText: label, hintText: hint),
        validator: validator ??
            (required
                ? (v) =>
                    (v == null || v.trim().isEmpty) ? 'This field is required' : null
                : null),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Edit scheme' : 'Add scheme')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            field(_title, 'Title (English)', required: true),
            if (editing)
              const Padding(
                padding: EdgeInsets.only(bottom: 14),
                child: Text(
                  'Tip: avoid changing the English title. Users\' saved lists use it.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            DropdownButtonFormField<String>(
              initialValue: category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => category = v ?? category),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: level,
              decoration: const InputDecoration(labelText: 'Level'),
              items: const [
                DropdownMenuItem(
                    value: 'Central', child: Text('Central (all states)')),
                DropdownMenuItem(
                    value: 'State', child: Text('State (one state only)')),
              ],
              onChanged: (v) => setState(() => level = v ?? level),
            ),
            const SizedBox(height: 14),
            if (level == 'State') ...[
              DropdownButtonFormField<String>(
                initialValue: state,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'State'),
                items: indianStates
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => state = v ?? state),
              ),
              const SizedBox(height: 14),
            ],
                        ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: const Text('Last date to apply (optional)'),
              subtitle: Text(deadline.isEmpty ? 'Not set' : deadline),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (deadline.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: 'Clear date',
                      onPressed: () => setState(() => deadline = ''),
                    ),
                  IconButton(
                    icon: const Icon(Icons.calendar_month),
                    tooltip: 'Pick date',
                    onPressed: () async {
                      final now = DateTime.now();
                      final first = DateTime(now.year - 1);
                      var initial = DateTime.tryParse(deadline) ?? now;
                      if (initial.isBefore(first)) initial = now;
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: initial,
                        firstDate: first,
                        lastDate: DateTime(now.year + 10),
                      );
                      if (picked != null) {
                        final m = picked.month.toString().padLeft(2, '0');
                        final d = picked.day.toString().padLeft(2, '0');
                        setState(() => deadline = '${picked.year}-$m-$d');
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            field(_desc, 'Short description', required: true),
            field(_benefits, 'Benefits', lines: 3, required: true),
            field(_eligibility, 'Eligibility', lines: 3, required: true),
            field(_documents, 'Documents needed', lines: 2, required: true),
            field(
              _steps,
              'How to apply (one step per line)',
              lines: 4,
              validator: (v) =>
                  lines(v ?? '').isEmpty ? 'Add at least one step' : null,
            ),
            field(
              _url,
              'Official website link',
              validator: (v) {
                final t = (v ?? '').trim();
                if (!t.startsWith('https://') || t.length < 12) {
                  return 'Enter a link starting with https://';
                }
                return null;
              },
            ),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: const Text('Kannada text (optional)'),
              subtitle: const Text('Leave empty to show English'),
              childrenPadding: const EdgeInsets.only(top: 8),
              children: [
                field(_knTitle, 'Title (Kannada)'),
                field(_knDesc, 'Short description (Kannada)'),
                field(_knBenefits, 'Benefits (Kannada)', lines: 3),
                field(_knEligibility, 'Eligibility (Kannada)', lines: 3),
                field(_knDocuments, 'Documents needed (Kannada)', lines: 2),
                field(_knSteps, 'How to apply (Kannada, one step per line)',
                    lines: 4),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: saving ? null : save,
                child: saving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Save scheme'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}