// CountryServices
import 'package:dio/dio.dart';

import 'package:mina/model/BookModel.dart';

class BookServis {
  Future<book> getall() async {
    Response res = await Dio().get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");
    return book.fromJson(json: res.data);
  }
}
