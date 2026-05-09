import 'package:flutter_test/flutter_test.dart';
import 'package:x_o/main.dart';
import 'package:x_o/widgets/home_screen.dart';

void main() {
  testWidgets('Home screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the Home Screen is displayed.
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Tic-Tac-Toe'), findsOneWidget);
    expect(find.text('Pick who goes first?'), findsOneWidget);
  });
}
