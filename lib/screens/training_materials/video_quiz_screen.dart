import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ubl/screens/training_materials/video_based_quiz.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoQuizScreen extends StatefulWidget {
  const VideoQuizScreen({super.key});

  @override
  State<VideoQuizScreen> createState() => _VideoQuizScreenState();
}

class _VideoQuizScreenState extends State<VideoQuizScreen> {
  late YoutubePlayerController _controller;
  Timer? _progressTimer;
  bool _isVideoCompleted = false;
  bool _isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();

    final videoId = YoutubePlayer.convertUrlToId('https://www.youtube.com/watch?v=W_MfNQ9cv9M');

    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? 'cb7OpTYF7uE',
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false, enableCaption: true, captionLanguage: 'en'),
    );

    _controller.addListener(_videoListener);

    _progressTimer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {});
    });
  }

  void _videoListener() {
    final state = _controller.value.playerState;
    if (state == PlayerState.playing && _controller.value.position.inSeconds < 2) {
      _isVideoCompleted = false;
    }
    if (state == PlayerState.ended && !_isBottomSheetOpen && !_isVideoCompleted) {
      _isVideoCompleted = true;
      _openQuizBottomSheet();
    }
  }

  void _openQuizBottomSheet() {
    setState(() {
      _isBottomSheetOpen = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => const VideoBasedQuiz(),
      ).then((_) {
        setState(() {
          _isBottomSheetOpen = false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Training Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              progressIndicatorColor: DynamicColors.primaryColor,
              progressColors: const ProgressBarColors(playedColor: Colors.red, handleColor: Colors.redAccent),
              onReady: () {},
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: _controller.value.position.inMilliseconds > 0 && _controller.metadata.duration.inMilliseconds > 0
                  ? _controller.value.position.inMilliseconds / _controller.metadata.duration.inMilliseconds
                  : 0,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_videoListener);
    _controller.dispose();
    _progressTimer?.cancel();
    super.dispose();
  }
}
