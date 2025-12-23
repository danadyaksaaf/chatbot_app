import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:gemini_chatbot/models/message_model.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<MessageModel> _messages = [];

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final apiKey = 'AIzaSyCbPdn8uyh2wEAfAzGqvmDURf3cUCSDFzc';

  Future<void> callGemini() async {
    final _userInput = _controller.text;
    final model = GenerativeModel(model: 'gemini-flash-latest', apiKey: apiKey);

    final response = await model.generateContent([Content.text(_userInput)]);

    setState(() {
      _messages.add(MessageModel(message: _userInput, isUser: true));
      _messages.add(MessageModel(message: response.text.toString(), isUser: false));
      _controller.clear(); 
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
  _scrollController.animateTo(
    _scrollController.position.maxScrollExtent, // Max scroll extent is the bottom
    duration: Duration(milliseconds: 300),
    curve: Curves.easeOut,
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gemini Chat')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: ListView.builder(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return MessageWidget(
                    message: message.message,
                    isUser: message.isUser,
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(
                    right: 8.0,
                    bottom: 10.0,
                    left: 10.0,
                  ),
                  width: 320,
                  height: 40,
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type your message...',
                    ),
                  ),
                ),
                Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.blue[100],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send),
                    color: Colors.blue,
                    onPressed: () {
                      callGemini();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
