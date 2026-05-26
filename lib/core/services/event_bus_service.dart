// File: lib/core/services/event_bus_service.dart
typedef EventHandler = void Function(Object? payload);

class EventBusService {
  final Map<String, List<EventHandler>> _listeners =
      <String, List<EventHandler>>{};

  void on(String event, EventHandler handler) {
    final List<EventHandler> handlers =
        _listeners.putIfAbsent(event, () => <EventHandler>[]);
    if (!handlers.contains(handler)) {
      handlers.add(handler);
    }
  }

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
