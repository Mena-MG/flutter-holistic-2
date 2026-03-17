//AuthService
import 'package:dio/dio.dart';
import 'package:mina/model/Auth.dart';

class AuthServices {
  Future<Auth> SignUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    try {
      Response res = await Dio().post(
        'https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',
        data: {
          "name": name,
          "phoneNumber": phoneNumber,
          "email": email,
          "password": password,
        },
      );
      return Auth.fromJson(res.data);
    } on DioException catch (e) {
      if (e.response != null && e.response!.data is Map<String, dynamic>) {
        return Auth.fromJson(e.response!.data);
      }
      return Auth(message: "Connection Error: ${e.message}", statusCode: false);
    }
  }

  Future<Auth> SignIN(String email, String password) async {
    try {
      Response res = await Dio().post(
        'https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',
        data: {"email": email, "password": password},
      );
      return Auth.fromJson(res.data);
    } on DioException catch (e) {
      if (e.response != null && e.response!.data is Map<String, dynamic>) {
        return Auth.fromJson(e.response!.data);
      }
      return Auth(message: "Login Failed: ${e.message}", statusCode: false);
    }
  }
}




// Apis for mobile application Mission
// 3- Apis for Library App Mission
// https://librarysystemflutterteam.runasp.net/api/Registration/SignUp

// https://librarysystemflutterteam.runasp.net/api/Registration/SignIn

// library 
// https://librarysystemflutterteam.runasp.net/api/Book/GetBooks
