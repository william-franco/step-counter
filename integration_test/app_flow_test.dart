import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:step_counter/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('step counter reaches permission or home screen', (tester) async {
    await app.main();
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 500));
      if (_hasStepCounterContent(tester)) {
        break;
      }
    }

    expect(_hasStepCounterContent(tester), isTrue);
  });
}

bool _hasStepCounterContent(WidgetTester tester) {
  return find.text('Permission Check').evaluate().isNotEmpty ||
      find.text('Step counter').evaluate().isNotEmpty ||
      find
          .textContaining('permission is not granted')
          .evaluate()
          .isNotEmpty ||
      find
          .textContaining('Permission granted')
          .evaluate()
          .isNotEmpty;
}