import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_route/ui/home/screen/home_screen.dart';

import 'core/resources/AppTheme.dart';
import 'core/resources/RoutesManager.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: Apptheme.lightTheme,
          debugShowCheckedModeBanner: false,
          routes: {
            RoutesManager.home:(_)=>HomeScreen()
          },
          initialRoute: RoutesManager.home,
        );
      },
    );
  }
}

