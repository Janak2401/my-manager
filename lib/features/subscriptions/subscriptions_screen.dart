import 'package:flutter/material.dart';

import '../../core/empty_message.dart';

class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subscriptions')),
      body: const EmptyMessage('No subscriptions yet.'),
    );
  }
}
