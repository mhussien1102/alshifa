import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../data/datasources/live_chat_sample_data.dart';
import '../cubit/live_chat_cubit.dart';
import '../cubit/live_chat_state.dart';
import 'chat_bubble.dart';
import 'chat_input_bar.dart';
import 'live_chat_header.dart';
import 'typing_indicator.dart';

class LiveChatView extends StatelessWidget {
  const LiveChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LiveChatCubit, LiveChatState>(
      builder: (context, state) {
        final cubit = context.read<LiveChatCubit>();
        final messages = state.messages.reversed.toList();

        return Column(
          children: [
            const LiveChatHeader(),
            Expanded(
              child: ListView(
                reverse: true,
                padding: const EdgeInsets.all(AppSizes.screenPadding),
                children: [
                  if (state.agentTyping)
                    const Padding(
                      padding: EdgeInsets.only(top: AppSizes.sm + 2),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TypingIndicator(),
                      ),
                    ),
                  for (final message in messages)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSizes.sm + 2),
                      child: ChatBubble(
                        key: ValueKey(message.id),
                        message: message,
                      ),
                    ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: AppSizes.xs),
                    child: Center(child: _DayChip(label: 'اليوم')),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenPadding,
                ),
                itemCount: chatQuickReplies.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: AppSizes.sm),
                itemBuilder: (context, index) => ActionChip(
                  label: Text(chatQuickReplies[index]),
                  onPressed: () => cubit.send(chatQuickReplies[index]),
                  backgroundColor: AppColors.primaryTintLight,
                  side: const BorderSide(color: AppColors.primaryTintBorder),
                  labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.primaryDark,
                      ),
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.sm + 2),
            ChatInputBar(onSend: cubit.send),
          ],
        );
      },
    );
  }
}

class _DayChip extends StatelessWidget {
  final String label;

  const _DayChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.disabledFill,
        borderRadius: BorderRadius.circular(AppSizes.radiusPill),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall),
    );
  }
}
