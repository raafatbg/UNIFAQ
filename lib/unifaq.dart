import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unifaq/Core/Routing/app_router.dart';
import 'package:unifaq/Core/Routing/routes.dart';
import 'package:unifaq/Core/theming/colors.dart';

class Unifaq extends StatelessWidget {
  final AppRouter appRouter;
  const Unifaq({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'UniFAQ',
        theme: ThemeData(
          primaryColor: PrimaryColors.mainblue,
          scaffoldBackgroundColor: background.white,
        ),
        initialRoute: Routes.home,
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );
  }
}
