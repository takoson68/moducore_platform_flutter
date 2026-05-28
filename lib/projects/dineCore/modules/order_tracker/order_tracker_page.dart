// File: lib/projects/dineCore/modules/order_tracker/order_tracker_page.dart

import 'package:flutter/material.dart';

import '../../services/index.dart';

class OrderTrackerPage extends StatelessWidget {
  const OrderTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DineCoreGuestOrderingFlow flow = DineCoreGuestFlowScope.of(context);

    return AnimatedBuilder(
      animation: flow,
      builder: (BuildContext context, _) {
        final DineCoreSubmittedOrder? order = flow.submittedOrder;
        if (order == null) {
          return const Text('尚未送出訂單。');
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              order.orderId,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('桌號 ${order.tableCode}，狀態：已送單'),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: <Widget>[
                  for (final DineCoreCartLine line in order.lines)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(line.item.name),
                      subtitle: Text('數量 ${line.quantity}'),
                      trailing: Text('\$${line.subtotal}'),
                    ),
                ],
              ),
            ),
            Text(
              '合計：\$${order.total}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        );
      },
    );
  }
}
