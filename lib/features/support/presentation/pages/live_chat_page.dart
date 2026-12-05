import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/cubit/user_cubit.dart';
import '../cubit/live_chat_cubit.dart';
import '../widgets/live_chat_view.dart';

class LiveChatPage extends StatelessWidget {
  const LiveChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          LiveChatCubit(userName: context.read<UserCubit>().state.name),
      child: const Scaffold(body: SafeArea(child: LiveChatView())),
    );
  }
}
