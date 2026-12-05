import 'package:equatable/equatable.dart';

class FaqItem extends Equatable {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});

  bool matches(String query) {
    final normalized = query.trim();
    return normalized.isEmpty ||
        question.contains(normalized) ||
        answer.contains(normalized);
  }

  @override
  List<Object?> get props => [question, answer];
}
