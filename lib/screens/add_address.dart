import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/constants/app_colors.dart';
import 'package:open_fashion/models/address_model.dart';
import 'package:open_fashion/widgets/custom_appbar.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key});

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for each input field
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController zipController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    zipController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final underlineBorder = UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade300),
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppbar(isDark: false),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const Gap(20),
                        Center(
                          child: Text(
                            "Add shipping address".toUpperCase(),
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        const Gap(5),
                        Center(
                          child: SvgPicture.asset(
                            "assets/svgs/line.svg",
                            width: 164,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        const Gap(20),
      
                        // First and Last Name
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: firstNameController,
                                decoration: InputDecoration(
                                  labelText: 'First name',
                                  border: underlineBorder,
                                  enabledBorder: underlineBorder,
                                  focusedBorder: underlineBorder,
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your first name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                controller: lastNameController,
                                decoration: InputDecoration(
                                  labelText: 'Last name',
                                  border: underlineBorder,
                                  enabledBorder: underlineBorder,
                                  focusedBorder: underlineBorder,
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your last name';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const Gap(20),
      
                        // Address
                        TextFormField(
                          controller: addressController,
                          decoration: InputDecoration(
                            labelText: 'Address',
                            border: underlineBorder,
                            enabledBorder: underlineBorder,
                            focusedBorder: underlineBorder,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your address';
                            }
                            return null;
                          },
                        ),
                        const Gap(20),
      
                        // City
                        TextFormField(
                          controller: cityController,
                          decoration: InputDecoration(
                            labelText: 'City',
                            border: underlineBorder,
                            enabledBorder: underlineBorder,
                            focusedBorder: underlineBorder,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your city';
                            }
                            return null;
                          },
                        ),
                        const Gap(20),
      
                        // State and ZIP code
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: stateController,
                                decoration: InputDecoration(
                                  labelText: 'State',
                                  border: underlineBorder,
                                  enabledBorder: underlineBorder,
                                  focusedBorder: underlineBorder,
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Enter your state';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                controller: zipController,
                                decoration: InputDecoration(
                                  labelText: 'ZIP code',
                                  border: underlineBorder,
                                  enabledBorder: underlineBorder,
                                  focusedBorder: underlineBorder,
                                ),
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Enter ZIP code';
                                  }
                                  if (value.length < 4) {
                                    return 'Invalid ZIP';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const Gap(20),
      
                        // Phone number
                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: 'Phone number',
                            border: underlineBorder,
                            enabledBorder: underlineBorder,
                            focusedBorder: underlineBorder,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your phone number';
                            }
                            if (!RegExp(r'^[0-9]{10,15}$').hasMatch(value)) {
                              return 'Enter a valid phone number';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                _buildAddNowButton(context),
                const Gap(30),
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
        if (_formKey.currentState!.validate()) {
          // Example: process form data
          debugPrint('✅ Form is valid!');
          debugPrint('First Name: ${firstNameController.text}');
          debugPrint('Last Name: ${lastNameController.text}');
          debugPrint('Address: ${addressController.text}');
          debugPrint('City: ${cityController.text}');
          debugPrint('State: ${stateController.text}');
          debugPrint('ZIP: ${zipController.text}');
          debugPrint('Phone: ${phoneController.text}');
          Navigator.pop(
            context,
            Address(
              fName: firstNameController.text,
              lName: lastNameController.text,
              address: addressController.text,
              city: cityController.text,
              state: stateController.text,
              zipCode: zipController.text,
              phoneNumber: phoneController.text,
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 20),
        width: double.infinity,
        height: 50,
        decoration: const BoxDecoration(color: AppColors.primaryColor),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/svgs/shopping_bag.svg",
              color: Colors.white,
            ),
            const Gap(10),
            const Text(
              "Add now",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
