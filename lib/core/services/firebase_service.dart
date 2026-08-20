import '../../features/models/category_model.dart';
import '../../features/models/quiz_model.dart';
import '../../features/models/question_model.dart';
import '../../features/models/result_model.dart';
import '../../features/models/news_model.dart';
import '../../features/models/carousel_model.dart';
import '../../features/models/user_model.dart';

class FirebaseService {
  // In-memory / Mock storage to ensure zero downtime and offline functionality


  final List<CategoryModel> _categories = [
    CategoryModel(id: 'math', title: 'Matematika', iconName: 'calculate', imageUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904'),
    CategoryModel(id: 'english', title: 'Ingliz tili', iconName: 'language', imageUrl: 'https://images.unsplash.com/photo-1546410531-bb4caa6b424d'),
    CategoryModel(id: 'cs', title: 'Informatika', iconName: 'computer', imageUrl: 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97'),
    CategoryModel(id: 'physics', title: 'Fizika', iconName: 'science', imageUrl: 'https://images.unsplash.com/photo-1636466497217-26a8cbeaf0aa'),
  ];

  final List<CarouselModel> _carousels = [
    CarouselModel(
      id: 'car_1',
      title: 'Yozgi Matematika Olimpiadasi!',
      imageUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3',
      subtitle: 'Qatnashing va qimmatbaho sovg\'alarga ega bo\'ling',
    ),
    CarouselModel(
      id: 'car_2',
      title: 'IELTS Mock Testlari Yangilandi',
      imageUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173',
      subtitle: 'Ingliz tili darajangizni bepul tekshiring',
    ),
    CarouselModel(
      id: 'car_3',
      title: 'IT va Dasturlash Imtihonlari',
      imageUrl: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5',
      subtitle: 'Flutter, Python va Dart bo\'yicha testlar',
    ),
  ];

  final List<QuizModel> _quizzes = [
    QuizModel(
      quizId: 'quiz_math_01',
      categoryId: 'math',
      title: 'Kvadrat Tenglamalar va Algebra',
      timerMinutes: 15,
      questions: [
        QuestionModel(
          id: 'q1',
          questionText: 'x^2 - 16 = 0 tenglama ildizlarini toping?',
          options: ['4 va -4', '2 va -2', '16', '0'],
          correctOptionIndex: 0,
        ),
        QuestionModel(
          id: 'q2',
          questionText: '2 + 2 * 2 amali natijasi nechaga teng?',
          options: ['8', '6', '4', '16'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q3',
          questionText: 'Eng kichik tub son qaysi?',
          options: ['0', '1', '2', '3'],
          correctOptionIndex: 2,
        ),
        QuestionModel(
          id: 'q4',
          questionText: 'Uchburchak ichki burchaklari yig\'indisi necha daraja?',
          options: ['90°', '180°', '360°', '270°'],
          correctOptionIndex: 1,
        ),
      ],
    ),
    QuizModel(
      quizId: 'quiz_eng_01',
      categoryId: 'english',
      title: 'English Grammar (B2 Upper-Intermediate)',
      timerMinutes: 10,
      questions: [
        QuestionModel(
          id: 'q1',
          questionText: 'Choose the correct form: She _____ to London twice this year.',
          options: ['has been', 'went', 'was going', 'had been'],
          correctOptionIndex: 0,
        ),
        QuestionModel(
          id: 'q2',
          questionText: 'If I _____ more time, I would learn Flutter.',
          options: ['have', 'had', 'will have', 'would have'],
          correctOptionIndex: 1,
        ),
        QuestionModel(
          id: 'q3',
          questionText: 'What is the synonym of "Rapid"?',
          options: ['Slow', 'Fast', 'Huge', 'Tiny'],
          correctOptionIndex: 1,
        ),
      ],
    ),
    QuizModel(
      quizId: 'quiz_cs_01',
      categoryId: 'cs',
      title: 'Dart & Flutter Asoslari',
      timerMinutes: 12,
      questions: [
        QuestionModel(
          id: 'q1',
          questionText: 'Flutter qaysi dasturlash tilidan foydalanadi?',
          options: ['Java', 'Kotlin', 'Dart', 'Swift'],
          correctOptionIndex: 2,
        ),
        QuestionModel(
          id: 'q2',
          questionText: 'StatefulWidget va StatelessWidget o\'rtasidagi asosiy farq nimada?',
          options: ['Holat (State) saqlay olishida', 'Rangida', 'Dizaynida', 'Tezligida'],
          correctOptionIndex: 0,
        ),
      ],
    ),
  ];

  final List<NewsModel> _news = [
    NewsModel(
      id: 'news_1',
      title: 'Olimpiada Natijalari E\'lon Qilindi!',
      description: 'G\'oliblar sertifikat va sovg\'alar bilan taqdirlandi.',
      date: '20.08.2026',
      imageUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644',
    ),
    NewsModel(
      id: 'news_2',
      title: 'Yangi Fanlar Qo\'shildi',
      description: 'Endi siz Fizika va Biologiyadan ham test topshirishingiz mumkin.',
      date: '19.08.2026',
      imageUrl: 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173',
    ),
  ];

  final List<ResultModel> _results = [];

  // Getters
  Future<List<CategoryModel>> getCategories() async => _categories;
  Future<List<CarouselModel>> getCarousels() async => _carousels;
  Future<List<QuizModel>> getQuizzes({String? categoryId}) async {
    if (categoryId != null && categoryId.isNotEmpty) {
      return _quizzes.where((q) => q.categoryId == categoryId).toList();
    }
    return _quizzes;
  }
  Future<List<NewsModel>> getNews() async => _news;

  // Add Category (Admin)
  Future<void> addCategory(CategoryModel category) async {
    _categories.add(category);
  }

  // Add Quiz (Admin)
  Future<void> addQuiz(QuizModel quiz) async {
    _quizzes.add(quiz);
  }

  // Add Carousel (Admin)
  Future<void> addCarousel(CarouselModel carousel) async {
    _carousels.add(carousel);
  }

  // Save Quiz Result
  Future<void> saveResult(ResultModel result) async {
    _results.add(result);
  }

  Future<List<ResultModel>> getUserResults(String userId) async {
    return _results.where((r) => r.userId == userId).toList();
  }
}
