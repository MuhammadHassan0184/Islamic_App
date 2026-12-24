import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:islam786/features_slices/View/Namaz/Controller/namaz_controller.dart';
import 'package:islam786/features_slices/View/Namaz/Services/namaz_notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Get.testMode = true;
  });

  tearDown(Get.reset);

  test('daily content notification preference persists independently', () async {
    final controller = NamazController(
      notificationService: NamazNotificationService(enabled: false),
      enableTicker: false,
    );
    controller.onInit();
    await Future<void>.delayed(const Duration(milliseconds: 50));

    await controller.setDailyContentNotificationsEnabled(false);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('daily_content_notifications_enabled'), isFalse);
    controller.onClose();

    final reloaded = NamazController(
      notificationService: NamazNotificationService(enabled: false),
      enableTicker: false,
    );
    reloaded.onInit();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(reloaded.dailyContentNotificationsEnabled.value, isFalse);
    reloaded.onClose();
  });
}
