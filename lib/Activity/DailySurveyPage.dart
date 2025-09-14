import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DailySurveyPage extends StatefulWidget {
  const DailySurveyPage({super.key});
  @override
  State<DailySurveyPage> createState() => _DailySurveyPageState();
}

class _DailySurveyPageState extends State<DailySurveyPage> {
  final _questions = [
    "ขณะนี้คุณรู้สึกกังวลใจแค่ไหน?",
    "ขณะนี้คุณรู้สึกตึงเครียดกล้ามเนื้อแค่ไหน?",
    "ในช่วง 3 ชั่วโมงที่ผ่านมา คุณมีความกังวลใจแค่ไหน?",
    "วันนี้คุณหลีกเลี่ยงกิจกรรม/สถานการณ์ใดเพราะความกังวลหรือไม่?",
    "ขณะนี้คุณรู้สึกมีความสุขแค่ไหน?"
  ];

  final _keys = [
    "q1_worry",
    "q2_muscle_tension",
    "q3_past3hr_worry",
    "q4_avoid_activity",
    "q5_happy"
  ];

  int _current = 0;
  List<double> _answers = List.filled(5, 50); // default 50/100

  bool isSaving = false;
  String? _savedMsg;

  @override
  Widget build(BuildContext context) {
    double progress = (_current + 1) / _questions.length;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26.0),
            child: Column(
              children: [
                const SizedBox(height: 28),
                Text(
                  "MindBalance",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Color(0xFF3B5399),
                  ),
                ),
                SizedBox(height: 18),
                // Custom Progress bar
                CustomProgressBar(progress: progress),
                SizedBox(height: 34),
                // คำถาม (ใหญ่)
                Text(
                  _questions[_current],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF3B5399),
                  ),
                ),
                SizedBox(height: 38),
                // Slider
                SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 10,
                    thumbColor: Colors.amber,
                    activeTrackColor: Color(0xFFF29984),
                    inactiveTrackColor: Color(0xFFE0E0E0),
                    overlayColor: Colors.amber.withOpacity(0.12),
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 12),
                  ),
                  child: Slider(
                    value: _answers[_current],
                    min: 0,
                    max: 100,
                    divisions: 100,
                    label: _answers[_current].round().toString(),
                    onChanged: (v) {
                      setState(() => _answers[_current] = v);
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("low", style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                    Text("high", style: TextStyle(color: Colors.grey[700], fontSize: 13)),
                  ],
                ),
                const Spacer(),
                // ถ้าเสร็จครบ ให้แสดงปุ่มบันทึก
                if (_current == _questions.length - 1)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3B5399),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: isSaving
                          ? CircularProgressIndicator(color: Colors.white)
                          : Text("บันทึก", style: TextStyle(fontSize: 18)),
                      onPressed: isSaving ? null : _saveAnswers,
                    ),
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3B5399),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text("ถัดไป", style: TextStyle(fontSize: 18)),
                      onPressed: () => setState(() => _current++),
                    ),
                  ),
                SizedBox(height: 28),
                if (_savedMsg != null)
                  Text(_savedMsg!, style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveAnswers() async {
    setState(() {
      isSaving = true;
      _savedMsg = null;
    });

    final uid = FirebaseAuth.instance.currentUser?.uid ?? "demoUser01";
    final dateKey = DateTime.now().toIso8601String().substring(0, 10);

    // Map ของผล
    final Map<String, dynamic> data = {
      "date": dateKey,
      for (int i = 0; i < _keys.length; i++)
        _keys[i]: _answers[i].round(),
      "timestamp": DateTime.now().millisecondsSinceEpoch ~/ 1000,
    };

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('daily_survey')
        .doc(dateKey)
        .set(data);

    setState(() {
      isSaving = false;
      _savedMsg = "บันทึกข้อมูลเรียบร้อย!";
    });
  }
}

// Progress Bar แบบ custom สี modern
class CustomProgressBar extends StatelessWidget {
  final double progress; // 0.0 - 1.0
  const CustomProgressBar({required this.progress, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 10,
          decoration: BoxDecoration(
            color: Color(0xFFE0E0E0),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) => Container(
            height: 10,
            width: constraints.maxWidth * progress,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3B5399), Color(0xFFF29984)],
              ),
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),
      ],
    );
  }
}
