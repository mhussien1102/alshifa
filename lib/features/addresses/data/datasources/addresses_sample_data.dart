import '../../domain/entities/address.dart';

// TODO: هات العناوين الحقيقية من الـ API.
const sampleAddresses = <Address>[
  Address(
    id: 'ad1',
    type: AddressType.home,
    details: '[الشارع، المنطقة، المدينة]',
    phone: '01000000000',
    isDefault: true,
  ),
  Address(
    id: 'ad2',
    type: AddressType.work,
    details: '[الشارع، المنطقة، المدينة]',
    phone: '01100000000',
  ),
];
