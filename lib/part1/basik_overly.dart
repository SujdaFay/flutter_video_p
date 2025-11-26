import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class BasikOverly extends StatefulWidget {
  final VideoPlayerController controller;
  const BasikOverly({super.key, required this.controller});

  @override
  State<BasikOverly> createState() => _BasikOverlyState();
}

class _BasikOverlyState extends State<BasikOverly> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            setState(() {
              widget.controller.value.isPlaying
                  ? widget.controller.pause()
                  : widget.controller.play();
            });
          },
          child: !widget.controller.value.isPlaying
              ? Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: const Color.fromARGB(37, 165, 214, 167),
                  child: Icon(Icons.play_circle, size: 100, color: Colors.red),
                )
              : Container(),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: VideoProgressIndicator(
            widget.controller,
            allowScrubbing: true,
          ),
        ),
      ],
    );
  }
}
