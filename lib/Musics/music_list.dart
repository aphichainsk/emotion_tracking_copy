import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PlaylistListPage extends StatelessWidget {
  // ใส่ playlist ได้ไม่จำกัด
  final List<Map<String, String>> playlists = [
    {
      "name": "Mood Booster",
      "cover": "https://i.scdn.co/image/ab67706f000000035b029bff08b8e63e0691a472", // สามารถเปลี่ยนเป็นปกจริง
      "url": "https://open.spotify.com/playlist/37i9dQZF1E4xstu1WxmJS4?si=7IcO7IJdTH67-NvZB8OoyA"
    },
    {
      "name": "Top Hits Thailand",
      "cover": "https://charts-images.scdn.co/assets/locale_en/regional/daily/region_th_default.jpg", // สามารถเปลี่ยนเป็นปกจริง
      "url": "https://open.spotify.com/playlist/37i9dQZEVXbNG2KDcFcKOF?si=zDtTvaxWSA2VupjT0G9ZPg"
    },
    // เพิ่ม playlist ได้อีก
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Spotify Playlists')),
      body: ListView.builder(
        itemCount: playlists.length,
        itemBuilder: (context, index) {
          final playlist = playlists[index];
          return Card(
            child: ListTile(
              leading: Image.network(
                playlist['cover']!,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(playlist['name']!),
              trailing: Icon(Icons.open_in_new),
              onTap: () async {
                final url = Uri.parse(playlist['url']!);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('ไม่สามารถเปิดลิงก์นี้ได้')),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
