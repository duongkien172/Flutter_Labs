import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    // Màn 0
    Story(
      storyTitle:
          'Xe của bạn bị thủng lốp giữa một con đường vắng. Bạn vẫy xe nhờ giúp đỡ, '
          'một chiếc xe bán tải dừng lại. Người đàn ông lạ mặt bước xuống, nhìn bạn '
          'cười và hỏi: "Cần giúp gì không?"',
      choice1: 'Tôi sẽ lên xe của anh ta.',
      choice2: 'Tôi sẽ hỏi anh ta có biết thay lốp không.',
    ),
    // Màn 1
    Story(
      storyTitle: 'Anh ta gật đầu: "Biết chứ, nhưng tôi mới ra tù hôm qua đấy." '
          'Bạn thấy hơi bất an.',
      choice1: 'Cũng được, nhờ anh thay giúp.',
      choice2: 'Tôi sẽ lùi lại và gọi cảnh sát.',
    ),
    // Màn 2
    Story(
      storyTitle:
          'Bạn lên xe. Anh ta bật nhạc rất to và chạy nhanh dần. Bạn để ý thấy '
          'anh ta không hề nhìn đường mà liên tục nhìn bạn. Bạn hỏi: '
          '"Anh có định đưa tôi đến gara không?"',
      choice1: 'Tôi sẽ nhìn quanh tìm lối thoát.',
      choice2: 'Tôi sẽ hỏi thẳng anh ta đang đi đâu.',
    ),
    // Màn 3 (kết thúc)
    Story(
      storyTitle:
          'Anh ta thở dài rồi dừng xe: "Xin lỗi, tôi chỉ muốn giúp thôi." '
          'Anh ta đưa bạn đến gara gần nhất, bạn thay được lốp và an toàn. '
          'KẾT THÚC: Bình an vô sự.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
    // Màn 4 (kết thúc)
    Story(
      storyTitle:
          'Bạn gọi cảnh sát. Họ đến rất nhanh, kiểm tra và hóa ra anh ta chỉ '
          'là người tốt bụng. Bạn xin lỗi và được hộ tống về nhà. '
          'KẾT THÚC: An toàn nhưng hơi ngại.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
    // Màn 5 (kết thúc)
    Story(
      storyTitle:
          'Bạn mở cửa và nhảy ra khỏi xe đang chạy chậm ở đoạn có xe qua lại. '
          'Một tài xế khác dừng lại giúp bạn. '
          'KẾT THÚC: Thoát hiểm trong gang tấc.',
      choice1: 'Chơi lại',
      choice2: '',
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  // choiceNumber = 1 hoặc 2: người chơi vừa chọn nút nào
  void nextStory(int choiceNumber) {
    if (_storyNumber == 0) {
      _storyNumber = choiceNumber == 1 ? 2 : 1;
    } else if (_storyNumber == 1) {
      _storyNumber = choiceNumber == 1 ? 2 : 4;
    } else if (_storyNumber == 2) {
      _storyNumber = choiceNumber == 1 ? 5 : 3;
    } else {
      // Đang ở màn kết thúc (3, 4, 5): chơi lại từ đầu
      restart();
    }
  }

  void restart() {
    _storyNumber = 0;
  }

  // Nút 2 chỉ hiện khi chưa phải màn kết thúc
  bool buttonShouldBeVisible() => _storyNumber < 3;
}