import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_assets.dart';
import '../../../../core/utils/app_text_style.dart';
import '../../cubit/slider_carousel/carousel_cubit.dart';
import '../../cubit/slider_carousel/carousel_state.dart';

class HomeCarousel extends StatelessWidget {
  const HomeCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CarouselCubit()..fetchCarouselNews(),
      child: BlocBuilder<CarouselCubit, CarouselState>(
        builder: (context, state) {
          var cubit = CarouselCubit.get(context);

          if (state is CarouselLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CarouselError) {
            return Center(child: Text(state.message));
          }

          if (state is CarouselSuccess || state is CarouselChanged) {
            final articles = cubit.articles;

            if (articles.isEmpty) {
              return const Center(child: Text("No articles available"));
            }

            return Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: CarouselSlider.builder(
                    carouselController: cubit.controller,
                    itemCount: articles.length,
                    itemBuilder: (context, index, realIndex) {
                      final article = articles[index];
                      final imageUrl = article["urlToImage"] ??
                          "https://via.placeholder.com/400";
                      final title = article["title"] ?? "";
                      final source = article["source"]?["name"] ?? "Unknown";

                      return Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 274.h,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(
                                  AppAssets.article,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 274.h,
                                ),
                          ),
                          Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Color.fromRGBO(0, 0, 0, 0),
                                  Color.fromRGBO(0, 0, 0, 0.3),
                                ],
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 9,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      title,
                                      style: AppTextStyle.fs16fw500Cw,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),
                                  ),
                                  Text(
                                    source,
                                    style: AppTextStyle.fs14fw400Cw,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    options: CarouselOptions(
                      height: 274,
                      viewportFraction: 1,
                      autoPlay: true,
                      onPageChanged: (index, reason) =>
                          cubit.changeIndex(index),
                    ),
                  ),
                ),
                SizedBox(height: 19.h),
                AnimatedSmoothIndicator(
                  activeIndex: cubit.currentIndex,
                  count: articles.length,
                  effect: const WormEffect(
                    activeDotColor: AppColor.blue,
                    dotColor: AppColor.greyLight,
                    dotHeight: 9,
                    dotWidth: 9,
                    type: WormType.thin,
                  ),
                  onDotClicked: (index) =>
                      cubit.controller.animateToPage(index),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
