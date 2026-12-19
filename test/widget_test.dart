import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_app/main.dart';

void main() {
  testWidgets('Dashboard shows statistics and recent students',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentManagementApp());
    await tester.pumpAndSettle();

    expect(find.text('Total Students'), findsOneWidget);
    expect(find.text('Recent Students'), findsOneWidget);
    expect(find.text('Ayesha Malik'), findsOneWidget);
  });
}
