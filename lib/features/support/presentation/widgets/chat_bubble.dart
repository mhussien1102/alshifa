import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../domain/entities/chat_message.dart';
import '../utils/chat_time.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final fromMe = message.fromMe;
    const big = Radius.circular(18);
    const small = Radius.circular(4);

    return Align(
      alignment: fromMe
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Column(
          crossAxisAlignment:
              fromMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.md + 2,
                vertical: AppSizes.sm + 2,
              ),
              decoration: BoxDecoration(
                color: fromMe ? AppColors.primary : AppColors.surface,
                border: fromMe ? null : Border.all(color: AppColors.border),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: big,
                  topEnd: big,
                  bottomStart: fromMe ? big : small,
                  bottomEnd: fromMe ? small : big,
                ),
              ),
              child: Text(
                message.text,
                style: textTheme.bodyLarge?.copyWith(
                  fontSize: 15,
                  height: 1.6,
                  color: fromMe ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xs),
            Text(chatTime(message.sentAt), style: textTheme.bodySmall?.copyWith(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
