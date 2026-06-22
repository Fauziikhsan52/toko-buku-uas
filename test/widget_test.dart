import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('shows login and registration options for unauthenticated users', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(BookHubApp(prefs: prefs));

    expect(find.text('BookHub'), findsOneWidget);
    expect(find.text('Login'), findsAtLeastNWidgets(1));
    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('shows name field when switching to register mode', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(BookHubApp(prefs: prefs));
    await tester.tap(find.text('Create account'));
    await tester.pump();

    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });
}
