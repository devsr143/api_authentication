import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/view_model.dart';
import 'Home_page.dart';

class Authpage extends StatefulWidget {
  const Authpage({super.key});

  @override
  State<Authpage> createState() => _AuthpageState();
}

class _AuthpageState extends State<Authpage> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return  Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.only(left: 30,right: 30,top: 300),
        child: Column(
          spacing: 20,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "EMAIL",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
                )
              ),
            ),
            TextField(
              controller:  passwordController,
                decoration: InputDecoration(labelText: "PASSWORD",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
                  )
              ),
            // obscureText: true,
            ),
            SizedBox(
              width: 350,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.red),
                ),
                onPressed: () async {
                  final success = await authProvider.login(
                    emailController.text,
                    passwordController.text,
                  );
                  if (success) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login failed",style: TextStyle(color: Colors.white),)),
                    );
                  }
                },
                child: const Text("LOGIN",style: TextStyle(color: Colors.white),),
              ),
            ),
          ]
        ),
      ),
    );
  }
}
