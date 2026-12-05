import 'package:equatable/equatable.dart';

class OrderStep extends Equatable {
  final String label;
  final String? time;

  const OrderStep({required this.label, this.time});

  @override
  List<Object?> get props => [label, time];
}

class OrderLine extends Equatable {
  final String name;
  final int quantity;
  final num unitPrice;

  const OrderLine({
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  num get total => unitPrice * quantity;

  @override
  List<Object?> get props => [name, quantity, unitPrice];
}

class TrackedOrder extends Equatable {
  final String number;
  final List<OrderStep> steps;
  final int currentStep;
  final String expectedWindow;
  final String courierName;
  final String courierPhone;
  final List<OrderLine> lines;
  final num deliveryFee;
  final String address;

  const TrackedOrder({
    required this.number,
    required this.steps,
    required this.currentStep,
    required this.expectedWindow,
    required this.courierName,
    required this.courierPhone,
    required this.lines,
    required this.deliveryFee,
    required this.address,
  });

  num get total =>
      lines.fold<num>(0, (sum, line) => sum + line.total) + deliveryFee;

  String get currentLabel => steps[currentStep].label;

  @override
  List<Object?> get props => [
        number,
        steps,
        currentStep,
        expectedWindow,
        courierName,
        courierPhone,
        lines,
        deliveryFee,
        address,
      ];
}
