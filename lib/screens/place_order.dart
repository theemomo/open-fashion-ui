import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/constants/app_colors.dart';
import 'package:open_fashion/models/address_model.dart';
import 'package:open_fashion/models/payment_method_model.dart';
import 'package:open_fashion/screens/add_address.dart';
import 'package:open_fashion/screens/add_card.dart';
import 'package:open_fashion/widgets/custom_appbar.dart';

class PlaceOrder extends StatefulWidget {
  final String name;
  final String image;
  final String description;
  final String price;
  const PlaceOrder({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  Address? _address;
  PaymentMethod? _paymentMethod;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isDark: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(20),
            Center(
              child: Text(
                "Checkout".toUpperCase(),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Gap(5),
            Center(
              child: SvgPicture.asset(
                "assets/svgs/line.svg",
                width: 164,
                color: AppColors.primaryColor,
              ),
            ),
            Gap(20),
            Text(
              "Shipping Address".toUpperCase(),
              style: TextStyle(color: Colors.black38, fontSize: 17),
            ),
            if (_address != null) ...[
              ListTile(
                onTap: () async {
                  final Address? address = await Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (context) => AddAddress()),
                  );
                  setState(() {
                    _address = address;
                  });
                },
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "   ${_address!.fName} ${_address!.lName}".toUpperCase(),
                      style: TextStyle(color: Colors.black, fontSize: 17),
                    ),
                    Text(
                      "    ${_address!.address}, ${_address!.state} ${_address!.zipCode}"
                          .toUpperCase(),
                      style: TextStyle(color: Colors.black45, fontSize: 14),
                    ),
                    Text(
                      "    ${_address!.phoneNumber}".toUpperCase(),
                      style: TextStyle(color: Colors.black45, fontSize: 14),
                    ),
                  ],
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.black38,
                  size: 16,
                ),
              ),
            ],
            if (_address == null) ...[
              Gap(10),
              _customContainer(
                "Shipping Address",
                Icons.arrow_forward_ios,
                false,
                () async {
                  final Address? address = await Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (context) => AddAddress()),
                  );
                  setState(() {
                    _address = address;
                  });
                },
              ),
            ],
            if (_paymentMethod == null) ...[
              Gap(40),
              Text(
                "Shipping Method".toUpperCase(),
                style: TextStyle(color: Colors.black38, fontSize: 17),
              ),
              _customContainer(
                "Select shipping method",
                Icons.arrow_forward_ios,
                true,
                () {},
              ),
              Gap(40),
              Text(
                "Payment Method".toUpperCase(),
                style: TextStyle(color: Colors.black38, fontSize: 17),
              ),
              _customContainer(
                "Select payment method",
                Icons.arrow_forward_ios,
                false,
                () async {
                  final PaymentMethod paymentMethod = await Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (c) => AddCard()),
                  );
                  setState(() {
                    _paymentMethod = paymentMethod;
                  });
                },
              ),
            ],
            if (_paymentMethod != null) ...[
              Gap(20),
              Text(
                "Payment Method".toUpperCase(),
                style: TextStyle(color: Colors.black38, fontSize: 17),
              ),
              Gap(10),
              ListTile(
                onTap: () async {
                  final PaymentMethod paymentMethod = await Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (c) => AddCard()),
                  );
                  setState(() {
                    _paymentMethod = paymentMethod;
                  });
                },
                leading: SvgPicture.asset("assets/svgs/MasterCard.svg"),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "**** **** **** ${_paymentMethod!.cardNumber.substring(_paymentMethod!.cardNumber.length - 4)}",
                      style: TextStyle(color: Colors.black, fontSize: 17),
                    ),
                    Text(
                      "   ${_paymentMethod!.cardHolderName}",
                      style: TextStyle(color: Colors.black45, fontSize: 14),
                    ),
                  ],
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.black38,
                  size: 16,
                ),
              ),
              Gap(20),
              Text(
                "Products".toUpperCase(),
                style: TextStyle(color: Colors.black38, fontSize: 17),
              ),
              Gap(10),
              Row(
                children: [
                  Expanded(child: Image.asset(widget.image, height: 150)),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                letterSpacing: 2,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        Gap(10),
                        Text(
                          widget.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Gap(10),
                        Text(
                          widget.price,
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
            ],
            Spacer(),
            _buildPlaceOrderButton(context),
            Gap(30),
          ],
        ),
      ),
    );
  }

  Widget _customContainer(
    String title,
    IconData icon,
    bool isFree,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffF9F9F9),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(color: AppColors.primaryColor, fontSize: 15),
                ),
                Row(
                  children: [
                    isFree
                        ? Text("Free", style: TextStyle(color: Colors.black54))
                        : Container(),
                    Gap(10),
                    Icon(icon, color: Colors.black38, size: 16),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Total:", style: Theme.of(context).textTheme.titleMedium),
            Spacer(),
            Text(
              widget.price,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Color(0xffDD8560),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            if (_address != null && _paymentMethod != null) {
            showDialog(
              context: context,
              builder: (context) => Dialog(
                child: Container(
                  height: 520,
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Align(
                              alignment: Alignment.topRight,
                              child: Icon(CupertinoIcons.clear),
                            ),
                          ),
                        ),
                        Gap(30),
                        Text(
                          "Payment Success".toUpperCase(),
                          style: TextStyle(fontSize: 17),
                        ),
                        Gap(30),
                        SvgPicture.asset(
                          "assets/svgs/done.svg",
                          height: 50,
                          width: 50,
                        ),
                        Gap(20),
                        Text(
                          "Your payment was success",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    
                        Text(
                          "Payment ID #1234567890",
                          style: TextStyle(fontSize: 15, color: Colors.black54),
                        ),
                        Gap(40),
                        Text(
                          "Rate your purchase",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30.0,
                            vertical: 20,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SvgPicture.asset(
                                "assets/svgs/InLove.svg",
                                height: 50,
                                width: 50,
                                color: Color(0xffA8715A),
                              ),
                              SvgPicture.asset(
                                "assets/svgs/Happy.svg",
                                height: 50,
                                width: 50,
                                color: Color(0xffA8715A),
                              ),
                              SvgPicture.asset(
                                "assets/svgs/Disappointed.svg",
                                height: 50,
                                width: 50,
                                color: Color(0xffA8715A),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryColor,
                                minimumSize: Size(100, 50),
                                shape: RoundedRectangleBorder(),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Submit".toUpperCase(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            Gap(5),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                minimumSize: Size(100, 50),
                                shape: RoundedRectangleBorder(),
                                shadowColor: Colors.transparent,
                                side: BorderSide(
                                  color: Colors.black12,
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context);
                                Navigator.pop(context);
                              },
                              child: Text(
                                "back to home".toUpperCase(),
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
            }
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
                  "Place Order".toUpperCase(),
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
