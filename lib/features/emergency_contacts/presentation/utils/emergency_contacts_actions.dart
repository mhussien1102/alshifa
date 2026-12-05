import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/ui_message.dart';
import '../../domain/entities/emergency_contact.dart';
import '../cubit/emergency_contacts_cubit.dart';
import '../widgets/contact_form_sheet.dart';

Future<void> callContact(BuildContext context, EmergencyContact contact) async {
  final launched = await launchUrl(Uri(scheme: 'tel', path: contact.phone));
  if (!launched && context.mounted) {
    showAppMessage(context, 'تعذّر فتح الاتصال');
  }
}

Future<void> openContactForm(
  BuildContext context, {
  EmergencyContact? contact,
}) async {
  final cubit = context.read<EmergencyContactsCubit>();
  final result = await showModalBottomSheet<ContactFormResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => ContactFormSheet(contact: contact),
  );
  if (result == null) return;
  switch (result) {
    case ContactSaved(:final contact):
      cubit.save(contact);
    case ContactDeleted(:final id):
      cubit.remove(id);
  }
}
