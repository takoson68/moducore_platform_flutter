// File: test/core_services_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:moducore_platform_flutter/core/index.dart';

void main() {
  test('EventBusService can on/emit/off events', () {
    final EventBusService eventBus = EventBusService();
    Object? received;

    void handler(Object? payload) {
      received = payload;
    }

    eventBus.on('demo', handler);
    expect(eventBus.listenerCount('demo'), 1);

    eventBus.emit('demo', payload: 'ok');
    expect(received, 'ok');

    eventBus.off('demo', handler);
    expect(eventBus.listenerCount('demo'), 0);
  });

  test('StorageService can set/get/remove/clear values', () {
    final StorageService storage = StorageService();

    storage.set('a', 123);
    expect(storage.contains('a'), isTrue);
    expect(storage.get('a'), 123);

    storage.remove('a');
    expect(storage.contains('a'), isFalse);

    storage.set('b', 'x');
    storage.set('c', true);
    expect(storage.snapshot().length, 2);

    storage.clear();
    expect(storage.snapshot(), isEmpty);
  });

  test('AppContainer registers core capability services', () {
    final AppContainer container = AppContainer.buildDefault(projectId: 'test');

    expect(container.registry.has('event_bus'), isTrue);
    expect(container.registry.has('storage_service'), isTrue);
    expect(container.registry.has('event_bus_contract'), isTrue);
    expect(container.registry.has('storage_contract'), isTrue);
    expect(container.registry.has('auth_contract'), isTrue);
    expect(container.registry.has('api_contract'), isTrue);

    final EventBusContract eventBus = container.registry
        .resolve<EventBusContract>('event_bus_contract');
    final StorageContract storage = container.registry.resolve<StorageContract>(
      'storage_contract',
    );

    storage.set('k', 'v');
    expect(storage.get('k'), 'v');

    Object? received;
    eventBus.on('evt', (Object? payload) {
      received = payload;
    });
    eventBus.emit('evt', payload: 7);
    expect(received, 7);

    container.destroy();
  });
}
