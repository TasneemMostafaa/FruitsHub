import 'package:flutter/material.dart';
import 'package:fruitshub/constants.dart';
import 'package:fruitshub/core/utils/app_styles.dart';
import 'package:fruitshub/features/auth/presentation/views/login_view.dart';
import 'package:svg_flutter/svg.dart';

class PageViewItem extends StatelessWidget {
  const new({super.key, required this.image, required this.backgroundImage, required this.subtitle, required this.title
  , required this.isVisible});
  final String image, backgroundImage, subtitle;
  final Widget title;
  final bool isVisible;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height*0.5,
          child: Stack(
            children: [
              Positioned.fill(child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill,)),
              Positioned(bottom: 0, left: 50,child: SvgPicture.asset(image)),
              Visibility(
                visible: isVisible,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed(LoginView.routeName);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text("تخط", style: AppStyles.regular13.copyWith(color: Color(0xFF949D9E)),),
                  ),
                ),
              )
            ],
          ),
        ), 
        const SizedBox(height: 48,),
        title,
        SizedBox(height: 24,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 37),
          child: Text(subtitle,style: AppStyles.semiBold13.copyWith(color: Color(0xFF4E5456)), textAlign: TextAlign.center,),
        ),
      ],
    );
  }
}