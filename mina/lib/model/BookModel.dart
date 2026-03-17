class BookModel {
  num? id;
  String? image;
  num? price;
  String? title;
  String? author;
  String? description;
  num? rate;

  BookModel({
    this.id,
    this.image,
    this.price,
    this.title,
    this.author,
    this.description,
    this.rate,
  });
}

class book {
  final List<BookModel> bookss;
  book({required this.bookss});
  factory book.fromJson({required List json}) {
    final List<BookModel> tempList = json.map<BookModel>((json) {
      return BookModel(
        id: json["id"],
        image: json["imageUrl"],
        price: json["price"],
        title: json["title"],
        author: json["author"],
        description: json["description"],
        rate: json["rate"],
      );
    }).toList();
    return book(bookss: tempList);
  }
}