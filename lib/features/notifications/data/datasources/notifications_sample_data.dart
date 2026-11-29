import '../../domain/entities/app_notifications.dart';

const sampleNotifications = <AppNotification>[
  AppNotification(
    id: '1',
    type: NotificationType.medicine,
    group: NotificationGroup.today,
    title: 'دواء جديد متاح الآن',
    body: 'فيتامين د٣ ٥٠٠٠ وحدة أصبح متاحًا، ويمكنك طلبه من خلال التطبيق.',
    source: 'الصيدلية',
    timeLabel: 'منذ ٥ دقائق',
  ),
  AppNotification(
    id: '2',
    type: NotificationType.lab,
    group: NotificationGroup.today,
    title: 'لقد تم الانتهاء من التحليل',
    body: 'نتيجة تحليل صورة الدم الكاملة جاهزة، اضغط لعرضها.',
    source: 'د. سارة منصور',
    timeLabel: 'منذ ١٠ دقائق',
  ),
  AppNotification(
    id: '3',
    type: NotificationType.appointment,
    group: NotificationGroup.today,
    title: 'تم قبول حجز موعدك',
    body: 'موعدك مع د. منى فاروق يوم الخميس الساعة ٩:٠٠ صباحًا.',
    timeLabel: 'منذ ساعة',
  ),
  AppNotification(
    id: '4',
    type: NotificationType.message,
    group: NotificationGroup.today,
    title: 'رسالة من د. سارة منصور',
    body: '"الحمد لله النتائج مطمئنة، يرجى متابعتي بعد أسبوعين."',
    timeLabel: 'منذ ٣ ساعات',
    isRead: true,
  ),
  AppNotification(
    id: '5',
    type: NotificationType.reminder,
    group: NotificationGroup.yesterday,
    title: 'تذكير بموعدك',
    body: 'موعدك مع د. كريم عادل غدًا الساعة ١٠:٠٠ صباحًا.',
    source: 'تذكير من التطبيق',
    timeLabel: 'أمس',
    isRead: true,
  ),
];