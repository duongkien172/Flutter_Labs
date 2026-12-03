import 'question.dart';

class QuizBrain {
  int _questionNumber = 0; // dấu _ nghĩa là private, chỉ dùng trong file này

  final List<Question> _questionBank = [
    Question(questionText: 'Flutter do Google phát triển.', questionAnswer: true),
    Question(questionText: 'Flutter dùng ngôn ngữ Java để lập trình.', questionAnswer: false),
    Question(questionText: 'Mọi thứ trong Flutter đều là widget.', questionAnswer: true),
    Question(questionText: 'StatelessWidget có thể thay đổi dữ liệu bằng setState().', questionAnswer: false),
    Question(questionText: 'Một codebase Flutter có thể chạy trên cả Android và iOS.', questionAnswer: true),
    Question(questionText: 'Hot Reload yêu cầu build lại toàn bộ app từ đầu.', questionAnswer: false),
    Question(questionText: 'Lệnh "flutter pub add" dùng để thêm package vào project.', questionAnswer: true),
    Question(questionText: 'Column sắp xếp các widget con theo chiều ngang.', questionAnswer: false),
  ];

  String getQuestionText() => _questionBank[_questionNumber].questionText;

  bool getCorrectAnswer() => _questionBank[_questionNumber].questionAnswer;

  // Đã tới câu cuối chưa
  bool isFinished() => _questionNumber >= _questionBank.length - 1;

  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  // Làm lại từ câu đầu
  void reset() {
    _questionNumber = 0;
  }
}