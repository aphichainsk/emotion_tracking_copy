import 'package:flutter/material.dart';
import 'characterModel.dart';
import 'character_storage.dart';

class CustomAICreateWizard extends StatefulWidget {
  final String userId; // เพิ่ม userId เพื่อใช้กับ Firestore
  final VoidCallback? onCharacterSaved; // สำหรับ reload custom characters (optional)
  const CustomAICreateWizard({
    required this.userId,
    this.onCharacterSaved,
    super.key,
  });

  @override
  State<CustomAICreateWizard> createState() => _CustomAICreateWizardState();
}

class _CustomAICreateWizardState extends State<CustomAICreateWizard> {
  int _currentStep = 0;
  String? _name, _desc, _prompt;
  String? _imagePath;

  late CharacterStorage storage;

  @override
  void initState() {
    super.initState();
    storage = CharacterStorage(userId: widget.userId);
  }

  Future<void> _saveCharacterToFirebase() async {
    final newChar = CharacterModel(
      name: _name ?? '',
      description: _desc ?? '',
      imagePath: _imagePath ?? 'assets/images/joyIcon.png',
      prompt: _prompt ?? '',
    );
    await storage.saveCharacter(newChar);
    widget.onCharacterSaved?.call(); // reload custom characters (optional)
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("สร้าง AI Character")),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () async {
          if (_currentStep < 3) {
            setState(() => _currentStep += 1);
          } else {
            await _saveCharacterToFirebase();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) setState(() => _currentStep -= 1);
        },
        steps: [
          Step(
            title: Text("ตั้งชื่อ AI"),
            content: TextFormField(
              decoration: InputDecoration(labelText: "ชื่อ AI"),
              onChanged: (val) => _name = val,
              initialValue: _name,
            ),
            isActive: _currentStep == 0,
          ),
          Step(
            title: Text("นิสัย/บุคลิก"),
            content: TextFormField(
              decoration: InputDecoration(labelText: "คำอธิบาย/นิสัย"),
              onChanged: (val) => _desc = val,
              initialValue: _desc,
            ),
            isActive: _currentStep == 1,
          ),
          Step(
            title: Text("เลือกไอคอน"),
            content: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() => _imagePath = 'assets/images/joyIcon.png');
                  },
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/joyIcon.png'),
                    radius: 24,
                  ),
                ),
                SizedBox(width: 16),
                GestureDetector(
                  onTap: () {
                    setState(() => _imagePath = 'assets/images/angryIcon.png');
                  },
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/angryIcon.png'),
                    radius: 24,
                  ),
                ),
              ],
            ),
            isActive: _currentStep == 2,
          ),
          Step(
            title: Text("ตั้ง Base Prompt"),
            content: TextFormField(
              decoration: InputDecoration(labelText: "System Prompt"),
              onChanged: (val) => _prompt = val,
              initialValue: _prompt,
              maxLines: 3,
            ),
            isActive: _currentStep == 3,
          ),
        ],
        controlsBuilder: (context, details) {
          return Row(
            children: [
              ElevatedButton(
                onPressed: details.onStepContinue,
                child: Text(_currentStep == 3 ? "บันทึก" : "ถัดไป"),
              ),
              if (_currentStep > 0)
                TextButton(
                  onPressed: details.onStepCancel,
                  child: Text("ย้อนกลับ"),
                ),
            ],
          );
        },
      ),
    );
  }
}
