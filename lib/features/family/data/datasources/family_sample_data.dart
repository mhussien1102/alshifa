import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/family_member.dart';

const familyRelations = ['الزوج / الزوجة', 'ابن', 'ابنة', 'الأب', 'الأم', 'تاني'];

// TODO: هات أفراد العيلة من الـ API.
const sampleFamilyMembers = <FamilyMember>[
  FamilyMember(
    id: 'f0',
    name: 'أحمد محمود',
    relation: 'صاحب الحساب',
    fileNumber: '٠٠٤٢١٧',
    colors: ProductColorScheme.teal,
    isAccountOwner: true,
  ),
  FamilyMember(
    id: 'f1',
    name: 'ليلى أحمد',
    relation: 'ابنة',
    fileNumber: '٠٠٥١٣٠',
    colors: ProductColorScheme.amber,
  ),
  FamilyMember(
    id: 'f2',
    name: 'محمود علي',
    relation: 'الأب',
    fileNumber: '٠٠٣٨٩٢',
    colors: ProductColorScheme.purple,
  ),
];
