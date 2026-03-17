// Signuppage
import 'package:flutter/material.dart';
import 'package:mina/pages/LoginPage.dart';
import 'package:mina/provider/AuthProvider.dart';
import 'package:mina/widget/Customtext.dart';
import 'package:provider/provider.dart';

class Signup extends StatefulWidget {
  Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController name = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    phone.dispose();
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text("SignUp", style: TextStyle(color: Colors.white)),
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
              text: "Name",
              icon: Icons.person,
              controller: name,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else
                  return null;
              },
            ),
            const SizedBox(height: 20),
            Customtext(
              text: "Email",
              icon: Icons.account_circle,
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
              text: "phone",
              icon: Icons.phone,
              controller: phone,
              func: (val) {
                if (val!.isEmpty)
                  return "please fill the field";
                else
                  return null;
              },
            ),
            const SizedBox(height: 20),
            Customtext(
              text: "Password",
              icon: Icons.lock,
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
                  await authProvider.SiginUp(
                    name: name.text,
                    phoneNumber: phone.text,
                    email: email.text,
                    password: password.text,
                  );
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${authProvider.Model?.message ?? 'Error'}")),
                    );
                    if (authProvider.Model?.statusCode == true) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B0F06),
              ),
              child: const Text("SignUp", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            const Text("Already have an account?"),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: const Text(
                "Login",
                style: TextStyle(color: Color(0xFF9B0F06)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
