import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:video_res_2025/part1/basik_overly.dart';

class PoneHomePage extends StatefulWidget {
  const PoneHomePage({super.key});

  @override
  State<PoneHomePage> createState() => _PoneHomePageState();
}

class _PoneHomePageState extends State<PoneHomePage> {
  late VideoPlayerController controller;
  void listen() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = VideoPlayerController.asset("assets/big-buck-bunny-360p.mp4")
      ..initialize().then(
        (_) => {
          if (mounted) {setState(() {})},
        },
      );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    // controller.removeListener(() {
    //   listen();
    // });
    controller.dispose();
    super.dispose();
  }

  // ===================== main =================
  @override
  Widget build(BuildContext context) {
    print(controller.value.isInitialized);
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.blue,
            child: controller.value.isInitialized
                ? AspectRatio(aspectRatio: 16 / 9, child: displayV())
                : Center(child: CircularProgressIndicator()),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    controller.value.isPlaying
                        ? controller.pause()
                        : controller.play();
                  });
                },
                icon: Icon(
                  controller.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget displayV() => Stack(children: [
  VideoPlayer(controller),
  Positioned.fill(child: BasikOverly(controller: controller,))
  ]);
}
