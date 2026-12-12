import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

final ValueNotifier<Set<String>> savedSchemes = ValueNotifier({});
final ValueNotifier<String?> userState = ValueNotifier(null);

StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sub;

DocumentReference<Map<String, dynamic>>? _userDoc() {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return null;
  return FirebaseFirestore.instance.collection('users').doc(user.uid);
}

// Start listening to this user's saved schemes and chosen state.
void startSavedListener() {
  _sub?.cancel();
  final doc = _userDoc();
  if (doc == null) return;
  _sub = doc.snapshots().listen(
    (snap) {
      final data = snap.data();
      savedSchemes.value = List<String>.from(data?['saved'] ?? []).toSet();
      userState.value = data?['state'] as String?;
    },
    onError: (_) {
      // Ignore listener errors (for example right after logout).
    },
  );
}

// Stop listening and clear (used on logout).
void stopSavedListener() {
  _sub?.cancel();
  _sub = null;
  savedSchemes.value = {};
  userState.value = null;
}

// Returns true on success, false on failure.
Future<bool> toggleSaved(String title) async {
  final doc = _userDoc();
  if (doc == null) return false;
  final isSaved = savedSchemes.value.contains(title);
  try {
    await doc.set({
      'saved': isSaved
          ? FieldValue.arrayRemove([title])
          : FieldValue.arrayUnion([title]),
    }, SetOptions(merge: true));
    return true;
  } catch (_) {
    return false;
  }
}

// Saves the user's state. Use 'All' for "no state, central schemes only".
Future<bool> setUserState(String state) async {
  final doc = _userDoc();
  if (doc == null) return false;
  try {
    await doc.set({'state': state}, SetOptions(merge: true));
    return true;
  } catch (_) {
    return false;
  }
}