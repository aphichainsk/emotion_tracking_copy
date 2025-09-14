import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class MusicPlayerPage extends StatefulWidget {
  final Map<String, dynamic> song;
  MusicPlayerPage({required this.song});

  @override
  State<MusicPlayerPage> createState() => _MusicPlayerPageState();
}

class _MusicPlayerPageState extends State<MusicPlayerPage> {
  late AudioPlayer player;

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    // สร้าง url สำหรับ stream เพลงจาก file_id
    // เช่น "http://10.0.2.2/v1/storage/buckets/music-files/files/{file_id}/view?project=PROJECT_ID"
    final musicUrl =
        "http://10.0.2.2/v1/storage/buckets/music-files/files/${widget.song['file_id']}/view?project=YOUR_PROJECT_ID";
    player.setUrl(musicUrl);
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.song['title'] ?? 'Play')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            widget.song['cover_url'] != null && widget.song['cover_url'] != ''
                ? Image.network(widget.song['cover_url'], width: 200, height: 200, fit: BoxFit.cover)
                : Icon(Icons.music_note, size: 200),
            SizedBox(height: 24),
            Text(widget.song['title'] ?? '-', style: TextStyle(fontSize: 24)),
            Text(widget.song['artist'] ?? '-', style: TextStyle(fontSize: 16)),
            SizedBox(height: 16),
            IconButton(
              icon: Icon(Icons.play_arrow),
              iconSize: 48,
              onPressed: () {
                player.play();
              },
            ),
            IconButton(
              icon: Icon(Icons.pause),
              iconSize: 48,
              onPressed: () {
                player.pause();
              },
            ),
          ],
        ),
      ),
    );
  }
}
