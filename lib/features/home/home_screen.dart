import 'package:flutter/material.dart';

import '../../core/empty_message.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const EmptyMessage('Your totals and next renewals will show here.'),
    );
  }
}
