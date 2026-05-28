// File: lib/core/runtime/world_lifecycle_observer.dart

import 'package:flutter/widgets.dart';

import '../../world.dart';

class WorldLifecycleObserver extends StatefulWidget {
  const WorldLifecycleObserver({super.key, required this.child});

  final Widget child;

  @override
  State<WorldLifecycleObserver> createState() => _WorldLifecycleObserverState();
}

class _WorldLifecycleObserverState extends State<WorldLifecycleObserver>
    with WidgetsBindingObserver {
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
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        World.markBackground();
      case AppLifecycleState.resumed:
        World.markResumed();
      case AppLifecycleState.detached:
        World.markTerminating();
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
