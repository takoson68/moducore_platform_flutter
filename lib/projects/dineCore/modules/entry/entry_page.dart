// File: lib/projects/dineCore/modules/entry/entry_page.dart

import 'package:flutter/material.dart';

import '../../services/index.dart';

class EntryPage extends StatelessWidget {
  const EntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DineCoreGuestOrderingFlow flow = DineCoreGuestFlowScope.of(context);

    return AnimatedBuilder(
      animation: flow,
      builder: (BuildContext context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '桌號 ${flow.tableCode}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              flow.entryReady ? '已建立顧客點餐 session。' : '建立顧客點餐 session，開始本桌點餐。',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => flow.enterTable('A01'),
              icon: const Icon(Icons.qr_code_2),
              label: Text(flow.entryReady ? '重新確認桌號' : '進入 A01 桌'),
            ),
          ],
        );
      },
    );
  }
}
