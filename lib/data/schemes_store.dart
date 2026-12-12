import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/scheme.dart';
import 'schemes_data.dart';
import 'schemes_kn.dart';
import 'schemes_state_data.dart';

final ValueNotifier<List<Scheme>> schemesNotifier = ValueNotifier([]);

StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _schemesSub;

// Listen to the "schemes" collection in Firestore.
void startSchemesListener() {
  if (_schemesSub != null) return;
  _schemesSub = FirebaseFirestore.instance
      .collection('schemes')
      .snapshots()
      .listen((snap) {
    final list = snap.docs.map((d) => Scheme.fromMap(d.data())).toList();
    list.sort((a, b) => a.title.compareTo(b.title));
    schemesNotifier.value = list;
  });
}

// ONE-TIME: uploads the sample schemes (central + state) to Firestore.
Future<void> seedSchemes() async {
  final col = FirebaseFirestore.instance.collection('schemes');
  final kn = <String, Map<String, dynamic>>{...knData, ...knStateData};
  final all = <Scheme>[...allSchemes, ...stateSchemes];

  for (final s in all) {
    final base = s.title.replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
    final id = s.state == 'All' ? base : '${s.state}_$base';
    await col.doc(id).set({...s.toMap(), 'kn': kn[s.title] ?? {}});
  }
}