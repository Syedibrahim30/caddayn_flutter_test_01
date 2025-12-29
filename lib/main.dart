import 'package:caddayn_test_project/product_page.dart';
import 'package:caddayn_test_project/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductProvider()..fetchProducts(),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp(
            theme: ThemeData(
              appBarTheme: AppBarThemeData(backgroundColor: Colors.white),
              scaffoldBackgroundColor: Colors.white,
              useMaterial3: true, // optional but recommended
            ),
            debugShowCheckedModeBanner: false,
            home: ProductPage(),
          );
        },
      ),
    );
  }
}
