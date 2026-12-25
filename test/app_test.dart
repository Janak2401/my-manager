import 'package:flutter_test/flutter_test.dart';
import 'package:manager/app.dart';

void main() {
  testWidgets('opens on Home and switches between the three tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const ManagerApp());
    expect(
      find.text('Your totals and next renewals will show here.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Subscriptions'));
    await tester.pumpAndSettle();
    expect(find.text('No subscriptions yet.'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings will show here.'), findsOneWidget);
  });
}
