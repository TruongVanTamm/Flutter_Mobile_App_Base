import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class LifecycleWatcherState<T extends ConsumerStatefulWidget>
    extends ConsumerState<T>
    with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return const SizedBox();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        debugPrint('--- app resumed ---');
        onResumed();
        break;
      case AppLifecycleState.inactive:
        debugPrint('--- app inactive ---');
        onInactive();
        break;
      case AppLifecycleState.paused:
        debugPrint('--- app paused ---');
        onPaused();
        break;
      case AppLifecycleState.detached:
        debugPrint('--- app detached ---');
        onDetached();
        break;
      case AppLifecycleState.hidden:
        debugPrint('--- app hidden ---');
        onHidden();
        break;
    }
  }

  @protected
  void onResumed() {}

  @protected
  void onPaused() {}

  @protected
  void onInactive() {}

  @protected
  void onDetached() {}

  @protected
  void onHidden() {}
}
