import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/utils/app_assets.dart';
import 'package:news/core/utils/app_color.dart';
import 'package:news/core/utils/app_padding.dart';
import 'package:news/core/utils/app_string.dart';
import 'package:news/core/utils/app_text_style.dart';
import 'package:news/core/widgets/custom_svg_wrapper.dart';
import 'package:news/features/explore/views/search_view.dart';
import 'package:news/features/explore/views/widget/custom_explore.dart';
import '../../../core/utils/app_route.dart';
import '../cubit/explore_cubit/explore_cubit.dart';
import '../cubit/explore_cubit/explore_state.dart';
import '../data/repo/explore_repo.dart';

class ExploreView extends StatelessWidget {
  static const String id = AppRoute.explore;

  ExploreView({super.key});

  final List<String> categories = ["All", "Travel", "Technology", "Business"];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExploreCubit(ExploreRepo()),
      child: DefaultTabController(
        length: categories.length,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            title: Padding(
              padding: AppPadding.paddingH32V24,
              child: Text(AppString.explore, style: AppTextStyle.fs32Fw600CBl),
            ),
            backgroundColor: AppColor.lightWhite,
            actions: [
              InkWell(
                onTap: () => Navigator.pushNamed(context, SearchView.id),
                child: CustomSvgWrapper(svgPath: AppAssets.search),
              ),
              SizedBox(width: 32.w),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 16),
                child: TabBar(
                  isScrollable: true,
                  indicator: BoxDecoration(
                    color: AppColor.lightWhite,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  indicatorPadding: EdgeInsets.zero,
                  labelPadding: EdgeInsets.symmetric(horizontal: 8.w),
                  labelColor: AppColor.blackLight,
                  unselectedLabelColor: AppColor.blackLight,
                  labelStyle: AppTextStyle.tabLabelStyle,
                  unselectedLabelStyle: AppTextStyle.tabLabelStyle,
                  dividerColor: Colors.transparent,
                  splashFactory: NoSplash.splashFactory,
                  overlayColor: MaterialStateProperty.all(Colors.transparent),
                  tabs: categories.map((e) {
                    return Tab(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: AppColor.greyLight),
                        ),
                        child: Text(
                          e,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: categories.map((category) {
                    return BlocBuilder<ExploreCubit, ExploreState>(
                      builder: (context, state) {
                        final cubit = ExploreCubit.get(context);

                        if (!cubit.categoryCache.containsKey(category)) {
                          cubit.fetchCategory(category);
                          return Center(child: CircularProgressIndicator());
                        }

                        if (state is ExploreLoading &&
                            state.category == category) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (state is ExploreError &&
                            state.category == category) {
                          return Center(child: Text(state.message));
                        }

                        final articles =
                            cubit.categoryCache[category]?.articles ?? [];
                        if (articles.isEmpty) {
                          return Center(child: Text('No Data'));
                        }

                        final firstArticle = articles[0];

                        return SingleChildScrollView(
                          padding: AppPadding.paddingH32V24,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              firstArticle.urlToImage != null
                                  ? Image.network(
                                      firstArticle.urlToImage!,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(AppAssets.explore),
                              SizedBox(height: 12.h),
                              Text(
                                firstArticle.title ?? 'No Title',
                                style: AppTextStyle.fs24Fw600CBl,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 16.h),
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16.r,
                                    backgroundImage:
                                        firstArticle.source?.name != null
                                        ? NetworkImage(
                                            _avatarFromName(
                                              firstArticle.source!.name!,
                                            ),
                                          )
                                        : AssetImage(AppAssets.avatarExplore)
                                              as ImageProvider,
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: Text(
                                      '${firstArticle.author ?? 'Unknown Author'} · ${_formatDate(firstArticle.publishedAt)}',
                                      style: AppTextStyle.fs12Fw400Cg,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 26.h),
                              ListView.separated(
                                itemCount: articles.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 24.h),
                                itemBuilder: (_, index) {
                                  final article = articles[index];
                                  return CustomExplore(
                                    title: article.title ?? '',
                                    subtitle: article.description != null
                                        ? article.description!.split('.').first
                                        : '',
                                    image:
                                        article.urlToImage ??
                                        AppAssets.bookmark1,
                                    imageAvatar: article.source?.name != null
                                        ? _avatarFromName(article.source!.name!)
                                        : AppAssets.avatarExplore,
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day} ${_monthName(date.month)}, ${date.year}';
    } catch (e) {
      return dateStr;
    }
  }

  String _monthName(int month) {
    const names = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return names[month];
  }

  String _avatarFromName(String name) {
    return 'https://ui-avatars.com/api/?name=$name&background=random';
  }
}
