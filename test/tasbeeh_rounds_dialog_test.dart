import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:islam786/features_slices/View/Tasbeeh/Controller/tasbeeh_controller.dart';
import 'package:islam786/features_slices/View/Tasbeeh/Widgets/tasbeeh_counter_display.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('rounds control opens a confirmation dialog', (tester) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = TasbeehController()
      ..roundCount.value = 3
      ..currentCount.value = 12
      ..totalCount.value = 111
      ..targetCount.value = 33
      ..vibrationEnabled.value = false;

    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: Center(child: TasbeehCounterDisplay(controller: controller)),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byKey(const ValueKey('tasbeeh_rounds_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Manage your rounds'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('12 / 33'), findsOneWidget);
    expect(find.text('Reset all'), findsOneWidget);
    expect(find.textContaining('lifetime total will be kept'), findsOneWidget);

    await tester.tap(find.text('Keep going'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(controller.currentCount.value, 12);
    expect(controller.roundCount.value, 3);
    expect(controller.totalCount.value, 111);
  });
}
