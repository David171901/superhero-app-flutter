class QuestionModel {
  String heroName;
  String imageUrl;
  List<String> options;
  int correctAnswerIndex;

  QuestionModel({
    required this.heroName,
    required this.imageUrl,
    required this.options,
    required this.correctAnswerIndex,
  });
}
