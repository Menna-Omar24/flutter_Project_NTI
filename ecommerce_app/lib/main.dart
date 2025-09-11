import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:flutter/material.dart';
import 'core/app/yum_quick.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  runApp(const YumQuick());
}
