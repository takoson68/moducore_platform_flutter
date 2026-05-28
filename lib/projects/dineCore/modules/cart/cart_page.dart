// File: lib/projects/dineCore/modules/cart/cart_page.dart

import 'package:flutter/material.dart';

import '../../services/index.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DineCoreGuestOrderingFlow flow = DineCoreGuestFlowScope.of(context);

    return AnimatedBuilder(
      animation: flow,
      builder: (BuildContext context, _) {
        if (flow.cartLines.isEmpty) {
          return const Text('購物車目前沒有餐點。');
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: ListView.separated(
                itemCount: flow.cartLines.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (BuildContext context, int index) {
                  final DineCoreCartLine line = flow.cartLines[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(line.item.name),
                    subtitle: Text('數量 ${line.quantity}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text('\$${line.subtotal}'),
                        IconButton(
                          onPressed: () => flow.removeOne(line.item.id),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '本批合計：\$${flow.cartTotal}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        );
      },
    );
  }
}
