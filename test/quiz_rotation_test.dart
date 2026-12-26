import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:islam786/Data/Models/quiz_model.dart';
import 'package:islam786/Data/Repositories/quiz_repository.dart';
import 'package:islam786/Data/Sources/asset_data_source.dart';
import 'package:islam786/features_slices/View/Quiz/Controller/quiz_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeQuizRepository extends QuizRepository {
  _FakeQuizRepository(this.questions) : super(AssetDataSource());

  final List<QuizModel> questions;

  @override
  Future<List<QuizModel>> getQuizList() async => questions;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Get.testMode = true;
  });

  test(
    'rotates through question pool across quiz rounds and reloads',
    () async {
      final questions = List.generate(
        21,
        (index) => QuizModel(
          id: 'question_$index',
          category: 'quran',
          title: 'Question $index',
          arabic: '',
          urdu: '',
          english: '',
          reference: '',
          options: const ['A', 'B'],
          correctIndex: 0,
          explanation: '',
          steps: const [],
        ),
      );

      final controller = QuizController(_FakeQuizRepository(questions));
      await controller.loadQuizzes();
      final firstRound = _questionIds(controller);
      expect(firstRound, hasLength(10));

      await controller.restartQuiz();
      final secondRound = _questionIds(controller);
      expect(secondRound, hasLength(10));
      expect(firstRound.toSet().intersection(secondRound.toSet()), isEmpty);

      final reloadedController = QuizController(_FakeQuizRepository(questions));
      await reloadedController.loadQuizzes();
      expect(_questionIds(reloadedController), hasLength(1));

      await reloadedController.restartQuiz();
      expect(_questionIds(reloadedController), hasLength(10));
    },
  );
}

List<String> _questionIds(QuizController controller) {
  return controller.filteredQuizzes.map((question) => question.id).toList();
}
