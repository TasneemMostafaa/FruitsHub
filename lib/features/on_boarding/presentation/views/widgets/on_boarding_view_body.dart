import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:fruitshub/core/utils/app_colors.dart';
import 'package:fruitshub/core/utils/widgets/custom_button.dart';
import 'package:fruitshub/features/auth/presentation/views/login_view.dart';
import 'package:fruitshub/features/on_boarding/presentation/views/widgets/on_boarding_page_view.dart';

class OnBoardingViewBody extends StatefulWidget {
  const new({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  late PageController pageController;
  var currentPage = 0;

  @override
  void initState() {
    super.initState();
    pageController= PageController();
    pageController.addListener(() {
      currentPage = pageController.page!.round();
      setState(() {
        
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: OnBoardingPageView(pageController: pageController)),
        DotsIndicator(
          dotsCount: 2,
          
          decorator: DotsDecorator(
            activeColor: AppColors.primaryColor,
            color: currentPage == 1
                ? AppColors.primaryColor
                : AppColors.primaryColor.withValues(alpha: 0.5),
          ),
        ),
        SizedBox(height: 29),
        Visibility(
          visible: currentPage == 1 ? true : false,
          maintainState: true,
          maintainAnimation: true,
          maintainSize: true,

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomButton(onPressed: () {
              Navigator.of(context).pushReplacementNamed(LoginView.routeName);
            }, text: "ابدأ الآن"),
          ),
        ),
        SizedBox(height: 43),
      ],
    );
  }
}
