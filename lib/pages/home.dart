import 'package:flutter/material.dart';
import 'package:semana6/quiz_brain.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  QuizBrain quizBrain = QuizBrain();
  List<Widget> score = [];

  void checkAnswer(int selectedIndex) {
    bool isCorrect = quizBrain.checkAnswer(selectedIndex);

    if (isCorrect) {
      score.add(itemScore((quizBrain.questionIndex + 1).toString(), true));
    } else {
      score.add(itemScore((quizBrain.questionIndex + 1).toString(), false));
    }

    if (quizBrain.isFinishedFunc()) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.emoji_events, color: Colors.amber),
                SizedBox(width: 8),
                Text("¡Quiz Completado!"),
              ],
            ),
            content: Text(
              "Has completado el quiz de superhéroes. ¿Quieres jugar de nuevo?",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Salir"),
              ),
              ElevatedButton(
                onPressed: () {
                  quizBrain.restarQuizz();
                  Navigator.pop(context);
                  score.clear();
                  setState(() {});
                },
                child: Text("Jugar de nuevo"),
              ),
            ],
          );
        },
      );
      return;
    }
    quizBrain.nextQuestion();
    setState(() {});
  }

  Widget _buildImage(String imageUrl) {
    return Image.asset(imageUrl, fit: BoxFit.cover);
  }

  Widget itemScore(String numerQuestion, bool isCorrect) {
    return Row(
      children: [
        Text("$numerQuestion:"),
        Icon(
          isCorrect ? Icons.check : Icons.close,
          color: isCorrect ? Colors.greenAccent : Colors.redAccent,
        ),
      ],
    );
  }

  Widget buildOptionButton(String option, int index) {
    final colors = [
      Color(0xFF554687),
      Color(0xFF6DCDC2),
      Color(0xFFF5C467),
      Color(0xFFF06060),
    ];

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: MaterialButton(
          color: colors[index],
          minWidth: double.infinity,
          height: 144,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          onPressed: () {
            checkAnswer(index);
          },
          child: Text(
            option,
            style: TextStyle(color: Colors.white, fontSize: 24),
            textAlign: TextAlign.start,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  quizBrain.getQuestionText(),
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.normal),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 16),

              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: _buildImage(quizBrain.getImageUrl()),
                  ),
                ),
              ),

              SizedBox(height: 24),

              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildOptionButton(quizBrain.getOptions()[0], 0),
                        buildOptionButton(quizBrain.getOptions()[1], 1),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        buildOptionButton(quizBrain.getOptions()[2], 2),
                        buildOptionButton(quizBrain.getOptions()[3], 3),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              Container(
                height: 40,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: score,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
