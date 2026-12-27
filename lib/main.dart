import 'package:flutter/material.dart';
import 'package:fruitshub/core/helper/functions/on_generate_routes.dart';
import 'package:fruitshub/features/splash/presentation/view/splash_view.dart';

void main() {
  runApp(const FruitsHub());
}

class FruitsHub extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: onGenerateRoute,
      initialRoute: SplashView.routeName,
      debugShowCheckedModeBanner: false,
    );
  }
}