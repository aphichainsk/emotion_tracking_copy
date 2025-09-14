import 'package:emotion_tracking/AIChat/ChatPage.dart';
import 'package:emotion_tracking/AIChat/characterModel.dart';
import 'package:emotion_tracking/Musics/music_list.dart';
import 'package:emotion_tracking/Profile.dart';
import 'package:flutter/material.dart';


class CustomNavBar extends StatelessWidget {
  final BuildContext parentContext;
  final String userId;
  const CustomNavBar({required this.parentContext, required this.userId, super.key});

  @override
  Widget build(BuildContext context) {
    double navWidth =
        MediaQuery.of(parentContext).size.width * 0.74;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Container(
        width: navWidth,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(32),
            bottom: Radius.circular(32),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 16,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _navBarItem(Icons.home, "Home", () {}, false),
            _navBarItem(Icons.bar_chart, "Report", () {}, false),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(0xFF3B5399),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: IconButton(
                icon: Icon(Icons.chat_bubble, color: Colors.white, size: 22),
                onPressed: () {
                  Navigator.push(
                    parentContext,
                    MaterialPageRoute(
                      builder: (_) => ChatWithAIPage(
                        character: CharacterModel(
                          name: "SuzyMoji",
                          description:
                              "A cheerful, optimistic character who always looks on the bright side. SuzyMoji spreads positive energy and motivates everyone around with her shining attitude.",
                          imagePath: "assets/images/joyGet.png",
                          prompt: "You are a cheerful, optimistic AI.",
                        ),
                        userId: userId,
                      ),
                    ),
                  );
                },
                splashRadius: 24,
              ),
            ),
            _navBarItem(Icons.library_music, "Music", () {
              Navigator.push(
                parentContext,
                MaterialPageRoute(builder: (_) => PlaylistListPage()),
              );
            }, false),
            _navBarItem(Icons.person, "Profile", () {
              Navigator.push(
                parentContext,
                MaterialPageRoute(builder: (_) => ProfilePage()),
              );
            }, false),
          ],
        ),
      ),
    );
  }

  Widget _navBarItem(
    IconData icon,
    String label,
    VoidCallback onTap,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Color(0xFF3B5399), size: 26),
            SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3B5399),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
