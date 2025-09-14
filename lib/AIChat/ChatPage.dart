import 'package:flutter/material.dart';
import 'characterModel.dart';
import 'selectAICharacter.dart'; // สำหรับเปลี่ยน character
import 'aiconfig.dart'; // สำหรับเรียก AI API
import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatWithAIPage extends StatefulWidget {
  final CharacterModel character;
  final String userId;

  ChatWithAIPage({Key? key, required this.character, required this.userId}) : super(key: key);

  @override
  State<ChatWithAIPage> createState() => _ChatWithAIPageState();
}

class _ChatWithAIPageState extends State<ChatWithAIPage> {
  final TextEditingController _textController = TextEditingController();
  List<Map<String, dynamic>> messages = [];
  bool isLoading = false;

  // เรียก AI API
  Future<String> fetchAIResponse(List<Map<String, String>> chatHistory) async {
  final url = "${AIConfig.apiBaseUrl}${AIConfig.chatEndpoint}";

  // ปรับตรงนี้! ใช้ prompt แบบ custom ที่กำหนดชื่อลงไปชัดเจน
  final prompt = '''
    คุณคือตัวละคร AI ชื่อ "${widget.character.name}" 
    ${widget.character.description}
    หน้าที่ของคุณ: ${widget.character.prompt}
    ถ้ามีคนถามชื่อ ให้ตอบว่า "ฉันชื่อ${widget.character.name}"
  ''';

  final body = AIConfig.buildRequestBody(
    messages: chatHistory,
    prompt: prompt,
  );
  final response = await http.post(
    Uri.parse(url),
    headers: AIConfig.getHeaders(),
    body: jsonEncode(body),
  );
  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data['choices'][0]['message']['content'];
  } else {
    throw Exception("AI Error: ${response.body}");
  }
}


  void sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty || isLoading) return;
    setState(() {
      messages.add({'role': 'user', 'content': text});
      isLoading = true;
    });
    _textController.clear();

    try {
      final aiResponse = await fetchAIResponse(
        messages.map((m) => {
          'role': m['role'] as String,
          'content': m['content'] as String,
        }).toList(),
      );
      setState(() {
        messages.add({'role': 'assistant', 'content': aiResponse});
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        messages.add({'role': 'assistant', 'content': 'Error: $e'});
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFF3B5399),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            padding: EdgeInsets.only(top: 40, left: 8, right: 18, bottom: 10),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Text(
                    widget.character.name,
                    style: TextStyle(
                      fontFamily: "MontserratAlternates",
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SelectCharacterPage(userId: widget.userId),
                      ),
                    );
                    if (result is CharacterModel) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatWithAIPage(character: result, userId: widget.userId),
                        ),
                      );
                    }
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 24,
                    child: Image.asset(widget.character.imagePath, width: 38, height: 38),
                  ),
                ),
              ],
            ),
          ),
          // โซนแชท
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: EdgeInsets.all(18),
              itemCount: messages.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                // ถ้าเป็น index 0 และกำลังโหลดอยู่ ให้โชว์ loading bubble
                if (isLoading && index == 0) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 3),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "AI is typing...",
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: "MontserratAlternates",
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                final msg = messages[messages.length - 1 - (isLoading ? index - 1 : index)];
                final isUser = msg['role'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 3),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isUser ? Color(0xFF3B5399) : Colors.grey[200],
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      msg['content'],
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                        fontSize: 15,
                        fontFamily: "MontserratAlternates",
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Input bar
          Container(
            margin: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.grey[300]!),
              color: Colors.white,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.camera_alt_rounded, color: Color(0xFF3B5399)),
                  onPressed: () {
                    // TODO: ขอ permission, ถ่าย/เลือกภาพ
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: _textController,
                    style: TextStyle(fontFamily: "MontserratAlternates"),
                    decoration: InputDecoration(
                      hintText: "Type a message...",
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Color(0xFF3B5399)),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
