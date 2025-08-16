import 'package:semana6/models/question.dart';

class QuizBrain {
  int questionIndex = 0;
  bool isFinished = false;

  List<QuestionModel> questionList = [
    QuestionModel(
      heroName: "Batman",
      imageUrl: "assets/images/Batman-dc-comics.jpg",
      options: [
        "Hombre Murciélago",
        "Dark Knight",
        "Batman",
        "Caballero Negro",
      ],
      correctAnswerIndex: 2,
    ),
    QuestionModel(
      heroName: "Superman",
      imageUrl: "assets/images/Superman-dc-comics.jpg",
      options: ["Hombre de Acero", "Superman", "Clark Kent", "Kal-El"],
      correctAnswerIndex: 1,
    ),
    QuestionModel(
      heroName: "Linterna Verde",
      imageUrl: "assets/images/Green-Lantern-dc-comics.jpg",
      options: ["Héroe Verde", "Linterna Verde", "Hal Jordan", "Green Power"],
      correctAnswerIndex: 1,
    ),
    QuestionModel(
      heroName: "Shazam",
      imageUrl: "assets/images/Shazam-DC-Comics.jpeg",
      options: ["Shazam", "Capitán Marvel", "Billy Batson", "El Rayo"],
      correctAnswerIndex: 0,
    ),
    QuestionModel(
      heroName: "Wonder Woman",
      imageUrl: "assets/images/Wonder-woman-dc-comics.jpg",
      options: ["Mujer Increible", "Wonder Woman", "Amazona", "Princesa Diana"],
      correctAnswerIndex: 1,
    ),
  ];

  String getHeroName() {
    return questionList[questionIndex].heroName;
  }

  String getImageUrl() {
    return questionList[questionIndex].imageUrl;
  }

  List<String> getOptions() {
    return questionList[questionIndex].options;
  }

  int getCorrectAnswerIndex() {
    return questionList[questionIndex].correctAnswerIndex;
  }

  String getQuestionText() {
    return "¿Cómo se llama el superhéroe?";
  }

  bool getQuestionAnswer() {
    // Este método ya no se usa en el nuevo diseño, pero lo mantenemos por compatibilidad
    return true;
  }

  bool checkAnswer(int selectedIndex) {
    return selectedIndex == questionList[questionIndex].correctAnswerIndex;
  }

  void nextQuestion() {
    if (questionIndex < questionList.length - 1) {
      questionIndex++;
    } else {
      isFinished = true;
    }
  }

  bool isFinishedFunc() {
    return isFinished;
  }

  void restarQuizz() {
    questionIndex = 0;
    isFinished = false;
  }
}
