import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Data/Models/quiz_model.dart';
import '../../../../Data/Repositories/quiz_repository.dart';

class QuizController extends GetxController {
  final QuizRepository repository;

  QuizController(this.repository);

  static const int _questionsPerRound = 10;
  static const String _rotationKeyPrefix = 'quiz_used_question_ids_v1_';

  final RxList<QuizModel> allQuizzes = <QuizModel>[].obs;
  final RxList<QuizModel> _sessionQuestions = <QuizModel>[].obs;
  final RxList<String> categories = <String>['All'].obs;
  final RxString selectedCategory = 'All'.obs;
  final Map<String, Set<String>> _usedQuestionIdsByCategory = {};
  SharedPreferences? _preferences;

  final RxInt currentIndex = 0.obs;
  final Rx<int?> selectedOptionIndex = Rx<int?>(null);
  final RxBool isSubmitted = false.obs;
  final RxInt score = 0.obs;
  final RxMap<int, int> answeredQuestions = <int, int>{}.obs;
  final RxBool isFinished = false.obs;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadQuizzes();
  }

  List<QuizModel> get filteredQuizzes {
    return _sessionQuestions;
  }

  QuizModel? get currentQuestion {
    final list = filteredQuizzes;
    if (list.isEmpty || currentIndex.value >= list.length) return null;
    return list[currentIndex.value];
  }

  int get totalQuestions => filteredQuizzes.length;

  double get progress {
    if (totalQuestions == 0) return 0.0;
    return (currentIndex.value + 1) / totalQuestions;
  }

  Future<void> loadQuizzes() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final list = await repository.getQuizList();
      allQuizzes.assignAll(list);
      _preferences = await SharedPreferences.getInstance();

      // Extract unique categories
      final catSet = <String>{'All'};
      for (final q in list) {
        if (q.category.isNotEmpty) {
          catSet.add(q.category);
        }
      }
      final sortedCategories = catSet.toList()..sort();
      sortedCategories.remove('All');
      categories.assignAll(['All', ...sortedCategories]);

      // If category was passed as argument via Get.toNamed
      final dynamic args = Get.arguments;
      if (args is Map<String, dynamic> && args.containsKey('category')) {
        final cat = args['category']?.toString();
        if (cat != null && categories.contains(cat)) {
          selectedCategory.value = cat;
        }
      } else if (args is String && categories.contains(args)) {
        selectedCategory.value = args;
      }

      await _startNewRound();
    } catch (e, stack) {
      debugPrint('Error loading quiz: $e');
      debugPrintStack(stackTrace: stack);
      errorMessage.value =
          'Failed to load Islamic Quiz data. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectCategory(String cat) async {
    if (isLoading.value || selectedCategory.value == cat) return;
    selectedCategory.value = cat;
    await _startNewRound();
  }

  Future<void> _startNewRound() async {
    final preferences = _preferences;
    if (preferences == null) {
      errorMessage.value = 'Quiz preferences are not ready. Please try again.';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    try {
      final category = selectedCategory.value;
      final pool = category == 'All'
          ? allQuizzes.toList()
          : allQuizzes
                .where(
                  (question) =>
                      question.category.toLowerCase() == category.toLowerCase(),
                )
                .toList();

      if (pool.isEmpty) {
        _sessionQuestions.clear();
        resetQuizState();
        return;
      }

      final categoryKey = category.toLowerCase();
      final storageKey = '$_rotationKeyPrefix$categoryKey';
      final validIds = pool.map((question) => question.id).toSet();
      final usedIds =
          (_usedQuestionIdsByCategory[categoryKey] ??
                (preferences.getStringList(storageKey) ?? <String>[]).toSet())
            ..retainAll(validIds);

      var unusedQuestions = pool
          .where((question) => !usedIds.contains(question.id))
          .toList();
      if (unusedQuestions.isEmpty) {
        usedIds.clear();
        unusedQuestions = pool;
      }

      unusedQuestions.shuffle();
      final nextQuestions = unusedQuestions
          .take(_questionsPerRound)
          .toList(growable: false);
      final nextUsedIds = {
        ...usedIds,
        ...nextQuestions.map((question) => question.id),
      };
      final saved = await preferences.setStringList(
        storageKey,
        nextUsedIds.toList()..sort(),
      );
      if (!saved) {
        throw StateError('Could not save quiz question rotation.');
      }

      _usedQuestionIdsByCategory[categoryKey] = nextUsedIds;
      _sessionQuestions.assignAll(nextQuestions);
      resetQuizState();
    } catch (error, stackTrace) {
      debugPrint('Unable to prepare the next quiz round: $error');
      debugPrintStack(stackTrace: stackTrace);
      errorMessage.value =
          'Unable to start a new quiz round. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void resetQuizState() {
    currentIndex.value = 0;
    selectedOptionIndex.value = null;
    isSubmitted.value = false;
    score.value = 0;
    answeredQuestions.clear();
    isFinished.value = false;
  }

  void selectOption(int index) {
    if (isSubmitted.value) return; // Do not allow changing once submitted
    selectedOptionIndex.value = index;
  }

  void submitAnswer() {
    if (selectedOptionIndex.value == null || isSubmitted.value) return;

    final question = currentQuestion;
    if (question == null) return;

    isSubmitted.value = true;
    final selected = selectedOptionIndex.value!;
    answeredQuestions[currentIndex.value] = selected;

    if (selected == question.correctIndex) {
      score.value++;
    }
  }

  void nextQuestion() {
    if (currentIndex.value < totalQuestions - 1) {
      currentIndex.value++;
      selectedOptionIndex.value = null;
      isSubmitted.value = false;
    } else {
      isFinished.value = true;
    }
  }

  void previousQuestion() {
    if (currentIndex.value > 0) {
      currentIndex.value--;
      final prevSelected = answeredQuestions[currentIndex.value];
      selectedOptionIndex.value = prevSelected;
      isSubmitted.value = prevSelected != null;
    }
  }

  Future<void> restartQuiz() async {
    if (isLoading.value) return;
    await _startNewRound();
  }

  void jumpToQuestion(int index) {
    if (index >= 0 && index < totalQuestions) {
      currentIndex.value = index;
      final prevSelected = answeredQuestions[index];
      selectedOptionIndex.value = prevSelected;
      isSubmitted.value = prevSelected != null;
    }
  }
}
