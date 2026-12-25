import '../../data/lists_store.dart';

extension ListText on ListKind {
  String get title => switch (this) {
    ListKind.category => 'Categories',
    ListKind.flair => 'Flairs',
    ListKind.paymentMethod => 'Payment methods',
  };

  String get singular => switch (this) {
    ListKind.category => 'category',
    ListKind.flair => 'flair',
    ListKind.paymentMethod => 'payment method',
  };

  String get help => switch (this) {
    ListKind.category =>
      'What something is. Each item gets one, so budget totals never count '
          'money twice.',
    ListKind.flair => 'Extra labels. Use as many as you like on each item.',
    ListKind.paymentMethod => 'What you can pick from in "Paid via".',
  };

  /// What an item shows when it has none.
  String get noneLabel =>
      this == ListKind.category ? 'Uncategorised' : 'Not set';
}

String subscriptionCount(int count) =>
    count == 1 ? '1 subscription' : '$count subscriptions';
