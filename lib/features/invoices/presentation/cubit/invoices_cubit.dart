import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/invoices_sample_data.dart';
import '../../domain/entities/invoice.dart';

enum InvoiceFilter {
  all('الكل'),
  due('مستحقة'),
  paid('مدفوعة');

  const InvoiceFilter(this.label);
  final String label;
}

class InvoicesState extends Equatable {
  final List<Invoice> invoices;
  final InvoiceFilter filter;

  const InvoicesState({required this.invoices, this.filter = InvoiceFilter.all});

  List<Invoice> get visible => switch (filter) {
        InvoiceFilter.all => invoices,
        InvoiceFilter.due => invoices.where((i) => !i.isPaid).toList(),
        InvoiceFilter.paid => invoices.where((i) => i.isPaid).toList(),
      };

  num get paidTotal =>
      invoices.where((i) => i.isPaid).fold<num>(0, (sum, i) => sum + i.amount);

  num get dueTotal =>
      invoices.where((i) => !i.isPaid).fold<num>(0, (sum, i) => sum + i.amount);

  InvoicesState copyWith({List<Invoice>? invoices, InvoiceFilter? filter}) {
    return InvoicesState(
      invoices: invoices ?? this.invoices,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [invoices, filter];
}

class InvoicesCubit extends Cubit<InvoicesState> {
  InvoicesCubit() : super(InvoicesState(invoices: sampleInvoices));

  void setFilter(InvoiceFilter filter) => emit(state.copyWith(filter: filter));

  // TODO: الدفع الحقيقي من بوابة الدفع، وبعدها حدّث الحالة من الـ API.
  void payAllDue() {
    emit(
      state.copyWith(
        invoices: [for (final i in state.invoices) i.copyWith(isPaid: true)],
      ),
    );
  }
}
