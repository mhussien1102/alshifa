import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/widgets/add_outline_button.dart';
import '../../../../core/widgets/map_placeholder.dart';
import '../../../../core/widgets/sub_page_header.dart';
import '../../domain/entities/address.dart';
import '../cubit/addresses_cubit.dart';
import '../utils/addresses_actions.dart';
import 'address_card.dart';

class AddressesView extends StatelessWidget {
  const AddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddressesCubit, List<Address>>(
      builder: (context, addresses) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          children: [
            const SubPageHeader(title: 'عناويني'),
            const SizedBox(height: AppSizes.lg),
            MapPlaceholder(
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: const Icon(
                        LucideIcons.mapPin,
                        size: 22,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    bottom: AppSizes.md,
                    start: AppSizes.md,
                    child: ElevatedButton.icon(
                      onPressed: () => useCurrentLocation(context),
                      icon: const Icon(LucideIcons.locateFixed, size: 16),
                      label: const Text('استخدم موقعي الحالي'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.primaryDark,
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.md + 2,
                        ),
                        shape: const StadiumBorder(),
                        textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.md),
            for (final address in addresses) ...[
              AddressCard(
                key: ValueKey(address.id),
                address: address,
                onSelect: () =>
                    context.read<AddressesCubit>().setDefault(address.id),
                onEdit: () => openAddressForm(context, address: address),
              ),
              const SizedBox(height: AppSizes.md),
            ],
            AddOutlineButton(
              label: 'إضافة عنوان جديد',
              onPressed: () => openAddressForm(context),
            ),
          ],
        );
      },
    );
  }
}
