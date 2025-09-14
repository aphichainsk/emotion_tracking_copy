// aiconfig.dart
class AIConfig {
  // ใช้ IP ของเครื่องที่รัน LM Studio
  static const String apiBaseUrl = "http://10.0.2.2:1234";
  static const String chatEndpoint = "/v1/chat/completions";

  static Map<String, String> getHeaders() => {
    "Content-Type": "application/json",
    // ถ้าไม่ใช้ API Key ไม่ต้องใส่
    // "Authorization": "Bearer <API_KEY>",
  };

  // ใช้สำหรับเรียก chat-completion (OpenAI-compatible)
  static Map<String, dynamic> buildRequestBody({
    required List<Map<String, String>> messages,
    String? prompt, // ใช้หรือไม่ใช้ก็ได้ (แล้วแต่ model)
    String? model,
    double temperature = 0.7,
    int maxTokens = 2048,
    bool stream = false,
  }) {
    return {
      "model": model ?? "llama3.1-typhoon2-8b-instruct", // ใส่ชื่อ model ที่โหลดใน LM Studio
      "messages": prompt != null && prompt.isNotEmpty
          ? [
              {"role": "system", "content": prompt},
              ...messages,
            ]
          : messages,
      "temperature": temperature,
      "max_tokens": maxTokens,
      "stream": stream,
    };
  }
}
