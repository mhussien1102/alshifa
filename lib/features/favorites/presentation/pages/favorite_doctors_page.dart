import 'package:flutter/material.dart';

import '../widgets/favorite_doctors_view.dart';

class FavoriteDoctorsPage extends StatelessWidget {
  const FavoriteDoctorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(bottom: false, child: FavoriteDoctorsView()),
    );
  }
}
