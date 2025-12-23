import 'package:flutter/material.dart';

class MessageModel {
  final String message;
  final bool isUser;

  MessageModel({required this.message, required this.isUser});
}

class MessageWidget extends StatelessWidget {
  final String message;
  final bool isUser;

  final user = 'Danadyaksa';
  final bot = 'Gemini';

  MessageWidget({required this.message, required this.isUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      padding: const EdgeInsets.all(10.0).copyWith(bottom: 20, right: 30, left: 20),
      margin: const EdgeInsets.symmetric(
        vertical: 15.0,
        horizontal: 30.0,
      ).copyWith(left: isUser ? 100.0 : 30.0, right: isUser ? 30.0 : 50.0),
      decoration: BoxDecoration(
        color: isUser ? Colors.blue[100] : Colors.grey[300],
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: isUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(message, style: TextStyle(fontSize: 20)),
          SizedBox(height: 5),
          Text(
            isUser ? user : bot,
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
