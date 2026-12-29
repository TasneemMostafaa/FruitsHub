import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:fruitshub/core/utils/app_colors.dart';
import 'package:fruitshub/core/utils/widgets/custom_button.dart';
import 'package:fruitshub/features/on_boarding/presentation/views/widgets/on_boarding_page_view.dart';

class OnBoardingViewBody extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Expanded(child: OnBoardingPageView()),
        DotsIndicator(dotsCount: 2,
        decorator: DotsDecorator(
          activeColor: AppColors.primaryColor,
          color: AppColors.primaryColor.withValues(alpha: 0.5),
        ),
        ),
        SizedBox(
          height: 29,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomButton(onPressed: (){}, text: "ابدأ الآن"),
        ),
        SizedBox(height: 43,),
      ],
    );
  }
}