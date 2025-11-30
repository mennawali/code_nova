import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../app_colors.dart';

import '../planets/planet_screens.dart';
import 'story_data.dart';

class LevelStoryScreen extends StatefulWidget {
  final int levelIndex;

  LevelStoryScreen({required this.levelIndex});

  @override
  _LevelStoryScreenState createState() => _LevelStoryScreenState();
}

class _LevelStoryScreenState extends State<LevelStoryScreen> {
  late VideoPlayerController _controller;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(stories[widget.levelIndex].videoPath)
      ..initialize().then((_) {
        setState(() {
          _isVideoInitialized = true;
        });
      })
      ..addListener(() {
        if (_controller.value.position >= _controller.value.duration) {
          setState(() {
            _controller.pause();
            _controller.seekTo(Duration.zero);
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final story = stories[widget.levelIndex];

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50, left: 31),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  story.title,
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontFamily: "Fredoka",
                    fontSize: 40,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: _togglePlayPause,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 400,
                        color: AppColors.primary,
                        child: _isVideoInitialized
                            ? AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: VideoPlayer(_controller),
                        )
                            : Center(
                          child: CircularProgressIndicator(
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                      if (!_controller.value.isPlaying)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.all(20),
                          child: Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 50,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Text(
                  story.text,
                  style: TextStyle(
                    color: AppColors.story,
                    fontSize: 25,
                    fontFamily: "Fredoka",
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: SizedBox(
                  width: 350,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.button,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      // الانتقال للـ Planet Screen المناسب
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PlanetScreens.getPlanetScreen(widget.levelIndex),
                        ),
                      );
                    },
                    child: Text(
                      "Let's Go",
                      style: TextStyle(
                        color: AppColors.secondary,
                        fontSize: 27,
                        fontFamily: "Fredoka",
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}