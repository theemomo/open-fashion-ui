import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/constants/app_colors.dart';
import 'package:open_fashion/screens/place_order.dart';
import 'package:open_fashion/widgets/custom_appbar.dart';

class Checkout extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final String price;
  const Checkout({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isDark: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Gap(20),
            Center(
              child: Text(
                "Checkout".toUpperCase(),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Gap(5),
            SvgPicture.asset(
              "assets/svgs/line.svg",
              width: 164,
              color: AppColors.primaryColor,
            ),
            Gap(30),
            Row(
              children: [
                Expanded(child: Image.asset(image, height: 150)),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(
                              letterSpacing: 2,
                              fontWeight: FontWeight.w400,
                            ),
                      ),
                      Gap(10),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Gap(10),
                      Text(
                        price,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Color(0xffDD8560),
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(20),
            Divider(color: Colors.grey.withOpacity(0.2), thickness: 1),

            ListTile(
              leading: SvgPicture.asset(
                "assets/svgs/Voucher.svg",
                color: AppColors.primaryColor,
              ),
              title: Text(
                "Add Promo Code",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Divider(color: Colors.grey.withOpacity(0.2), thickness: 1),
            ListTile(
              leading: SvgPicture.asset(
                "assets/svgs/Door to Door Delivery.svg",
                color: AppColors.primaryColor,
              ),
              title: Text(
                "Delivery",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              trailing: Text(
                "Free",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            Divider(color: Colors.grey.withOpacity(0.2), thickness: 1),
            Spacer(),
            Row(
              children: [
                Text("Total:", style: Theme.of(context).textTheme.titleMedium),
                Spacer(),
                Text(
                  price,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Color(0xffDD8560),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => PlaceOrder(
                      name: name,
                      image: image,
                      description: description,
                      price: price,
                    ),
                  ),
                );
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 20),
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(color: AppColors.primaryColor),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      "assets/svgs/shopping_bag.svg",
                      color: Colors.white,
                    ),
                    Gap(10),
                    Text(
                      "Checkout".toUpperCase(),
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
            Gap(30)
          ],
        ),
      ),
    );
  }
}
