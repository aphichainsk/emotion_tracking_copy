import 'package:emotion_tracking/Activity/DailySurveyPage.dart';
import 'package:emotion_tracking/HomePage/CustomNavBar.dart';
import 'package:emotion_tracking/HomePage/EmotionHeader.dart';
import 'package:emotion_tracking/HomePage/MusicChatSection.dart';
import 'package:emotion_tracking/HomePage/RecommendProgressSection.dart';
import 'package:emotion_tracking/HomePage/StressBarChart.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'AIChat/selectAICharacter.dart';

class HomePage extends StatelessWidget {
  final List<int> stressData = [2, 4, 6, 5, 7, 8, 6];
  final List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  final List<Map<String, dynamic>> emotions = [
    {"label": "JoyBuddy", "img": "assets/images/joyGet.png"},
    {"label": "Wowster", "img": "assets/images/wowGet.png"},
    {"label": "Grumpy", "img": "assets/images/angGet.png"},
    {"label": "Shaky", "img": "assets/images/surGet.png"},
    {"label": "Rainy", "img": "assets/images/sadGet.png"},
    {"label": "Bleh", "img": "assets/images/disGet.png"},
    {"label": "Blushy", "img": "assets/images/wowGet.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final String userId =
        FirebaseAuth.instance.currentUser?.uid ?? "demoUser01";
    return Scaffold(
      backgroundColor: Color(0xFF3B5399),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              EmotionHeader(emotions: emotions),
              StressBarChart(
                onBarTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DailySurveyPage()),
                  );
                },
              ),
              MusicChatSection(userId: userId),
              SizedBox(height: 16),
              RecommendProgressSection(
                recommendBtn1: _buildRecommendBtn("Self-Reflex", 5, () {}),
                recommendBtn2: _buildRecommendBtn("Breathing", 3, () {}),
              ),
              SizedBox(height: 22),
              IconButton(
                icon: Icon(Icons.settings),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SelectCharacterPage(userId: userId),
                    ),
                  );
                },
              ),
              Text('Custom AI'),
              SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                  vertical: 10,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF3B5399),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: Icon(Icons.assignment_rounded, color: Colors.white),
                    label: Text(
                      "ตอบแบบสอบถามรายวัน",
                      style: TextStyle(color: Colors.white),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DailySurveyPage()),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomNavBar(parentContext: context, userId: userId),
    );
  }

  Widget _buildRecommendBtn(String title, int point, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          height: 34,
          margin: EdgeInsets.only(bottom: 2),
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Color(0xFFFDE4DC),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF29984),
                ),
              ),
              SizedBox(width: 8),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: Color(0xFFFCC1AC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "$point Point",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              SizedBox(width: 3),
              Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
            ],
          ),
        ),
      );
}
