import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

class AIService {
  late final GenerativeModel _model;

  AIService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('Missing GEMINI_API_KEY in .env file.');
    }

    // print("🔍 Fetching available models...");
    // fetchModels(apiKey);

    _model = GenerativeModel(model: 'models/gemini-2.5-flash', apiKey: apiKey);
  }

  // 🔥 Get available models (DEBUG ONLY)
  // Future<void> fetchModels(String apiKey) async {
  //   final url = Uri.parse(
  //     'https://generativelanguage.googleapis.com/v1beta/models?key=$apiKey',
  //   );

  //   try {
  //     final response = await http.get(url);

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);

  //       print("\n📦 Available Gemini Models:\n");

  //       for (var m in data['models']) {
  //         print("➡️ ${m['name']}");
  //       }

  //       print("\n✅ Models loaded successfully\n");
  //     } else {
  //       print("❌ Failed to fetch models:");
  //       print(response.body);
  //     }
  //   } catch (e) {
  //     print("❌ Error fetching models:");
  //     print(e);
  //   }
  // }

  // 🧠 AI Cipher Analyzer
  Future<String> analyzeCipher(String text) async {
    final prompt =
        '''
You are an expert cybersecurity and cryptography assistant.

You can handle ANY topic related to cybersecurity, including:
- Encryption and decryption (Caesar, Vigenère, Rail Fence, etc.)
- Key generation and cryptographic methods
- Cipher analysis and cryptanalysis
- Security concepts, attacks, and defense techniques
- Secure communication and data protection

If the request is NOT related to cybersecurity, respond ONLY:
"Out of scope: cybersecurity only."

For valid cybersecurity requests:
- Provide clear and direct answers
- You may include encryption/decryption results
- You may generate or explain keys and methods
- Keep response under 80 words
- Be concise, technical, and useful

Do NOT add unnecessary explanation or unrelated content.

User request:
"$text"
''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      return response.text ?? 'No response from AI.';
    } catch (e) {
      return 'Error connecting to AI:\n$e';
    }
  }
}
