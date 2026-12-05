import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

class Invoice extends Equatable {
  final String id;
  final String number;
  final String title;
  final String dateLabel;
  final num amount;
  final bool isPaid;
  final IconData icon;

  const Invoice({
    required this.id,
    required this.number,
    required this.title,
    required this.dateLabel,
    required this.amount,
    required this.isPaid,
    required this.icon,
  });

  Invoice copyWith({bool? isPaid}) => Invoice(
        id: id,
        number: number,
        title: title,
        dateLabel: dateLabel,
        amount: amount,
        isPaid: isPaid ?? this.isPaid,
        icon: icon,
      );

  @override
  List<Object?> get props => [id, number, title, dateLabel, amount, isPaid, icon];
}
