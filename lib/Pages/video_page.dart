import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';


class VideoPage extends StatefulWidget {
  final String videoUrl;
  const VideoPage({super.key, required this.videoUrl});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // ignore: deprecated_member_use
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
           Container(
              margin: EdgeInsets.all(12),
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12)
              ),
              child: Hero(
                tag: 'videoHero',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  
                  child: AspectRatio(
                  
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
                )
              ),
          
          ),
     

    /// 🔙 Back Button
    Positioned(
      top: 10,
      left: 10,
      child: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    ),

       
      Positioned(
        top: 80,
        left: 140,

            child: AnimatedOpacity(
                   opacity: _controller.value.isPlaying ? 0.0 : 1.0,
                       duration: const Duration(milliseconds: 300),
       child:
               IconButton(
              iconSize: 60,
              color: Colors.white,
              icon: Icon(
                _controller.value.isPlaying
                    ? Icons.pause_circle
                    : Icons.play_circle,
              ),
              onPressed: () {
                setState(() {
                  
               
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
                    }); 
              },
            

            
          ),
          ),
    ),

    
  ],
      )
    );
  }
}
