import 'package:flutter/material.dart';
import 'package:fruitshub/features/auth/presentation/views/login_view.dart';
import 'package:fruitshub/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:fruitshub/features/splash/presentation/view/splash_view.dart';

Route<dynamic> onGenerateRoute (RouteSettings settings){
  switch(settings.name){
    case SplashView.routeName :
    return MaterialPageRoute(builder: ((context) => const SplashView()));

    case OnBoardingView.routeName :
    return MaterialPageRoute(builder: ((context) => const OnBoardingView()));

    case LoginView.routeName :
    return MaterialPageRoute(builder: ((context) => const LoginView()));

    default:
    return MaterialPageRoute(builder: ((context) => const Scaffold()));
  }
}