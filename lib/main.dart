import 'package:flutter/material.dart';
import 'quiz_brain.dart';

QuizBrain quizBrain = QuizBrain();

void main() {
  runApp(const Quizzler());
}

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // Danh sách icon chấm điểm hiển thị ở dưới màn hình
  List<Icon> scoreKeeper = [];
  int correctCount = 0;

  void checkAnswer(bool userPickedAnswer) {
    bool correctAnswer = quizBrain.getCorrectAnswer();

    // Thêm icon đúng/sai
    if (userPickedAnswer == correctAnswer) {
      correctCount++;
      scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
    } else {
      scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
    }

    if (quizBrain.isFinished()) {
      // Hết câu hỏi: hiện hộp thoại tổng kết
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Text('Hoàn thành!'),
          content: Text('Bạn trả lời đúng $correctCount câu.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Làm lại'),
            ),
          ],
        ),
      ).then((_) {
        // Sau khi đóng hộp thoại: reset toàn bộ
        setState(() {
          quizBrain.reset();
          scoreKeeper = [];
          correctCount = 0;
        });
      });
      setState(() {}); // vẽ lại để thấy icon cuối cùng
    } else {
      setState(() {
        quizBrain.nextQuestion();
      });
    }
  }

  // Hàm tạo nút True/False, dùng lại 2 lần
  Widget buildAnswerButton(String label, Color color, bool answer) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
          ),
          onPressed: () => checkAnswer(answer),
          child: Text(label, style: const TextStyle(fontSize: 20.0)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25.0, color: Colors.white),
              ),
            ),
          ),
        ),
        buildAnswerButton('True', Colors.green, true),
        buildAnswerButton('False', Colors.red, false),
        Wrap(children: scoreKeeper), // Wrap tự xuống dòng nếu quá nhiều icon
      ],
    );
  }
}