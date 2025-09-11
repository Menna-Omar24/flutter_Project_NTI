import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/features/welcome/view/widget/welcome_body.dart';
import 'package:flutter/material.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondaryColor,
      body: const WelcomeBody(),
    );
  }
}
