import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Tasbeeh celebration animation asset loads', () async {
    final composition = await AssetLottie(
      'assets/animations/Celebrations_Begin.json',
    ).load();

    expect(composition.duration.inMilliseconds, greaterThan(0));
  });
}
