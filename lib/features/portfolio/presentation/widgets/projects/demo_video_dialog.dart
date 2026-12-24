import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../../../../core/core.dart';

class DemoVideoDialog extends StatefulWidget {
  const DemoVideoDialog(this.title, this.url, {super.key});
  final String title, url;
  @override
  State<DemoVideoDialog> createState() => _State();
}

class _State extends State<DemoVideoDialog> {
  late final video = VideoPlayerController.networkUrl(Uri.parse(widget.url));
  bool ready = false, failed = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      await video.initialize();
      if (!mounted) return;
      setState(() => ready = true);
      await video.setLooping(true);
      await video.play();
    } catch (_) {
      // If only autoplay was blocked, the video is ready and a tap starts it.
      if (mounted && !ready) setState(() => failed = true);
    }
  }

  @override
  void dispose() {
    video.dispose();
    super.dispose();
  }

  void toggle() => video.value.isPlaying ? video.pause() : video.play();

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: AppColors.dark,
        insetPadding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Expanded(child: Text(widget.title, style: AppType.display(20, Colors.white))),
                IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white)),
              ]),
              const SizedBox(height: 12),
              Flexible(
                child: failed
                    ? Padding(
                        padding: const EdgeInsets.all(32),
                        child: MagneticPillButton(label: 'Open demo in browser', onTap: () => openLink(widget.url)),
                      )
                    : !ready
                        ? const Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator())
                        : AspectRatio(
                            aspectRatio: video.value.aspectRatio,
                            child: GestureDetector(
                              onTap: toggle,
                              child: Stack(alignment: Alignment.bottomCenter, children: [
                                VideoPlayer(video),
                                VideoProgressIndicator(video, allowScrubbing: true),
                              ]),
                            ),
                          ),
              ),
            ]),
          ),
        ),
      );
}
