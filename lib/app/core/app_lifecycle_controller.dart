import 'package:flutter/widgets.dart';

class AppLifecycleController with WidgetsBindingObserver {
  bool isAppActive = true;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    isAppActive = state == AppLifecycleState.resumed;
    super.didChangeAppLifecycleState(state);
  }
}
