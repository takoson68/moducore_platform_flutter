// File: lib/core/services/event_bus_service.dart

import '../contracts/index.dart';

class EventBusService implements EventBusContract {
  final Map<String, List<EventHandler>> _listeners =
      <String, List<EventHandler>>{};

  @override
  void on(String event, EventHandler handler) {
    final List<EventHandler> handlers = _listeners.putIfAbsent(
      event,
      () => <EventHandler>[],
    );
    if (!handlers.contains(handler)) {
      handlers.add(handler);
    }
  }

  @override
  void off(String event, EventHandler handler) {
    final List<EventHandler>? handlers = _listeners[event];
    if (handlers == null) {
      return;
    }
    handlers.remove(handler);
    if (handlers.isEmpty) {
      _listeners.remove(event);
    }
  }

  @override
  void emit(String event, {Object? payload}) {
    final List<EventHandler>? handlers = _listeners[event];
    if (handlers == null || handlers.isEmpty) {
      return;
    }

    for (final EventHandler handler in List<EventHandler>.from(handlers)) {
      handler(payload);
    }
  }

  int listenerCount(String event) {
    final List<EventHandler>? handlers = _listeners[event];
    return handlers?.length ?? 0;
  }

  void clearAll() {
    _listeners.clear();
  }
}
