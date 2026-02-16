import 'package:flutter/material.dart';
import 'package:myfurni_app/screens/bottom_nav_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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

                    const SizedBox(height: 25),

                    /// EMAIL
                    _inputField("Email"),

                    const SizedBox(height: 16),

                    /// PASSWORD
                    _inputField("Password", obscure: true),

                    const SizedBox(height: 24),

                    /// LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainScreen(),
                            ),
                          );
                        },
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

                    /// OR DIVIDER
                    Row(
                      children: const [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text("Or"),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// SOCIAL BUTTONS
                    _socialButton(Icons.apple, "Continue with Apple"),
                    const SizedBox(height: 12),

                    _socialButton(Icons.g_mobiledata, "Continue with Google"),
                    const SizedBox(height: 12),

                    _socialButton(Icons.facebook, "Continue with Facebook"),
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
Widget _inputField(String hint, {bool obscure = false}) {
  return TextField(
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
        horizontal: 20,
        vertical: 18,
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
