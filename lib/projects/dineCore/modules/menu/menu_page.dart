// File: lib/projects/dineCore/modules/menu/menu_page.dart

import 'package:flutter/material.dart';

import '../../services/index.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DineCoreGuestOrderingFlow flow = DineCoreGuestFlowScope.of(context);

    return AnimatedBuilder(
      animation: flow,
      builder: (BuildContext context, _) {
        return ListView.separated(
          itemCount: flow.menuItems.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (BuildContext context, int index) {
            final DineCoreMenuItem item = flow.menuItems[index];
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.name),
              subtitle: Text(item.category),
              trailing: FilledButton.tonalIcon(
                onPressed: flow.entryReady ? () => flow.addItem(item.id) : null,
                icon: const Icon(Icons.add_shopping_cart),
                label: Text('\$${item.price}'),
              ),
            );
          },
        );
      },
    );
  }
}
