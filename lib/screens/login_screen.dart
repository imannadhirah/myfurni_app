import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'bottom_nav_screen.dart'; // buyer
import 'seller_browse_screen.dart'; // seller
import '../services/api_service.dart';
import 'seller_bottom_nav_screen.dart'; // seller

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔥 TOP HERO IMAGE
            SizedBox(
              height: 260,
              width: double.infinity,
              child: Image.asset(
                "assets/images/loginsofa.jpg", // <-- CHANGE to your image
                fit: BoxFit.cover,
              ),
            ),

            /// 🔥 FLOATING CARD
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),

                decoration: const BoxDecoration(
                  color: Color(0xfff2f2f2),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    const Text(
                      "Welcome",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// SIGN UP
                    Row(
                      children: [

                        const Text(
                          "Dont have an account ? ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign up",
                            style: TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// EMAIL
                    _inputField("Email", controller: emailController),

                    const SizedBox(height: 16),

                    /// PASSWORD
                    _inputField("Password", obscure: true, controller: passwordController),

                    const SizedBox(height: 24),

                    /// LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(

                      onPressed: () async {
                        print("Login button pressed");
                        String email = emailController.text.trim();
                        String password = passwordController.text.trim();

                        //empty field validation
                        if (email.isEmpty || password.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please fill in all fields")),
                          );
                          return;
                        }

                        //email format validation
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please enter a valid email address")),
                          );
                          return;
                        }

                        final result = await ApiService.login(email, password);

                        if (result["message"] == "Login successful") {
                          String userType = result["userType"];
                          String userId = result["user_id"];

                          if (userType == "Seller") {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SellerMainScreen(
                                  userId: userId,
                                )),
                            );
                          } else if (userType == "Buyer") {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => MainScreen(userId: userId)),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(result["message"])),
                          );
                        }},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// 🔥 INPUT FIELD WIDGET
Widget _inputField(String hint, {bool obscure = false, TextEditingController? controller}) {
  return TextField(
    controller: controller,
    obscureText: obscure,
    cursorColor: Colors.indigo,
    decoration: InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],

      /// NORMAL BORDER
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: Colors.grey.shade400,
          width: 1,
        ),
      ),

      /// WHEN USER CLICKS
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.indigo,
          width: 2,
        ),
      ),

      /// DEFAULT BORDER (fallback)
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
    ),

  );
}

/// 🔥 SOCIAL BUTTON
Widget _socialButton(IconData icon, String text) {
  return Container(
    width: double.infinity,
    height: 52,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.grey.shade400),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon),
        const SizedBox(width: 10),
        Text(text),
      ],
    ),
  );
}
