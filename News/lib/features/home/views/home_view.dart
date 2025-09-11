import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/features/home/views/article_view.dart';
import 'package:news/features/home/views/widget/home_carousel.dart';
import 'package:news/features/home/views/widget/custom_app_bar.dart';
import 'package:news/features/home/views/widget/custom_most_popular.dart';

import '../../../core/helper/navigation.dart';
import '../../../core/utils/app_padding.dart';
import '../../../core/utils/app_route.dart';
import '../../../core/utils/app_string.dart';
import '../../../core/utils/app_text_style.dart';
import '../cubit/most_popular_cubit/popular_cubit.dart';
import '../cubit/most_popular_cubit/popular_state.dart';

class HomeView extends StatelessWidget {
  static const String id = AppRoute.home;

  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: CustomAppBar(),
      ),
      body: SingleChildScrollView(
        key: const PageStorageKey('home'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Carousel Section
            Padding(
              padding: AppPadding.paddingH32V24,
              child: const HomeCarousel(),
            ),

            /// Most Popular Section Title + Button
            Padding(
              padding: AppPadding.paddingH32V16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppString.mostPopular, style: AppTextStyle.fs24Fw600CBl),
                  TextButton(
                    onPressed: () {
                      Navigation.goTo(
                        context,
                        const ArticleView(),
                        type: NavigationType.push,
                      );
                    },
                    child: Text(
                      AppString.seeMore,
                      style: AppTextStyle.fs16Fw600CBu,
                    ),
                  ),
                ],
              ),
            ),

            /// Most Popular Section (from API)
            BlocProvider(
              create: (context) => MostPopularCubit()..fetchMostPopular(),
              child: BlocBuilder<MostPopularCubit, MostPopularState>(
                builder: (context, state) {
                  if (state is MostPopularLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else if (state is MostPopularSuccess) {
                    final articles = state.articles;

                    return SizedBox(
                      height: 313.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: index == 0 ? 32 : 0,
                              end: index == articles.length - 1 ? 32 : 0,
                            ),
                            child: CustomMostPopular(
                              title: article["title"] ?? "",
                              subtitle: article["source"]?["name"] ?? "",
                              image:
                                  article["urlToImage"] ??
                                  "https://via.placeholder.com/150",
                            ),
                          );
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 17.h),
                        itemCount: articles.length,
                      ),
                    );
                  } else if (state is MostPopularError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(state.message),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
