class Auth {
  String? message;
  bool? statusCode; // Changed from isAuth to statusCode
  Auth({this.message, this.statusCode}); // Updated constructor
  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
        message: json["message"], statusCode: json["statusCode"]); // Updated field name
  }
}