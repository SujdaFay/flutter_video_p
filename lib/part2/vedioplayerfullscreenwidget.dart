import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:video_res_2025/part1/basik_overly.dart';

class Vedioplayerfullscreenwidget extends StatefulWidget {
  final VideoPlayerController controller;
  const Vedioplayerfullscreenwidget({super.key, required this.controller});

  @override
  State<Vedioplayerfullscreenwidget> createState() =>
      _VedioplayerfullscreenwidgetState();
}

class _VedioplayerfullscreenwidgetState
    extends State<Vedioplayerfullscreenwidget> {
  @override
  Widget build(BuildContext context) {
    return widget.controller.value.isInitialized
        ? displayV2()
        : Center(child: CircularProgressIndicator());
  }

  // =============
  Widget displayV() => Stack(
    fit: StackFit.expand,
    alignment: Alignment.center,
    children: [
      buildfullscreen(
        AspectRatio(
          aspectRatio: widget.controller.value.aspectRatio,
          child: VideoPlayer(widget.controller),
        ),
      ),
      Positioned.fill(child: BasikOverly(controller: widget.controller)),
    ],
  );
  //
  Widget buildfullscreen(child) {
    final size = widget.controller.value.size;
    final width = size.width;
    final height = size.height;
    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(width: width, height: height, child: child),
    );
  }

  Widget displayV2() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Stack(
      children: [
        isLandscape
            ? Positioned.fill(
                child: VideoPlayer(widget.controller),
              ) // fullscreen
            : AspectRatio(
                aspectRatio: widget.controller.value.aspectRatio,
                child: VideoPlayer(widget.controller),
              ),
        Positioned.fill(child: BasikOverly(controller: widget.controller)),
      ],
    );
  }
}
