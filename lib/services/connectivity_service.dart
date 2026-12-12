import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';

final ValueNotifier<bool> offline = ValueNotifier(false);

void startConnectivityWatch() {
  Connectivity().checkConnectivity().then((r) {
    offline.value = r.contains(ConnectivityResult.none);
  });
  Connectivity().onConnectivityChanged.listen((r) {
    offline.value = r.contains(ConnectivityResult.none);
  });
}