import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/cubit/carousal_cubit/caroasl_cubit.dart';
import '../../menu/cubit/menu_cubit/menu_cubit.dart';
import '../cubit/best_seller_cubit/best_seller_cubit.dart';
import '../cubit/home_cubit/home_cubit.dart';
import '../cubit/home_cubit/home_state.dart';
import '../cubit/top_rating_cubit/top_rate_cubit.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit(),
        ),
        BlocProvider(
          create: (context) => BestSellerCubit(),
        ),
        BlocProvider(
          create: (context) => TopRateCubit(),
        ),
        BlocProvider(
          create: (context) => CarouselCubit(),
        ),
        BlocProvider(
          create: (context) => MenuCubit(),
        ),
      ],
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Scaffold(
            bottomNavigationBar: Container(
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h61),
              color: AppColor.whiteColor,
              child: Container(
                width: DeviceWidthHeight.width,
                decoration: BoxDecoration(
                  color: AppColor.secondaryColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(AppRadius.r35),
                    topLeft: Radius.circular(AppRadius.r35),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    bottomNavigationBarIcons.length,
                    (index) {
                      return InkWell(
                        onTap: () =>
                            HomeCubit.get(context).changeCurrentIndex(index),
                        child: SvgPicture.asset(
                          bottomNavigationBarIcons[index],
                          colorFilter: ColorFilter.mode(
                            HomeCubit.get(context).iconColor(index),
                            BlendMode.srcIn,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            body: HomeCubit.get(context).currentPage(),
          );
        },
      ),
    );
  }
}
