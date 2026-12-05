import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/ui_message.dart';
import '../../domain/entities/address.dart';
import '../cubit/addresses_cubit.dart';
import '../widgets/address_form_sheet.dart';

Future<void> openAddressForm(BuildContext context, {Address? address}) async {
  final cubit = context.read<AddressesCubit>();
  final result = await showModalBottomSheet<AddressFormResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => AddressFormSheet(address: address),
  );
  if (result == null) return;
  switch (result) {
    case AddressSaved(:final address):
      cubit.save(address);
    case AddressDeleted(:final id):
      cubit.remove(id);
  }
}

// TODO: استخدم geolocator عشان تجيب الموقع الحالي.
void useCurrentLocation(BuildContext context) =>
    showAppMessage(context, 'تحديد الموقع هيتضاف قريب');
