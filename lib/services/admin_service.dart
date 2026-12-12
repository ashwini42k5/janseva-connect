import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

final ValueNotifier<bool> isAdmin = ValueNotifier(false);
String? _checkedUid;

// Checks whether the logged-in user is listed in the "admins" collection.
Future<void> checkAdmin() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    _checkedUid = null;
    isAdmin.value = false;
    return;
  }
  if (_checkedUid == user.uid) return;
  _checkedUid = user.uid;
  try {
    final snap = await FirebaseFirestore.instance
        .collection('admins')
        .doc(user.uid)
        .get();
    isAdmin.value = snap.exists;
  } catch (_) {
    isAdmin.value = false;
  }
}

void clearAdmin() {
  _checkedUid = null;
  isAdmin.value = false;
}

// Same document ID rule as the upload code in schemes_store.dart.
String schemeDocId(String title, String state) {
  final base = title.replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
  return state == 'All' ? base : '${state}_$base';
}