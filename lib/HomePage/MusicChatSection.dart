import 'package:emotion_tracking/AIChat/ChatPage.dart';
import 'package:emotion_tracking/AIChat/characterModel.dart';
import 'package:flutter/material.dart';

class MusicChatSection extends StatelessWidget {
  final String userId;
  const MusicChatSection({required this.userId, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Music (Card style)
          Container(
            width: 116,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage("assets/images/music_bg.png"),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 15,
                  bottom: 50,
                  child: Text(
                    "Music",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xFF3B5399),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 14),
          // Chat With AI (Card style)
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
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
              child: Container(
                height: 90,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage("assets/images/chat_bg.png"),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 18,
                      bottom: 10,
                      child: Image.asset("assets/images/joyGet.png", width: 44),
                    ),
                    Positioned(
                      left: 20,
                      bottom: 50,
                      child: Text(
                        "Chat With AI",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: Color(0xFF3B5399),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
