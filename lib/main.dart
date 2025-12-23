import 'package:flutter/material.dart';
import 'package:gemini_chatbot/pages/chat_page.dart';

void main() {
  runApp(const GeminiChat());
}

class GeminiChat extends StatelessWidget {
  const GeminiChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ChatPage());
  }
}
