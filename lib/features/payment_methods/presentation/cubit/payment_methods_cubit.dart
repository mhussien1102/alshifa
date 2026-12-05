import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/payment_methods_sample_data.dart';
import '../../domain/entities/saved_payment_method.dart';

class PaymentMethodsCubit extends Cubit<List<SavedPaymentMethod>> {
  PaymentMethodsCubit() : super(samplePaymentMethods);

  void setDefault(String id) {
    emit([for (final m in state) m.copyWith(isDefault: m.id == id)]);
  }
}
