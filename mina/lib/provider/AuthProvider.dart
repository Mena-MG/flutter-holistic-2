// AuthProvider
import 'package:flutter/material.dart';
import 'package:mina/model/Auth.dart';
import 'package:mina/services/AuthServices.dart';

class AuthProvider extends ChangeNotifier {
  Auth? Model;
  Future<void> SiginUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    Model = await AuthServices().SignUp(
      name: name,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future<void> SignIns({
    required String email,
    required String password,
  }) async { 
    Model = await AuthServices().SignIN(email, password);
    notifyListeners();
  }
}