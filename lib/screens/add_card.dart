import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/constants/app_colors.dart';
import 'package:open_fashion/models/payment_method_model.dart';
import 'package:open_fashion/widgets/custom_appbar.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key});

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool showBackView = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppbar(isDark: false),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gap(20),
                Center(
                  child: Text(
                    "Payment Method".toUpperCase(),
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
            
                CreditCardWidget(
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardHolderName,
                  cvvCode: cvvCode,
                  showBackView: showBackView,
                  onCreditCardWidgetChange: (creditCardBrand) {},
                  cardBgColor: Colors.black,
                  obscureCardCvv: false,
                  obscureCardNumber: false,
                  isHolderNameVisible: true,
                ),
            
                CreditCardForm(
                  formKey: formKey,
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardHolderName,
                  cvvCode: cvvCode,
                  isCardHolderNameUpperCase: true,
                  obscureCvv: false,
                  onCreditCardModelChange: (creditCardBrand) {
                    setState(() {
                      cardNumber = creditCardBrand.cardNumber;
                      expiryDate = creditCardBrand.expiryDate;
                      cardHolderName = creditCardBrand.cardHolderName;
                      cvvCode = creditCardBrand.cvvCode;
                      showBackView = creditCardBrand.isCvvFocused;
                    });
                  },
                ),
                Gap(130),
                _buildAddNowButton(context),
                Gap(30)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddNowButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (formKey.currentState!.validate()) {
          Navigator.pop(
            context,
            PaymentMethod(
              cardNumber: cardNumber,
              cardHolderName: cardHolderName,
              expiryDate: expiryDate,
              cvv: cvvCode,
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 20),
        width: double.infinity,
        height: 50,
        decoration: const BoxDecoration(color: AppColors.primaryColor),
        child: Center(
          child: const Text(
            "Add now",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
