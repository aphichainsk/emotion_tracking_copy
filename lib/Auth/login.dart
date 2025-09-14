import 'package:emotion_tracking/HomePage.dart';
import 'package:emotion_tracking/Auth/registration.dart';
import 'package:flutter/material.dart';
import 'auth_service.dart'; // <<< เพิ่ม import นี้

class AnimatedLoginPage extends StatefulWidget {
  @override
  _AnimatedLoginPageState createState() => _AnimatedLoginPageState();
}

class _AnimatedLoginPageState extends State<AnimatedLoginPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _popupAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 900),
    );
    _popupAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ปุ่ม Sign Up With Google (ปรับใส่ฟังก์ชันแล้ว)
  Widget _buildGoogleButton() {
    return ElevatedButton.icon(
      onPressed: () async {
        final user = await signInWithGoogle();
        if (user != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomePage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Google Sign-In failed")),
          );
        }
      },
      icon: Image.asset('assets/images/google.png', height: 22),
      label: Text(
        "Sign In With Google",
        style: TextStyle(
          color: Colors.black87,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200],
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        minimumSize: Size(double.infinity, 42),
        alignment: Alignment.centerLeft,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double popupHeight = (MediaQuery.of(context).size.height * 0.6).clamp(
      420,
      540,
    );

    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // --- พื้นหลังสีน้ำเงิน ---
          Container(
            color: Color(0xFF3B5399),
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.44,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 45),
                Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 32,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Welcome, Can't wait to see you!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // --- การ์ตูน 3D ---
          Positioned(
            top: MediaQuery.of(context).size.height * 0.44 - 170,
            right: -15,
            child: Image.asset('assets/images/wow3d.png', height: 200),
          ),

          // --- พื้นที่ Popup สีขาว ---
          Align(
            alignment: Alignment.bottomCenter,
            child: ScaleTransition(
              scale: _popupAnimation,
              child: Container(
                margin: EdgeInsets.only(top: 140),
                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 24),
                width: double.infinity,
                height: popupHeight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(38)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 26),
                      // Label User Name
                      Text(
                        "User Name",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 6),
                      TextField(
                        style: TextStyle(fontSize: 15),
                        decoration: InputDecoration(
                          hintText: "",
                          filled: true,
                          fillColor: Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 0,
                          ),
                        ),
                      ),
                      SizedBox(height: 14),
                      // Label Password
                      Text(
                        "Password",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 6),
                      TextField(
                        obscureText: true,
                        style: TextStyle(fontSize: 15),
                        decoration: InputDecoration(
                          hintText: "",
                          filled: true,
                          fillColor: Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 0,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      // Reset Password
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.grey[600],
                          padding: EdgeInsets.zero,
                          alignment: Alignment.centerLeft,
                        ),
                        child: Text(
                          "Reset Password",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      Divider(),
                      // ปุ่ม Sign Up With Google
                      _buildGoogleButton(),
                      SizedBox(height: 20),
                      // ปุ่ม Login
                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            // นำไปหน้า Homepage (เปลี่ยนชื่อคลาสตามไฟล์ homepage ของคุณ)
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF3B5399),
                            minimumSize: Size(140, 44),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                          ),
                          child: Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      // เพิ่มข้อความ ยังไม่มี account? และปุ่มสมัคร
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have account? ",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // นำไปหน้า Registration (เปลี่ยนเป็นชื่อหน้าของคุณ)
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AnimatedRegistrationPage(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF3B5399),
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
