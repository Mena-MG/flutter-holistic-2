//  LoginPage
import 'package:flutter/material.dart';
import 'package:mina/pages/Signup.dart';
import 'package:mina/pages/homescrean.dart';
import 'package:mina/provider/AuthProvider.dart';
import 'package:mina/widget/Customtext.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF5E0006),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Icon(Icons.man_2, size: 100, color: Color(0xFF9B0F06)),
            const SizedBox(height: 100),
            Customtext(
              text: "Email",
              icon: Icons.email,
              controller: email,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else if (!val.contains("@"))
                  return "must be in email form";
                else
                  return null;
              },
            ),
            const SizedBox(height: 20),
            Customtext(
              text: "Password",
              icon: Icons.password,
              controller: password,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else if (val.length < 6)
                  return "must be at least 6";
                else
                  return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  await authProvider.SignIns(
                    email: email.text,
                    password: password.text,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          authProvider.Model?.message ?? 'An error occurred',
                        ),
                      ),
                    );
                    if (authProvider.Model?.statusCode == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    }
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B0F06),
              ),
              child: const Text("Login", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            const Text("Don't have an account?"),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Signup()),
                );
              },
              child: const Text(
                "Sign Up",
                style: TextStyle(color: const Color(0xFF9B0F06)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
