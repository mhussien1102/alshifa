import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/shell/drawer_actions.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/confirm_dialog.dart';

void openChangePassword(BuildContext context) =>
    context.push(AppRoutes.resetPassword);

void showLanguageInfo(BuildContext context) =>
    showAppMessage(context, 'التطبيق متاح بالعربي بس دلوقتي');

// TODO: افتح صفحات الخصوصية والشروط لما المحتوى يجهز.
void openPrivacy(BuildContext context) =>
    showAppMessage(context, 'صفحة الخصوصية هتتضاف قريب');

void openTerms(BuildContext context) =>
    showAppMessage(context, 'صفحة الشروط هتتضاف قريب');

Future<void> deleteAccount(BuildContext context) async {
  final confirmed = await showConfirmDialog(
    context,
    title: 'حذف الحساب؟',
    message: 'هتتمسح كل بياناتك ومواعيدك، ومش هتقدر ترجعها تاني.',
    confirmText: 'حذف الحساب',
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  // TODO: ابعت طلب حذف الحساب للـ API.
  logout(context);
}
