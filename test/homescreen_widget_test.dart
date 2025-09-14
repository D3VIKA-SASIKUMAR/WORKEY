import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:works/provider/task_providers.dart';
import 'package:works/screens/homescreen.dart';

void main() {
  testWidgets('Homescreen shows tasks and allows toggle', (
    WidgetTester tester,
  ) async {
    final provider = TaskProvider();
    provider.addTask('Test Task', 'Description');

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 690),
        builder: (_, __) => ChangeNotifierProvider<TaskProvider>.value(
          value: provider,
          child: const MaterialApp(home: Homescreen()),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Test Task'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(provider.tasks.first.completed, true);
  });
}
