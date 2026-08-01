import 'package:flutter/material.dart';

import '../models/message.dart';
import '../services/chat_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/typing_indicator.dart';

/// Main (and only) screen of the app: shows the conversation, the typing
/// indicator, and the message input bar. Owns all chat state.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatApiService _apiService = ChatApiService();
  final ScrollController _scrollController = ScrollController();

  final List<Message> _messages = [
    Message(
      id: 'welcome',
      role: MessageRole.assistant,
      text: "Hi! I'm Durjoy Kotha 🤖. Ask me anything to get started.",
    ),
  ];

  bool _isSending = false;
  int _idCounter = 0;

  String _nextId() => 'm${DateTime.now().microsecondsSinceEpoch}_${_idCounter++}';

  Future<void> _handleSend(String text) async {
    final userMessage = Message(
      id: _nextId(),
      role: MessageRole.user,
      text: text,
    );

    setState(() {
      _messages.add(userMessage);
      _isSending = true;
    });
    _scrollToBottom();

    await _requestReply();
  }

  Future<void> _requestReply() async {
    try {
      // Only send well-formed (non-error) turns as context.
      final history = _messages
          .where((m) => m.status != MessageStatus.error)
          .toList();

      final reply = await _apiService.sendMessage(history);

      setState(() {
        _messages.add(
          Message(
            id: _nextId(),
            role: MessageRole.assistant,
            text: reply,
          ),
        );
        _isSending = false;
      });
    } on ChatApiException catch (e) {
      setState(() {
        _messages.add(
          Message(
            id: _nextId(),
            role: MessageRole.assistant,
            text: e.message,
            status: MessageStatus.error,
          ),
        );
        _isSending = false;
      });
    } catch (_) {
      setState(() {
        _messages.add(
          Message(
            id: _nextId(),
            role: MessageRole.assistant,
            text: 'Something went wrong. Please try again.',
            status: MessageStatus.error,
          ),
        );
        _isSending = false;
      });
    } finally {
      _scrollToBottom();
    }
  }

  /// Retries the last exchange after an error bubble by re-sending the
  /// most recent user message.
  Future<void> _retryLast() async {
    // Remove the trailing error bubble before retrying.
    setState(() {
      if (_messages.isNotEmpty &&
          _messages.last.status == MessageStatus.error) {
        _messages.removeLast();
      }
      _isSending = true;
    });
    _scrollToBottom();
    await _requestReply();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppTheme.appBarGradient),
        ),
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.smart_toy_rounded, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Durjoy Kotha',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
                Text(
                  _isSending ? 'typing...' : 'online',
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: _messages.length + (_isSending ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 4),
                    child: TypingIndicator(),
                  );
                }
                final message = _messages[index];
                final isLastError = message.status == MessageStatus.error &&
                    index == _messages.length - 1;
                return ChatBubble(
                  message: message,
                  onRetry: isLastError ? _retryLast : null,
                );
              },
            ),
          ),
          ChatInput(enabled: !_isSending, onSend: _handleSend),
        ],
      ),
    );
  }
}
