import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'bottom_nav_screen.dart'; // buyer
import 'seller_browse_screen.dart'; // seller
import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();

}


class _RegisterScreenState extends State<RegisterScreen> {

   void registerUser() async {

  print("Register clicked");

  String name = nameController.text.trim();
  String email = emailController.text.trim();
  String password = passwordController.text.trim();

  //empty field validation
  
  if (name.isEmpty ||
      email.isEmpty ||
      password.isEmpty) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(
        content: Text(
          "Please fill in all fields",
        ),
      ),
    );

    return;
  }

  //email format validation
  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
      .hasMatch(email)) {

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Please enter a valid email address",
        ),
      ),
    );

    return;
  }
  //password validation
  if (password.length < 6) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Password must be at least 6 characters",
        ),
      ),
    );
    return;
  }

  String userType =
      selectedRole == "Buyer"
          ? "Buyer"
          : "Seller";

  var response = await ApiService.register(
    name,
    email,
    password,
    userType,
  );

  print(response);

  if (response["message"] == "User registered") {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Registration successful",
        ),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );

  

  } else {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          response["message"]
              ?? "Registration failed",
        ),
      ),
    );
  }
}

  /// Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Dropdown role
  String selectedRole = "Buyer";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// 🔥 TOP IMAGE
            SizedBox(
              height: 260,
              width: double.infinity,
              child: Image.asset(
                "assets/images/loginsofa.jpg",
                fit: BoxFit.cover,
              ),
            ),

            /// 🔥 FLOATING CONTAINER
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
                      "Create account",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// SIGN IN
                    Row(
                      children: [
                        const Text(
                          "Already have account ? ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign in",
                            style: TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 25),

                    _inputField("Name", controller: nameController),
                    const SizedBox(height: 16),

                    _inputField("Email", controller: emailController),
                    const SizedBox(height: 16),

                    _inputField(
                      "Password",
                      obscure: true,
                      controller: passwordController,
                    ),

                    const SizedBox(height: 16),

                    /// 🔥 DROPDOWN (Buyer/Seller)
                    DropdownButtonFormField<String>(
                      value: selectedRole,
                      items: const [
                        DropdownMenuItem(
                          value: "Buyer",
                          child: Text("Buyer"),
                        ),
                        DropdownMenuItem(
                          value: "Seller",
                          child: Text("Seller"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedRole = value!;
                        });
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[100],
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(
                            color: Colors.indigo,
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// REGISTER BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                         
                          
                          registerUser();
                          /// 🔥 ROLE-BASED NAVIGATION
                         /* if (selectedRole == "seller") {

                            registerUser();
                            
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const SellerProductScreen(),
                              ),
                            );

                          } else {

                            registerUser();

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const MainScreen(),
                              ),
                            );

                          }
                        }, */
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Register",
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
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔥 REUSABLE INPUT FIELD
Widget _inputField(
  String hint, {
  bool obscure = false,
  TextEditingController? controller,
}) {
  return TextField(
    controller: controller,
    obscureText: obscure,
    cursorColor: Colors.indigo,
    decoration: InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.grey[100],
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
          width: 1.4,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.indigo,
          width: 2,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
    ),
  );
}
