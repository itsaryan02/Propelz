import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../onboarding/providers/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController mobileController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController streetController;
  late TextEditingController cityController;
  late TextEditingController pincodeController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    mobileController = TextEditingController(text: authProvider.customerMobile);

    firstNameController = TextEditingController(text: authProvider.firstName);

    lastNameController = TextEditingController(text: authProvider.lastName);

    streetController = TextEditingController(text: authProvider.street);

    cityController = TextEditingController(text: authProvider.city);

    pincodeController = TextEditingController(text: authProvider.pincode);
  }

  @override
  void dispose() {
    mobileController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    streetController.dispose();
    cityController.dispose();
    pincodeController.dispose();

    super.dispose();
  }

  bool isValidMobile(String mobile) {
    return RegExp(r'^[0-9]{10}$').hasMatch(mobile);
  }

  bool isValidPincode(String pin) {
    return RegExp(r'^[0-9]{6}$').hasMatch(pin);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: _formKey,

            child: Column(
              children: [
                /// TOP BAR
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      "My Profile",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    const SizedBox(width: 48),
                  ],
                ),

                const SizedBox(height: 35),

                /// PROFILE HEADER
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xff2196F3), Color(0xff42A5F5)],
                    ),

                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.18),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      /// PROFILE IMAGE
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),

                            child: const CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.white,

                              child: Icon(
                                Icons.person,
                                size: 55,
                                color: Colors.blue,
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 0,
                            right: 0,

                            child: Container(
                              padding: const EdgeInsets.all(8),

                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.edit,
                                size: 18,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      Text(
                        "${provider.firstName} ${provider.lastName}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        provider.customerMobile,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: const Text(
                          "Verified Customer",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// PROFILE FORM CARD
                Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Personal Information",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 25),

                      buildField(
                        controller: mobileController,
                        label: "Mobile Number",
                        icon: Icons.phone_android,
                        keyboard: TextInputType.number,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter mobile number";
                          }

                          if (!isValidMobile(value)) {
                            return "Enter valid 10 digit mobile number";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      buildField(
                        controller: firstNameController,
                        label: "First Name",
                        icon: Icons.person_outline,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter first name";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      buildField(
                        controller: lastNameController,
                        label: "Last Name",
                        icon: Icons.person_outline,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter last name";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      buildField(
                        controller: streetController,
                        label: "Street Address",
                        icon: Icons.home_outlined,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter street address";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      buildField(
                        controller: cityController,
                        label: "City",
                        icon: Icons.location_city_outlined,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter city";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      buildField(
                        controller: pincodeController,
                        label: "Pincode",
                        icon: Icons.pin_drop_outlined,
                        keyboard: TextInputType.number,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Enter pincode";
                          }

                          if (!isValidPincode(value)) {
                            return "Enter valid 6 digit pincode";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 32),

                      /// SAVE BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              provider.saveCustomerData(
                                mobile: mobileController.text.trim(),
                                first: firstNameController.text.trim(),
                                last: lastNameController.text.trim(),
                                streetAddress: streetController.text.trim(),
                                cityName: cityController.text.trim(),
                                pin: pincodeController.text.trim(),
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Profile Updated Successfully"),
                                ),
                              );

                              setState(() {});
                            }
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          child: const Text(
                            "Save Changes",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboard,

      decoration: InputDecoration(
        labelText: label,

        prefixIcon: Icon(icon, color: Colors.blue),

        filled: true,
        fillColor: const Color(0xffF8F9FC),

        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
