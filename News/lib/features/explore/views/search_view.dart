import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_color.dart';
import '../../../core/utils/app_text_style.dart';
import '../../../core/widgets/custom_svg_wrapper.dart';
import '../cubit/search_cubit/search_cubit.dart';
import '../cubit/search_cubit/search_state.dart';
import '../data/repo/explore_repo.dart';
import '../data/models/explore_response_model.dart';

class SearchView extends StatefulWidget {
  static const String id = "/search";
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late TabController _tabController;
  final List<String> categories = ["All", "Travel", "Technology", "Business"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(ExploreRepo()),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Search bar
              Padding(
                padding: EdgeInsets.only(top: 32.h, left: 16.w, right: 16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _controller,
                        onChanged: (query) {
                          SearchCubit.get(context).searchArticles(query);
                        },
                        style: AppTextStyle.fs17Fw400CB,
                        decoration: InputDecoration(
                          hintText: 'Search ...',
                          hintStyle: AppTextStyle.fs17Fw400CB,
                          filled: true,
                          fillColor: AppColor.lightGrey,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: CustomSvgWrapper(svgPath: AppAssets.search),
                          ),
                          suffixIcon: _controller.text.isNotEmpty
                              ? IconButton(
                            onPressed: () {
                              _controller.clear();
                              SearchCubit.get(context).searchArticles('');
                            },
                            icon: SizedBox(
                              width: 32.w,
                              height: 32.h,
                              child: CustomSvgWrapper(svgPath: AppAssets.closeCircleFill),
                            ),
                          )
                              : null,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Cancel",
                        style: AppTextStyle.fs17Fw400CB.copyWith(color: AppColor.blue),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),
              // Tabs
              TabBar(
                controller: _tabController,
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
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(color: AppColor.greyLight),
                      ),
                      child: Text(
                        e,
                        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                }).toList(),
              ),
              // Tab content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: categories.map((category) {
                    return BlocBuilder<SearchCubit, SearchState>(
                      builder: (context, state) {
                        List<Articles> results = [];
                        if (state is SearchSuccess) {
                          // فلترة ذكية حسب title وdescription
                          results = SearchCubit.get(context).filterByCategory(state.results, category);
                        }

                        if (state is SearchLoading) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is SearchError) {
                          return Center(child: Text(state.message));
                        }
                        if (results.isEmpty) {
                          return Center(child: Text("No results in $category"));
                        }

                        return ListView.separated(
                          padding: EdgeInsets.all(16.w),
                          itemCount: results.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.h),
                          itemBuilder: (_, index) {
                            final article = results[index];
                            return Card(
                              margin: EdgeInsets.only(bottom: 12.h),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                              child: ListTile(
                                leading: article.urlToImage != null
                                    ? Image.network(article.urlToImage!, width: 60.w, fit: BoxFit.cover)
                                    : Image.asset(AppAssets.bookmark1, width: 60.w),
                                title: Text(article.title ?? '', style: AppTextStyle.fs17Fw400CB),
                                subtitle: Text(
                                  article.source?.name ?? '',
                                  style: AppTextStyle.fs17Fw400CB.copyWith(color: AppColor.blackLight),
                                ),
                              ),
                            );
                          },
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
}
