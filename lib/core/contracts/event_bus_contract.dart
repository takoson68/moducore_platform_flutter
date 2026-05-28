// File: lib/core/contracts/event_bus_contract.dart

typedef EventHandler = void Function(Object? payload);

abstract interface class EventBusContract {
  void on(String event, EventHandler handler);

  void off(String event, EventHandler handler);

  void emit(String event, {Object? payload});
}
