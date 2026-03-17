// BookProvider
import 'package:flutter/material.dart';
import 'package:mina/model/BookModel.dart';
import 'package:mina/services/BookServis.dart';
// import 'package:flutter_application_1/models/book_model.dart';
// import 'package:flutter_application_1/models/auth_model.dart';
// import 'package:flutter_application_1/servses/bookservis.dart';

class BookProvider extends ChangeNotifier {
  // book? nn;
  book? n1;
  String? massage;

  Future<void> getall() async {
    try {
      n1 = await BookServis().getall();
    } catch (e) {
      massage = e.toString();
    }

    notifyListeners();
  }
}
