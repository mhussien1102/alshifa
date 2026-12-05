import '../../domain/entities/chat_message.dart';

const chatQuickReplies = ['حالة طلبي', 'مشكلة في الدفع', 'إلغاء موعد'];

// TODO: الردود دي تجريبية لحد ما نربط المحادثة بخدمة عملاء حقيقية.
const agentAutoReply =
    'تمام، استلمت رسالتك وهرد عليك بالتفاصيل خلال دقايق.';

List<ChatMessage> initialChatMessages(String userName) {
  final firstName = userName.trim().split(' ').first;
  return [
    ChatMessage(
      id: 'welcome',
      text: 'أهلًا $firstName، معاك مريم من خدمة العملاء. أقدر أساعدك إزاي؟',
      fromMe: false,
      sentAt: DateTime.now(),
    ),
  ];
}
