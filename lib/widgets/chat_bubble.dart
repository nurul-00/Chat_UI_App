import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/message.dart';
import '../theme/app_theme.dart';

/// Renders a single message bubble: user messages align right with a
/// filled brand-colored background, assistant messages align left with
/// a white card background.
class ChatBubble extends StatelessWidget {
  final Message message;
  final VoidCallback? onRetry;

  const ChatBubble({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final isError = message.status == MessageStatus.error;

    final bubbleColor = isError
        ? AppTheme.errorColor.withOpacity(0.08)
        : (isUser ? AppTheme.userBubble : AppTheme.assistantBubble);
    final textColor = isError
        ? AppTheme.errorColor
        : (isUser ? Colors.white : Colors.black87);

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.78,
            ),
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: bubbleColor,
              border: isError
                  ? Border.all(color: AppTheme.errorColor.withOpacity(0.4))
                  : null,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isUser ? 16 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 16),
              ),
              boxShadow: isError
                  ? []
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isError)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 16, color: AppTheme.errorColor),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          message.text,
                          style: TextStyle(color: textColor, fontSize: 14.5),
                        ),
                      ),
                    ],
                  )
                else
                  Text(
                    message.text,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 15.5,
                      height: 1.35,
                    ),
                  ),
                if (isError && onRetry != null) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: onRetry,
                    child: Text(
                      'Tap to retry',
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              DateFormat('h:mm a').format(message.timestamp),
              style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
            ),
          ),
        ],
      ),
    );
  }
}
