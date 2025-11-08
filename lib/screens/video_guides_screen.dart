import 'package:flutter/material.dart';
import '../services/video_api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class VideoGuidesScreen extends StatefulWidget {
  const VideoGuidesScreen({super.key});
  @override State<VideoGuidesScreen> createState() => _VideoGuidesScreenState();
}

class _VideoGuidesScreenState extends State<VideoGuidesScreen> {
  final svc = VideoApiService();
  bool loading = true;
  List<Map<String, dynamic>> videos = [];

  @override void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => loading = true);
    try {
      videos = await svc.fetchVideos();
    } catch (e) {
      // Ensure widget is still mounted before using context after async gap
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to load videos')));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Video Guides')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: videos.length,
              itemBuilder: (ctx, i) {
                final v = videos[i];
                return ListTile(
                  title: Text(v['title'] ?? 'Video'),
                  subtitle: Text(v['description'] ?? ''),
                  trailing: IconButton(
                    icon: const Icon(Icons.open_in_new),
                    onPressed: () async {
                      // Capture the messenger before awaiting so we don't use a BuildContext across an async gap
                      final messenger = ScaffoldMessenger.of(context);
                      final url = v['url'] ?? '';
                      final uri = Uri.tryParse(url);
                      if (uri != null && await canLaunchUrl(uri)) {
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      } else {
                        messenger.showSnackBar(const SnackBar(content: Text('Cannot open video')));
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}