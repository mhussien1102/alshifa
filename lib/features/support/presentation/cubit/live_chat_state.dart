import 'package:equatable/equatable.dart';

import '../../domain/entities/chat_message.dart';

class LiveChatState extends Equatable {
  final List<ChatMessage> messages;
  final bool agentTyping;

  const LiveChatState({required this.messages, this.agentTyping = false});

  LiveChatState copyWith({List<ChatMessage>? messages, bool? agentTyping}) {
    return LiveChatState(
      messages: messages ?? this.messages,
      agentTyping: agentTyping ?? this.agentTyping,
    );
  }

  @override
  List<Object?> get props => [messages, agentTyping];
}
