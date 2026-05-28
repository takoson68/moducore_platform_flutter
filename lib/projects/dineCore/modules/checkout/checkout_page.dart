// File: lib/projects/dineCore/modules/checkout/checkout_page.dart

import 'package:flutter/material.dart';

import '../../services/index.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DineCoreGuestOrderingFlow flow = DineCoreGuestFlowScope.of(context);

    return AnimatedBuilder(
      animation: flow,
      builder: (BuildContext context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('桌號 ${flow.tableCode}'),
            const SizedBox(height: 8),
            Text('本批餐點 ${flow.cartItemCount} 項，合計 \$${flow.cartTotal}'),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: flow.canCheckout ? flow.submitOrder : null,
              icon: const Icon(Icons.receipt_long),
              label: const Text('確認本批餐點並送單'),
            ),
            const SizedBox(height: 16),
            if (flow.submittedOrder != null)
              Text('已送出 ${flow.submittedOrder!.orderId}，可到訂單追蹤查看。'),
          ],
        );
      },
    );
  }
}
