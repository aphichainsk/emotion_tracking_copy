import 'dart:math';
import 'package:flutter/material.dart';
import 'Auth/login.dart';

class GetStartPage extends StatefulWidget {
  @override
  State<GetStartPage> createState() => _GetStartPageState();
}

class _GetStartPageState extends State<GetStartPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // ปรับเป็น 30 วินาที/รอบ (ช้ามาก)
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 30),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

 Widget buildRotatingCharacter({
  required double left,
  required double top,
  required String assetPath,
  double size = 110,
  Color? bgColor,
  double rotateSpeed = 1.0, // ยิ่งน้อยยิ่งช้า
}) {
  return Positioned(
    left: left,
    top: top,
    child: AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        // ใช้เวลาที่ผ่านไปแทน value
        final elapsed = _controller.lastElapsedDuration ?? Duration.zero;
        // หมุนไปเรื่อยๆ โดยไม่ reset
        final angle = elapsed.inMilliseconds / 1000 * pi / 6 * rotateSpeed;
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bgColor ?? Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Transform.rotate(
            angle: angle,
            child: child,
          ),
        );
      },
      child: Image.asset(assetPath, width: size, height: size),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // MindBalance (หัวบน)
          Positioned(
            top: height * 0.055,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "MindBalance",
                style: TextStyle(
                  color: Color(0xFF3B5399),
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          // การ์ตูน PNG วาง fix position (จัดตำแหน่งและสีวงกลมเอง)
          buildRotatingCharacter(
            left: -width * 0.07, // ซ้ายบน
            top: height * 0.11,
            assetPath: "assets/images/joyGet.png",
            bgColor: Color(0xFFFFDD51),
            size: 120,
            rotateSpeed: 0.25,
          ),
          buildRotatingCharacter(
            left: width * 0.40,
            top: height * 0.17,
            assetPath: "assets/images/disGet.png",
            bgColor: Color(0xFFB3D475),
            size: 95,
            rotateSpeed: 0.15,
          ),
          buildRotatingCharacter(
            left: width * 0.80,
            top: height * 0.20,
            assetPath: "assets/images/sadGet.png",
            bgColor: Color(0xFF7CB8FF),
            size: 130,
            rotateSpeed: 0.18,
          ),
          buildRotatingCharacter(
            left: width * 0.01,
            top: height * 0.75,
            assetPath: "assets/images/surGet.png",
            bgColor: Color(0xFFA393E6),
            size: 120,
            rotateSpeed: 0.22,
          ),
          buildRotatingCharacter(
            left: width * 0.70,
            top: height * 0.70,
            assetPath: "assets/images/angGet.png",
            bgColor: Color(0xFFFF7A53),
            size: 130,
            rotateSpeed: 0.16,
          ),
          buildRotatingCharacter(
            left: width * 0.30,
            top: height * 0.45,
            assetPath: "assets/images/wowGet.png",
            bgColor: Color(0xFFFFB7B7),
            size: 180,
            rotateSpeed: 0.12,
          ),
          // ข้อความกลางจอ
          Positioned(
            left: 0,
            right: 0,
            top: height * 0.33,
            child: Center(
              child: Text(
                "How are you\nfeeling today?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF3B5399),
                  fontWeight: FontWeight.w800,
                  fontSize: 28,
                  height: 1.1,
                ),
              ),
            ),
          ),
          // ปุ่ม Get Start
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 38.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AnimatedLoginPage(), // ไปหน้า Login
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3B5399),
                  minimumSize: Size(170, 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: Text(
                  "Get Start",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
