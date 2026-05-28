// File: lib/projects/dineCore/services/guest_ordering_flow.dart

import 'package:flutter/widgets.dart';

class DineCoreMenuItem {
  const DineCoreMenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
  });

  final String id;
  final String name;
  final int price;
  final String category;
}

class DineCoreCartLine {
  const DineCoreCartLine({required this.item, required this.quantity});

  final DineCoreMenuItem item;
  final int quantity;

  int get subtotal => item.price * quantity;

  DineCoreCartLine copyWith({int? quantity}) {
    return DineCoreCartLine(item: item, quantity: quantity ?? this.quantity);
  }
}

class DineCoreSubmittedOrder {
  const DineCoreSubmittedOrder({
    required this.orderId,
    required this.tableCode,
    required this.lines,
    required this.total,
  });

  final String orderId;
  final String tableCode;
  final List<DineCoreCartLine> lines;
  final int total;
}

class DineCoreGuestOrderingFlow extends ChangeNotifier {
  final List<DineCoreMenuItem> _menuItems = const <DineCoreMenuItem>[
    DineCoreMenuItem(
      id: 'beef-noodle',
      name: '紅燒牛肉麵',
      price: 180,
      category: '主餐',
    ),
    DineCoreMenuItem(
      id: 'pork-rice',
      name: '滷肉飯套餐',
      price: 120,
      category: '主餐',
    ),
    DineCoreMenuItem(id: 'tofu', name: '涼拌豆腐', price: 60, category: '小菜'),
    DineCoreMenuItem(id: 'tea', name: '冷泡茶', price: 45, category: '飲品'),
  ];

  final List<DineCoreCartLine> _cartLines = <DineCoreCartLine>[];
  String _tableCode = 'A01';
  bool _entryReady = false;
  DineCoreSubmittedOrder? _submittedOrder;
  int _nextOrderNumber = 1;

  List<DineCoreMenuItem> get menuItems =>
      List<DineCoreMenuItem>.unmodifiable(_menuItems);

  List<DineCoreCartLine> get cartLines =>
      List<DineCoreCartLine>.unmodifiable(_cartLines);

  String get tableCode => _tableCode;

  bool get entryReady => _entryReady;

  DineCoreSubmittedOrder? get submittedOrder => _submittedOrder;

  int get cartTotal {
    return _cartLines.fold<int>(
      0,
      (int total, DineCoreCartLine line) => total + line.subtotal,
    );
  }

  int get cartItemCount {
    return _cartLines.fold<int>(
      0,
      (int count, DineCoreCartLine line) => count + line.quantity,
    );
  }

  bool get canCheckout => _entryReady && _cartLines.isNotEmpty;

  void enterTable(String tableCode) {
    final String normalized = tableCode.trim().isEmpty
        ? 'A01'
        : tableCode.trim();
    _tableCode = normalized;
    _entryReady = true;
    notifyListeners();
  }

  void addItem(String itemId) {
    final DineCoreMenuItem item = _menuItems.firstWhere(
      (DineCoreMenuItem entry) => entry.id == itemId,
    );
    final int index = _cartLines.indexWhere(
      (DineCoreCartLine line) => line.item.id == itemId,
    );
    if (index == -1) {
      _cartLines.add(DineCoreCartLine(item: item, quantity: 1));
    } else {
      final DineCoreCartLine current = _cartLines[index];
      _cartLines[index] = current.copyWith(quantity: current.quantity + 1);
    }
    notifyListeners();
  }

  void removeOne(String itemId) {
    final int index = _cartLines.indexWhere(
      (DineCoreCartLine line) => line.item.id == itemId,
    );
    if (index == -1) {
      return;
    }

    final DineCoreCartLine current = _cartLines[index];
    if (current.quantity <= 1) {
      _cartLines.removeAt(index);
    } else {
      _cartLines[index] = current.copyWith(quantity: current.quantity - 1);
    }
    notifyListeners();
  }

  DineCoreSubmittedOrder? submitOrder() {
    if (!canCheckout) {
      return null;
    }

    final DineCoreSubmittedOrder order = DineCoreSubmittedOrder(
      orderId: 'MOCK-${_nextOrderNumber.toString().padLeft(4, '0')}',
      tableCode: _tableCode,
      lines: List<DineCoreCartLine>.unmodifiable(_cartLines),
      total: cartTotal,
    );
    _nextOrderNumber += 1;
    _submittedOrder = order;
    _cartLines.clear();
    notifyListeners();
    return order;
  }
}

class DineCoreGuestFlowScope
    extends InheritedNotifier<DineCoreGuestOrderingFlow> {
  const DineCoreGuestFlowScope({
    super.key,
    required DineCoreGuestOrderingFlow flow,
    required super.child,
  }) : super(notifier: flow);

  static DineCoreGuestOrderingFlow of(BuildContext context) {
    final DineCoreGuestFlowScope? scope = context
        .dependOnInheritedWidgetOfExactType<DineCoreGuestFlowScope>();
    if (scope?.notifier == null) {
      throw StateError('DineCoreGuestFlowScope not found.');
    }
    return scope!.notifier!;
  }
}
