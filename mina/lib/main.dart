import 'package:flutter/material.dart';
import 'package:mina/pages/Signup.dart';
import 'package:mina/provider/AuthProvider.dart';
import 'package:mina/provider/BookProvider.dart';
// main
import 'package:provider/provider.dart';
// import 'package:mina/pages/LoginPage.dart';
// import 'package:mina/pages/Signup.dart';
// import 'package:mina/provider/CountryProvider.dart';
// import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => BookProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFEED9B9)),
        home: Signup(),
      ),
    );
  }
}
