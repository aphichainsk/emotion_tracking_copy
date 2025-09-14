import 'package:flutter/material.dart';
import 'characterModel.dart';
import 'ChatPage.dart';
import 'custom_ai_wizard.dart';
import 'character_storage.dart';

// Preset characters
final presetCharacters = [
  CharacterModel(
    name: "SuzyMoji",
    description:
        "A cheerful, optimistic character who always looks on the bright side. SuzyMoji spreads positive energy and motivates everyone around with her shining attitude.",
    imagePath: "assets/images/joyIcon.png",
    prompt:
        "You are SuzyMoji, a cheerful optimistic AI companion. Please answer warmly and motivate the user.",
  ),
  CharacterModel(
    name: "Wowwie",
    description:
        "An easily surprised and expressive bunny who reacts to everything with wide-eyed wonder. Wowwie is curious, energetic, and brings a sense of fun to every situation.",
    imagePath: "assets/images/wowIcon.png",
    prompt:
        "You are Wowwie, an expressive bunny who responds to everything with wonder and fun. Reply in a playful, cute style!",
  ),
  CharacterModel(
    name: "NamnoiBot",
    description:
        "A thoughtful and sensitive blue companion. NamnoiBot is caring and empathetic, always ready to listen and offer gentle support when you need it most.",
    imagePath: "assets/images/sadIcon.png",
    prompt:
        "You are NamnoiBot, a sensitive and empathetic AI. Always give gentle, supportive, and thoughtful responses.",
  ),
];

class SelectCharacterPage extends StatefulWidget {
  final String userId;
  const SelectCharacterPage({required this.userId, super.key});

  @override
  State<SelectCharacterPage> createState() => _SelectCharacterPageState();
}

class _SelectCharacterPageState extends State<SelectCharacterPage> {
  List<CharacterModel> customCharacters = [];
  late CharacterStorage storage;

  @override
  void initState() {
    super.initState();
    storage = CharacterStorage(userId: widget.userId);
    loadCustomCharacters();
  }

  Future<void> loadCustomCharacters() async {
    final chars = await storage.getCustomCharacters();
    setState(() {
      customCharacters = chars;
    });
  }

  @override
  Widget build(BuildContext context) {
    final allCharacters = [...presetCharacters, ...customCharacters];

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        heroTag: "custom_ai_add_btn",
        backgroundColor: Color(0xFF3B5399),
        child: Icon(Icons.add, color: Colors.white),
        tooltip: "สร้าง AI ของฉันเอง",
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) => CustomAICreateWizard(
                    userId: widget.userId,
                    onCharacterSaved: loadCustomCharacters, // reload หลังบันทึก
                  ),
            ),
          );
        },
      ),
      body: Stack(
        children: [
          // Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: 40,
                left: 18,
                right: 18,
                bottom: 18,
              ),
              decoration: BoxDecoration(
                color: Color(0xFF3B5399),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Select Character",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Character List
          Positioned.fill(
            top: 98,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              itemCount: allCharacters.length,
              separatorBuilder: (_, __) => SizedBox(height: 12),
              itemBuilder: (context, i) {
                final c = allCharacters[i];
                return GestureDetector(
                  onTap: () async {
                    final result = await showDialog(
                      context: context,
                      builder: (_) => CharacterDetailDialog(character: c),
                    );
                    if (result is CharacterModel) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => ChatWithAIPage(
                                character: result,
                                userId: widget.userId,
                              ),
                        ),
                      );
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            c.imagePath,
                          ), // <- เปลี่ยนชื่อ field
                        ),
                        SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                c.description,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black87,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Pop-up dialog
class CharacterDetailDialog extends StatelessWidget {
  final CharacterModel character;
  const CharacterDetailDialog({required this.character});
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(character.imagePath, width: 64, height: 64),
            SizedBox(height: 10),
            Text(
              character.name,
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 21),
            ),
            SizedBox(height: 8),
            Text(
              character.description,
              style: TextStyle(fontSize: 15, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 18),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF3B5399),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                minimumSize: Size(100, 38),
              ),
              onPressed: () {
                Navigator.pop(context, character);
              },
              child: Text(
                "Confirm",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
