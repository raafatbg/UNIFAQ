import 'package:flutter/material.dart';
import 'package:unifaq/Core/Routing/routes.dart';
import 'package:unifaq/Features/Home/ui/home.dart';
import 'package:unifaq/Features/Login/ui/login.dart';
import 'package:unifaq/Features/Onboarding/onboarding.dart';
import 'package:unifaq/Features/SignUp/ui/widgets/signup.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const Onboarding());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const SignIn());
      case Routes.signup:
        return MaterialPageRoute(builder: (_) => const Signup());
      case Routes.home:
        // Assuming you have a HomePage widget
        return MaterialPageRoute(builder: (_) => const HomePage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Page not found: ${settings.name}')),
          ),
        );
    }
  }
}
