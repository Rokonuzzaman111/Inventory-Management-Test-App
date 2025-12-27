import 'package:first_project/Pages/video_page.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';



class Videos extends StatefulWidget {
  const Videos({super.key});

  @override
  State<Videos> createState() => _VideosState();
}

class _VideosState extends State<Videos> {
  late VideoPlayerController _controller;

  void initState(){
    super.initState();
   
      _controller = VideoPlayerController.networkUrl(
        Uri.parse(
        
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',

        )
      )
      ..initialize().then((_){
        setState(() {
                         // video initialize hobe means start
        });

      }
        
      );
  
  }


  @override
   void dispose() {
    _controller.dispose();
    super.dispose();
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body:GestureDetector(
  onTap: () {
    Navigator.push(context,MaterialPageRoute(builder: (_) => const VideoPage(videoUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
        ),
      ),
    );
  },
  child: Hero(
    tag: 'videoHero',
    child: Container(
      height: 220,
      margin: const EdgeInsets.all(12),
      color: Colors.black,
       child: Image.network(
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQr6rYBlitFJTDC-2ibiDic4K8Mesmnvb8Xug&s", 
       fit: BoxFit.fill,
       ),
    ),
  ),
)
    );
  }
}



