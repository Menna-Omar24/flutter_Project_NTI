import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/utils/app_assets.dart';
import 'package:news/core/utils/app_color.dart';
import 'package:news/core/utils/app_padding.dart';
import 'package:news/core/utils/app_text_style.dart';
import 'package:news/features/home/views/main_view.dart';

import '../../../core/helper/navigation.dart';
import '../../../core/utils/app_route.dart';
import '../../../core/utils/app_string.dart';
import '../../../core/widgets/custom_elevated_button.dart';

class LetsStartView extends StatefulWidget {
  static const String id = AppRoute.letsStart;

  const LetsStartView({super.key});

  @override
  State<LetsStartView> createState() => _LetsStartViewState();
}

class _LetsStartViewState extends State<LetsStartView> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _titleOpacity;
  late Animation<Offset> _titleSlide;
  late Animation<double> _descOpacity;
  late Animation<Offset> _descSlide;
  late Animation<double> _buttonOpacity;
  late Animation<Offset> _buttonSlide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1800),
    );

    // Title Animation
    _titleOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.0, 0.4, curve: Curves.easeOut)),
    );
    _titleSlide = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.0, 0.4, curve: Curves.easeOut)),
    );

    // Description Animation
    _descOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.3, 0.7, curve: Curves.easeOut)),
    );
    _descSlide = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.3, 0.7, curve: Curves.easeOut)),
    );

    // Button Animation
    _buttonOpacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.6, 1.0, curve: Curves.easeOut)),
    );
    _buttonSlide = Tween<Offset>(begin: Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.6, 1.0, curve: Curves.easeOut)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            alignment: AlignmentDirectional.topStart,
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColor.blue, AppColor.lightWhite],
              ),
            ),
            child: Image.asset(
              AppAssets.bg,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.bottomEnd,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(32.r),
                  topLeft: Radius.circular(32.r),
                ),
              ),
              child: Padding(
                padding: AppPadding.paddingTop52,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _titleOpacity.value,
                          child: FractionalTranslation(
                            translation: _titleSlide.value,
                            child: Text(
                              AppString.titleLetsStart,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.fs32Fw600CBl,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 16.h),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _descOpacity.value,
                          child: FractionalTranslation(
                            translation: _descSlide.value,
                            child: Text(
                              AppString.desLetsStart,
                              style: AppTextStyle.fs18Fw400Cg,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 24.h),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _buttonOpacity.value,
                          child: FractionalTranslation(
                            translation: _buttonSlide.value,
                            child: CustomElevatedButton(
                              onPressed: () {
                                Navigation.goTo(
                                  context,
                                  MainView(),
                                  type: NavigationType.pushAndRemoveUntil,
                                );
                              },
                              textEleBtn: AppString.explore,
                              svgPath: AppAssets.arrow,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 89.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
