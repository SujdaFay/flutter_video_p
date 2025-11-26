import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import 'package:video_res_2025/part2/vedioplayerfullscreenwidget.dart';

class Part2 extends StatefulWidget {
  const Part2({super.key});

  @override
  State<Part2> createState() => _Part2State();
}

class _Part2State extends State<Part2> {
  late VideoPlayerController controller;
  void listen() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.asset("assets/big-buck-bunny-360p.mp4")
      ..initialize().then(
        (_) => {
          if (mounted) {setState(() {})},
        },
      );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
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

  // ===================== main
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: controller.value.aspectRatio == 16 / 9
            ? IconButton(
                onPressed: () {
                  toggleOrientation();
                },
                icon: Icon(Icons.change_circle),
              )
            : null,
      ),
      body: Vedioplayerfullscreenwidget(controller: controller),
    );
  }

  toggleOrientation() async {
    final current = MediaQuery.of(context).orientation;

    if (current == Orientation.portrait) {
      // Switch to landscape
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      // Switch to portrait
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }
}
