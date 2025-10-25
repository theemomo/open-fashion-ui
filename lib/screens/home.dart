import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ionicons/ionicons.dart';
import 'package:open_fashion/constants/app_colors.dart';
import 'package:open_fashion/models/cover_model.dart';
import 'package:open_fashion/models/product_model.dart';
import 'package:open_fashion/screens/checkout.dart';
import 'package:open_fashion/widgets/custom_appbar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: CustomAppbar(isDark: true),
      body: Stack(
        children: [
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/text/10.svg"),
          ),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/text/October.svg"),
          ),
          Positioned(
            top: 85,
            left: 0,
            right: 0,
            child: SvgPicture.asset("assets/text/Collection.svg"),
          ),

          SingleChildScrollView(
            child: Column(
              children: [
                Gap(100),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: Stack(
                      children: [
                        Image.asset("assets/home/hijab.png"),
                        Positioned(
                          top: 320,
                          left: 180,
                          right: 0,
                          child: SvgPicture.asset(
                            "assets/text/10.svg",
                            width: 243,
                            height: 175,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(20),
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => Checkout(
                              name: products[index].name,
                              image: products[index].image,
                              description: products[index].description,
                              price:
                                  '\$${products[index].price.toStringAsFixed(2)}',
                            ),
                          ),
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                image: DecorationImage(
                                  image: AssetImage(products[index].image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          const Gap(10),
                          Text(
                            products[index].name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '\$${products[index].price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Color(0xffDD8560),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Gap(20),
                Text(
                  "You may also like".toUpperCase(),
                  style: TextStyle(
                    letterSpacing: 4,
                    height: 3,
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                SvgPicture.asset(
                  "assets/svgs/line.svg",
                  width: 164,
                  color: Colors.white,
                ),
                // Gap(20),
                Container(
                  margin: EdgeInsets.all(20),
                  height: 400,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: covers.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              covers[index].image,
                              width: 280,
                              height: 330,
                              fit: BoxFit.cover,
                            ),
                            const Gap(20),
                            Text(
                              covers[index].title,
                              style: const TextStyle(
                                letterSpacing: 2,
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  decoration: BoxDecoration(color: Colors.white),
                  child: Column(
                    children: [
                      Gap(50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Ionicons.logo_twitter,
                            color: AppColors.primaryColor,
                          ),
                          Gap(30),
                          Icon(
                            Ionicons.logo_facebook,
                            color: AppColors.primaryColor,
                          ),
                          Gap(30),
                          Icon(
                            Ionicons.logo_instagram,
                            color: AppColors.primaryColor,
                          ),
                        ],
                      ),
                      Gap(20),
                      SvgPicture.asset(
                        "assets/svgs/line.svg",
                        width: 164,
                        color: AppColors.primaryColor,
                      ),
                      Gap(20),
                      Text(
                        'support@openui.design+\n60 825 876\n08:00 - 22:00 - Everyday',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          height: 2,
                        ),
                      ),
                      Gap(20),
                      SvgPicture.asset(
                        "assets/svgs/line.svg",
                        width: 164,
                        color: AppColors.primaryColor,
                      ),
                      Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "About",
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Contact",
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "Blog",
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      Gap(50),
                      Text(
                        'Copyright© OpenUI All Rights Reserved.',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                      Gap(50),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
