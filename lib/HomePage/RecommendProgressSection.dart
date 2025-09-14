import 'package:flutter/material.dart';

class RecommendProgressSection extends StatelessWidget {
  final Widget recommendBtn1;
  final Widget recommendBtn2;
  const RecommendProgressSection({
    required this.recommendBtn1,
    required this.recommendBtn2,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.80),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Color(0xFFF7CAC0), width: 1.2),
        ),
        padding: EdgeInsets.symmetric(vertical: 11, horizontal: 16),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  recommendBtn1,
                  SizedBox(height: 8),
                  recommendBtn2,
                ],
              ),
            ),
            SizedBox(width: 4),
            Expanded(
              child: Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFD2C2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.donut_large,
                          size: 38,
                          color: Color(0xFFF29984),
                        ),
                        Text(
                          "Progress",
                          style: TextStyle(
                            color: Color(0xFFF29984),
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
