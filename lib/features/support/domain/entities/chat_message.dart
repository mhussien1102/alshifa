import 'package:equatable/equatable.dart';

class ChatMessage extends Equatable {
  final String id;
  final String text;
  final bool fromMe;
  final DateTime sentAt;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.fromMe,
    required this.sentAt,
  });

  @override
  List<Object?> get props => [id, text, fromMe, sentAt];
}
