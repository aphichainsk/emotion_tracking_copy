import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class StressBarChart extends StatefulWidget {
  final VoidCallback? onBarTap;
  const StressBarChart({this.onBarTap, super.key});

  @override
  State<StressBarChart> createState() => _StressBarChartState();
}

class _StressBarChartState extends State<StressBarChart> {
  List<int> stressData = List.filled(7, 0);
  List<String> weekDayLabels = List.filled(7, "");
  bool _loading = true;

  static const List<String> shortWeekdays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  @override
  void initState() {
    super.initState();
    _fetchWeeklyStress();
  }

  Future<void> _fetchWeeklyStress() async {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? "demoUser01";
    final today = DateTime.now();
    List<int> newStress = [];
    List<String> newLabels = [];

    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dateKey = date.toIso8601String().substring(0, 10); // yyyy-MM-dd
      // ดึงชื่อวันแบบ S M T W ...
      final weekday = date.weekday % 7; // Sunday เป็น 0
      newLabels.add(shortWeekdays[weekday]);

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('daily_survey')
          .doc(dateKey)
          .get();

      if (doc.exists) {
        final data = doc.data()!;
        final val = [
          data['q1_worry'] ?? 0,
          data['q2_muscle_tension'] ?? 0,
          data['q3_past3hr_worry'] ?? 0,
          data['q4_avoid_activity'] ?? 0,
          data['q5_happy'] ?? 0,
        ];
        final stressVal = (val[0] + val[1] + val[2] + val[3] + (100 - val[4])) / 5.0;
        newStress.add(stressVal.round());
      } else {
        newStress.add(0);
      }
    }

    setState(() {
      stressData = newStress;
      weekDayLabels = newLabels;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12, left: 16, right: 16, bottom: 10),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Stressful Report",
              style: TextStyle(
                color: Color(0xFFF29984),
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 5),
            _loading
                ? SizedBox(height: 86, child: Center(child: CircularProgressIndicator()))
                : SizedBox(
                    height: 86,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(
                        7,
                        (i) => Expanded(
                          child: GestureDetector(
                            onTap: widget.onBarTap,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 400),
                                height: 10.0 + 0.8 * stressData[i],
                                width: 18,
                                margin: EdgeInsets.symmetric(horizontal: 2),
                                decoration: BoxDecoration(
                                  color: stressData[i] > 60
                                      ? Color(0xFFF29984)
                                      : Color(0xFFFFE2D7),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
            SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                7,
                (i) => Expanded(
                  child: Center(
                    child: Text(
                      weekDayLabels[i],
                      style: TextStyle(

                        fontWeight: FontWeight.w700,
                        color: Color(0xFFF29984),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE2D7),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 5),
                Text("Low Stress", style: TextStyle(fontSize: 12)),
                SizedBox(width: 18),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Color(0xFFF29984),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 5),
                Text("High Stress", style: TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
