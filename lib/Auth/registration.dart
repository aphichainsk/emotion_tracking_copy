import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:emotion_tracking/HomePage.dart';
import 'auth_service.dart'; // signInWithGoogle()

class AnimatedRegistrationPage extends StatefulWidget {
  @override
  _AnimatedRegistrationPageState createState() => _AnimatedRegistrationPageState();
}

class _AnimatedRegistrationPageState extends State<AnimatedRegistrationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _popupAnimation;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;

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
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // ฟังก์ชันสมัครด้วย email/password
  Future<UserCredential?> registerWithEmail(String email, String password) async {
    try {
      return await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e;
    }
  }

  Widget _buildGoogleButton() {
    return ElevatedButton.icon(
      onPressed: () async {
        setState(() => _isLoading = true);
        final user = await signInWithGoogle();
        setState(() => _isLoading = false);
        if (user != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => HomePage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Google Sign Up failed")),
          );
        }
      },
      icon: Image.asset(
        'assets/images/google.png',
        height: 22,
      ),
      label: Text(
        "Sign Up With Google Account",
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
    final double popupHeight = (MediaQuery.of(context).size.height * 0.7).clamp(490, 620);

    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // --- พื้นหลังสีน้ำเงิน ---
          Container(
            color: Color(0xFF3B5399),
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.40,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 65),
                Text(
                  "Registration",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 32,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Join Us! , Can't wait to see you!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // --- การ์ตูนฝั่งซ้าย (ถ้ามี asset, ถ้าไม่มีลบออกได้) ---
          Positioned(
            top: MediaQuery.of(context).size.height * 0.44 - 180,
            left: -10,
            child: Image.asset(
              'assets/images/joy3d.png',
              height: 130,
            ),
          ),
          // --- การ์ตูนฝั่งขวา ---
          Positioned(
            top: MediaQuery.of(context).size.height * 0.44 - 200,
            right: -10,
            child: Image.asset(
              'assets/images/wow3d.png',
              height: 130,
            ),
          ),
          // --- พื้นที่ Popup สีขาว ---
          Align(
            alignment: Alignment.bottomCenter,
            child: ScaleTransition(
              scale: _popupAnimation,
              child: Container(
                margin: EdgeInsets.only(top: 120),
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
                      SizedBox(height: 22),
                      // Email
                      Text(
                        "Email",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 6),
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyle(fontSize: 15),
                        decoration: InputDecoration(
                          hintText: "your@email.com",
                          filled: true,
                          fillColor: Colors.grey[200],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                        ),
                      ),
                      SizedBox(height: 14),
                      // Password
                      Text(
                        "Password",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 6),
                      TextField(
                        controller: _passwordController,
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
                          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                        ),
                      ),
                      SizedBox(height: 14),
                      // Confirm Password
                      Text(
                        "Confirm Password",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 6),
                      TextField(
                        controller: _confirmPasswordController,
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
                          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                        ),
                      ),
                      SizedBox(height: 14),
                      Divider(),
                      _isLoading
                          ? Center(child: CircularProgressIndicator())
                          : _buildGoogleButton(),
                      SizedBox(height: 24),
                      Center(
                        child: ElevatedButton(
                          onPressed: () async {
                            final email = _emailController.text.trim();
                            final password = _passwordController.text.trim();
                            final confirm = _confirmPasswordController.text.trim();

                            // Basic validation
                            if (email.isEmpty || password.isEmpty || confirm.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Please fill all fields")),
                              );
                              return;
                            }
                            if (!email.contains('@')) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Invalid email format")),
                              );
                              return;
                            }
                            if (password != confirm) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Passwords do not match")),
                              );
                              return;
                            }
                            setState(() => _isLoading = true);
                            try {
                              final user = await registerWithEmail(email, password);
                              setState(() => _isLoading = false);
                              if (user != null) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => HomePage()),
                                );
                              }
                            } on FirebaseAuthException catch (e) {
                              setState(() => _isLoading = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.message ?? 'Registration failed')),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF3B5399),
                            minimumSize: Size(140, 44),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(22),
                            ),
                          ),
                          child: Text(
                            "Join",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 18),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have account? ",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Login",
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
