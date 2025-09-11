import 'package:ecommerce_app/core/constant/on_boarding_list.dart';
import 'package:flutter/material.dart';
import '../../cubit/on_boarding_cubit/on_boarding_cubit.dart';
import 'custom_card_of_on_boarding.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: OnBoardingCubit.get(context).pageController,
      itemBuilder: (context, index) {
        return CustomCardOfOnBoarding(
          onBoardingModel: kListOfOnBoarding[index],
          index: index,
          lenght: kListOfOnBoarding.length,
        );
      },
      itemCount: kListOfOnBoarding.length,
    );
  }
}
