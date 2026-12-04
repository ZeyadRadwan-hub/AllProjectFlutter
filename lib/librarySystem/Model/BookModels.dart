class Bookmodels {
  int id;
  String imageUrl;
  num price;
  String title;
  String author;
  String description;
  num rate;

  Bookmodels({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });

  factory Bookmodels.fromJson(Map<String, dynamic> json) {
    return Bookmodels(
      id: json['id'],
      imageUrl: json['imageUrl'],
      price: json['price'],
      title: json['title'],
      author: json['author'],
      description: json['description'],
      rate: json['rate'],
    );
  }
}
