import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizApp());
  }
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => QuizAppState();
}

class QuizAppState extends State<QuizApp> {
  List<Map> allQuestions = [
    {
      'question': "Who is the founder of Microsoft?",
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 2,
    },
    {
      'question': "Who is the founder of Apple?",
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 0,
    },
    {
      'question': "Who is the founder of Google?",
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 3,
    },
    {
      'question': "Who is the founder of OpenAI?",
      'options': ["Sam Altman", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 0,
    },
    {
      'question': "Who is the founder of SpaceX?",
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 1,
    },
  ];

  int currentQuestionIndex = 0;
  int selectedAnswerIndex = -1;
  bool isQuestionPage = true;

  WidgetStateProperty<Color?> checkAnswer(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (answerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
        return WidgetStatePropertyAll(Colors.green);
      } else if (selectedAnswerIndex == answerIndex) {
        return WidgetStatePropertyAll(Colors.red);
      } else {
        return WidgetStatePropertyAll(null);
      }
    } else {
      return WidgetStatePropertyAll(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return isQuestionPage ? quizAppPage() : resultScreen();
  }

  Scaffold quizAppPage() {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "QuizApp",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w700,
            color: Colors.orange,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              const SizedBox(width: 120),
              Text(
                "Question : ${currentQuestionIndex + 1}/${allQuestions.length}",
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            width: 380,
            child: Text(
              allQuestions[currentQuestionIndex]['question'],
              style: const TextStyle(
                fontSize: 25,
                color: Colors.purple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            width: 300,
            child: ElevatedButton(
              style: ButtonStyle(backgroundColor: checkAnswer(0)),
              onPressed: () {
                if (selectedAnswerIndex == -1) {
                  setState(() {
                    selectedAnswerIndex = 0;
                  });
                }
              },
              child: Text(
                allQuestions[currentQuestionIndex]['options'][0],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 50,
            width: 300,
            child: ElevatedButton(
              style: ButtonStyle(backgroundColor: checkAnswer(1)),
              onPressed: () {
                if (selectedAnswerIndex == -1) {
                  setState(() {
                    selectedAnswerIndex = 1;
                  });
                }
              },
              child: Text(
                allQuestions[currentQuestionIndex]['options'][1],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 50,
            width: 300,
            child: ElevatedButton(
              style: ButtonStyle(backgroundColor: checkAnswer(2)),
              onPressed: () {
                if (selectedAnswerIndex == -1) {
                  setState(() {
                    selectedAnswerIndex = 2;
                  });
                }
              },
              child: Text(
                allQuestions[currentQuestionIndex]['options'][2],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 50,
            width: 300,
            child: ElevatedButton(
              style: ButtonStyle(backgroundColor: checkAnswer(3)),
              onPressed: () {
                if (selectedAnswerIndex == -1) {
                  setState(() {
                    selectedAnswerIndex = 3;
                  });
                }
              },
              child: Text(
                allQuestions[currentQuestionIndex]['options'][3],
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (selectedAnswerIndex != -1) {
            setState(() {
              if (currentQuestionIndex < allQuestions.length - 1) {
                currentQuestionIndex++;
                selectedAnswerIndex = -1;
              } else {
                isQuestionPage = false;
              }
            });
          }
        },
        backgroundColor: Colors.blue,
        child: const Text(
          "Next",
          style: TextStyle(fontSize: 13, color: Colors.orange),
        ),
      ),
    );
  }

  Scaffold resultScreen() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text(
          "Result Screen",
          style: TextStyle(fontSize: 30),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Image.network(
              "https://img.freepik.com/free-vector/realistic-illustration-gold-cup-with-red-ribbon-winner-leader-champion_1262-13474.jpg?semt=ais_hybrid&w=740",
              width: 500,
              height: 500,
            ),
            const SizedBox(height: 30),
            const Text(
              "Congratulations",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}