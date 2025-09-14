import 'package:flutter/material.dart';

class EmotionHeader extends StatelessWidget {
  final List<Map<String, dynamic>> emotions;
  const EmotionHeader({required this.emotions, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(36),
        ),
      ),
      padding: EdgeInsets.fromLTRB(22, 32, 22, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Good Morning",
            style: TextStyle(
              fontSize: 32,
              color: Color(0xFF3B5399),
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6),
          Text(
            "How was you ?",
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFFF29984),
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 13),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final e = emotions[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: _buildEmotionBtn(e, context),
                  );
                }),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (i) {
                  final e = emotions[i + 3];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: _buildEmotionBtn(e, context),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmotionBtn(Map<String, dynamic> e, BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('เลือกอารมณ์: ${e["label"]}')),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(e["img"], width: 18, height: 18),
            SizedBox(width: 4),
            Text(
              e["label"],
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: Color(0xFF3B5399),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
