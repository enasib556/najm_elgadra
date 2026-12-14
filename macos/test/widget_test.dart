import 'package:flutter_test/flutter_test.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/app_router.dart';
import 'package:hr/my_app.dart';

void main() {
  testWidgets('app boots on the splash screen', (tester) async {
    diInit();
    await tester.pumpWidget(MyApp(appRouter: AppRouter()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(MyApp), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
