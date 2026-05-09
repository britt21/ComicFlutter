import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:comic_flutter/features/locations/presentation/widgets/error_dialog.dart';

void main() {
  testWidgets('ErrorDialog displays message and calls onRetry when Retry is pressed', (WidgetTester tester) async {
    bool retryCalled = false;
    const errorMessage = 'Network Connection Error';

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => ErrorDialog.show(
                  context,
                  errorMessage,
                  onRetry: () => retryCalled = true,
                ),
                child: const Text('Show Dialog'),
              ),
            ),
          ),
        ),
      ),
    );

    // Open the dialog
    await tester.tap(find.text('Show Dialog'));
    await tester.pumpAndSettle();

    // Verify message and buttons
    expect(find.text(errorMessage), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('Dismiss'), findsOneWidget);

    // Tap Retry
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    // Verify dialog is closed and callback was triggered
    expect(retryCalled, isTrue);
    expect(find.text(errorMessage), findsNothing);
  });
}
