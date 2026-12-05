import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/live_chat_sample_data.dart';
import '../../domain/entities/chat_message.dart';
import 'live_chat_state.dart';

class LiveChatCubit extends Cubit<LiveChatState> {
  LiveChatCubit({required String userName})
      : super(LiveChatState(messages: initialChatMessages(userName)));

  Timer? _replyTimer;

  void send(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    emit(
      state.copyWith(
        messages: [...state.messages, _message(trimmed, fromMe: true)],
        agentTyping: true,
      ),
    );
    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 1500), () {
      emit(
        state.copyWith(
          messages: [...state.messages, _message(agentAutoReply, fromMe: false)],
          agentTyping: false,
        ),
      );
    });
  }

  ChatMessage _message(String text, {required bool fromMe}) {
    final now = DateTime.now();
    return ChatMessage(
      id: '${now.microsecondsSinceEpoch}',
      text: text,
      fromMe: fromMe,
      sentAt: now,
    );
  }

  @override
  Future<void> close() {
    _replyTimer?.cancel();
    return super.close();
  }
}
