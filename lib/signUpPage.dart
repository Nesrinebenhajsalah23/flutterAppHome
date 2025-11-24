import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tp1/homePage.dart';

class Signuppage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPswdController = TextEditingController();

  Signuppage({super.key});

  Future<void> signup(BuildContext context, String email, String password) async {
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Homepage()));

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Signup Successful! Welcome ${userCredential.user?.email}")),
      );

      Navigator.pop(context); // Retour à la page login
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup Failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height - 50,
          padding: const EdgeInsets.symmetric(horizontal: 40),
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Column(
                children: [
                  SizedBox(height: 60),
                  Text("Sign up",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
                  Text("Create an account"),
                ],
              ),

              Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none),
                      hintText: "UserName",
                      fillColor: Colors.purple.withOpacity(0.1),
                      filled: true,
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  SizedBox(height: 18),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none),
                      hintText: "Email",
                      fillColor: Colors.purple.withOpacity(0.1),
                      filled: true,
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  SizedBox(height: 18),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none),
                      hintText: "Password",
                      fillColor: Colors.purple.withOpacity(0.1),
                      filled: true,
                      prefixIcon: Icon(Icons.password),
                    ),
                  ),
                  SizedBox(height: 18),
                  TextField(
                    controller: _confirmPswdController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none),
                      hintText: "Confirm Password",
                      fillColor: Colors.purple.withOpacity(0.1),
                      filled: true,
                      prefixIcon: Icon(Icons.password),
                    ),
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: () {
                  final email = _emailController.text.trim();
                  final password = _passwordController.text.trim();
                  final confirmPassword = _confirmPswdController.text.trim();

                  if (password != confirmPassword) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Passwords do not match")),
                    );
                    return;
                  }

                  signup(context, email, password);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: const StadiumBorder(),
                ),
                child: const Text("Sign Up",
                    style: TextStyle(color: Colors.white)),
              ),

              const Center(child: Text("OR")),

              Container(
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.purple),
                ),
                child: TextButton(
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: AssetImage("assets/g.png"),
                              fit: BoxFit.cover),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
