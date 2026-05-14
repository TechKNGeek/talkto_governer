import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home.dart';
import 'signup.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF300202), // Dark Red
              Color(0xFF962F2F), // Firebrick Red
              Color(0xFFD19292), // Soft Red Accent
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: Colors.white,
                  elevation: 10,
                  shadowColor: Colors.red.withOpacity(0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Logo
                        const Image(
                          image: AssetImage('assets/logo.png'),
                          height: 100,
                          width: 100,
                        ),
                        const SizedBox(height: 10),

                        // Login Title
                        Text(
                          "login".tr,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF962F2F),
                            fontFamily: 'Roboto',
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Phone Number Field
                        TextField(
                          controller: phoneController,
                          style: const TextStyle(color: Colors.black87),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.red.withOpacity(0.1),
                            prefixIcon: const Icon(Icons.phone,
                                color: Color(0xFF962F2F)),
                            labelText: "mobile_number".tr,
                            labelStyle:
                                const TextStyle(color: Color(0xFF962F2F)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 15),

                        // Password Field
                        TextField(
                          controller: passwordController,
                          style: const TextStyle(color: Colors.black87),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.red.withOpacity(0.1),
                            prefixIcon: const Icon(Icons.lock,
                                color: Color(0xFF962F2F)),
                            labelText: "password".tr,
                            labelStyle:
                                const TextStyle(color: Color(0xFF962F2F)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          obscureText: true,
                        ),
                        const SizedBox(height: 15),

                        // Forgot Password Button
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              "forgot_password".tr,
                              style: const TextStyle(color: Color(0xFF962F2F)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Hardcoded phone number and password check
                              if (phoneController.text == '0777472567' &&
                                  passwordController.text == '123456') {
                                Get.to(() => HomeScreen());
                              } else {
                                // Show error if login fails
                                Get.snackbar(
                                  'Error',
                                  'Invalid phone number or password.',
                                  snackPosition: SnackPosition.BOTTOM,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF962F2F),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              elevation: 6,
                            ),
                            child: Text(
                              "login_button".tr,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Signup Button
                        TextButton(
                          onPressed: () {
                            Get.to(() => SignupScreen());
                          },
                          child: Text(
                            "signup_prompt".tr,
                            style: const TextStyle(
                                color: Color(0xFF962F2F), fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
