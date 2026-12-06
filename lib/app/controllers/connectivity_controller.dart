import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../../system/helpers/log_cat.dart';

class ConnectivityController extends GetxController {
  late StreamSubscription<List<ConnectivityResult>> _subscription;
  var connectivityResult = Rxn<ConnectivityResult>();

  @override
  void onInit() {
    super.onInit();

    _subscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> results) {
      // connectivity_plus 6+ reports every active connection type.
      connectivityResult.value =
          results.isEmpty ? ConnectivityResult.none : results.first;
    });
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}
