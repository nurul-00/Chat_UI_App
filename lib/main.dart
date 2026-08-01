import 'package:flutter/material.dart';

import 'screens/chat_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ChatUiApp());
}

class ChatUiApp extends StatelessWidget {
  const ChatUiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData(),
      home: const ChatScreen(),
    );
  }
}
