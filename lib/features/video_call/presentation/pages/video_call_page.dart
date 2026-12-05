import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../doctors/domain/entities/doctor.dart';
import '../widgets/video_call_view.dart';

class VideoCallPage extends StatelessWidget {
  final Doctor doctor;

  const VideoCallPage({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFF10282C),
        body: VideoCallView(doctor: doctor),
      ),
    );
  }
}
