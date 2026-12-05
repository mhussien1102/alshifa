import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_size.dart';
import '../../../../core/utils/ui_message.dart';
import '../../../../core/widgets/initial_avatar.dart';
import '../../../doctors/domain/entities/doctor.dart';
import '../utils/video_call_actions.dart';
import 'call_control_button.dart';
import 'self_view_tile.dart';

class VideoCallView extends StatefulWidget {
  final Doctor doctor;

  const VideoCallView({super.key, required this.doctor});

  @override
  State<VideoCallView> createState() => _VideoCallViewState();
}

class _VideoCallViewState extends State<VideoCallView> {
  late final Timer _timer;
  Duration _elapsed = Duration.zero;
  bool _micOn = true;
  bool _cameraOn = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _elapsed += const Duration(seconds: 1));
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final faded = Colors.white.withValues(alpha: 0.75);
    final padding = MediaQuery.paddingOf(context);

    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            padding: EdgeInsets.fromLTRB(
              AppSizes.screenPadding,
              padding.top + AppSizes.xxl,
              AppSizes.screenPadding,
              AppSizes.xxl,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _RoundButton(
                      icon: LucideIcons.chevronDown,
                      tooltip: 'تصغير المكالمة',
                      onPressed: () => endCall(context),
                    ),
                    const Spacer(),
                    SelfViewTile(cameraOn: _cameraOn),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(AppSizes.md),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                  child: InitialAvatar(name: widget.doctor.name, size: 108),
                ),
                const SizedBox(height: AppSizes.lg),
                Text(
                  widget.doctor.name,
                  style: textTheme.headlineMedium?.copyWith(color: Colors.white),
                ),
                Text(
                  widget.doctor.specialty,
                  style: textTheme.bodyMedium?.copyWith(fontSize: 15, color: faded),
                ),
                const SizedBox(height: AppSizes.md),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.md + 2,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppSizes.radiusPill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5FD39A),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: AppSizes.sm),
                      Text(
                        formatCallDuration(_elapsed),
                        style: textTheme.labelLarge?.copyWith(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.xxl,
            AppSizes.screenPadding,
            padding.bottom + AppSizes.xxl,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CallControlButton(
                icon: _micOn ? LucideIcons.mic : LucideIcons.micOff,
                label: 'الصوت',
                active: _micOn,
                onPressed: () => setState(() => _micOn = !_micOn),
              ),
              CallControlButton(
                icon: _cameraOn ? LucideIcons.video : LucideIcons.videoOff,
                label: 'الكاميرا',
                active: _cameraOn,
                onPressed: () => setState(() => _cameraOn = !_cameraOn),
              ),
              CallControlButton(
                icon: LucideIcons.phoneOff,
                label: 'إنهاء',
                danger: true,
                onPressed: () => endCall(context),
              ),
              CallControlButton(
                icon: LucideIcons.messageCircle,
                label: 'رسالة',
                onPressed: () => openCallChat(context),
              ),
              CallControlButton(
                icon: LucideIcons.switchCamera,
                label: 'قلب',
                onPressed: () => showAppMessage(context, 'تم تبديل الكاميرا'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _RoundButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.15),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: AppSizes.backButton,
            height: AppSizes.backButton,
            child: Icon(icon, size: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
