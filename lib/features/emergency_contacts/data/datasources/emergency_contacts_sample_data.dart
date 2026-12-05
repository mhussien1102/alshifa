import '../../domain/entities/emergency_contact.dart';

const maxEmergencyContacts = 3;

const contactRelations = ['الأب', 'الأم', 'الأخ', 'الأخت', 'الزوج', 'الزوجة', 'صديق'];

const sampleEmergencyContacts = <EmergencyContact>[
  EmergencyContact(
    id: 'c1',
    name: 'محمد محمود',
    relation: 'الأخ',
    phone: '01000000000',
    isPrimary: true,
  ),
  EmergencyContact(
    id: 'c2',
    name: 'هدى علي',
    relation: 'الأم',
    phone: '01100000000',
  ),
];
