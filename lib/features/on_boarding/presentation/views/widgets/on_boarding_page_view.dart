import 'package:flutter/material.dart';
import 'package:fruitshub/core/utils/app_images.dart';
import 'package:fruitshub/features/on_boarding/presentation/views/widgets/page_view_item.dart';

class OnBoardingPageView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      children:const [
        PageViewItem(image: Assets.assetsImagesPageViewItem1Image, backgroundImage: Assets.assetsImagesPageViewItem1BackgroundImage,
         subtitle: "اكتشف تجربة تسوق مفريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.",
          title: Row(
            children: [
              Text("مرحبًا بك في"),
              Text("Fruit"),
              Text("HUB")
            ],
          ))
      ],
    );
  }
}