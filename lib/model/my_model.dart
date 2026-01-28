class ProductModel {
  int? id;
  String? title;
  int? price;
  double? rating;
  String? thumbnail;

  ProductModel({this.id, this.title, this.price, this.rating, this.thumbnail});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price: json["price"],
      rating: (json["rating"] as num?)?.toDouble(),
      thumbnail: json["thumbnail"],
    );
  }
}
