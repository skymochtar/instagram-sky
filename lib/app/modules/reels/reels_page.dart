import 'package:flutter/material.dart';
import '../../widgets/reel_widget.dart';

class ReelsPage extends StatelessWidget {
  const ReelsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: 10, 
      itemBuilder: (context, index) {

        return ReelWidget(
          username: 'user_${index + 1}',
          caption:
              'Ini adalah video reel ke-${index + 1}. Keren banget! #flutter #coding',
          videoUrl: 'https://picsum.photos/id/${index + 300}/1080/1920',
        );
      },
    );
  }
}
