class ProductsModel {
  final int id;
  final String title;
  final String price;
  final String description;
  final String category;
  final String image;
  final RatingModel? rating;

  ProductsModel({
    required this.id,
    required this.category,
    required this.description,
    required this.image,
    required this.price,
    required this.title,
    required this.rating,
  });

  factory ProductsModel.fromJson(json) {
    return ProductsModel(
      id: json["id"],
      category: json["category"],
      description: json["description"],
      image: json['image'],
      price: json['price'].toString(),
      title: json['title'],
      rating:json["rating"] == null? null : RatingModel.fromJson(json['rating'])
    );
  }
}

class RatingModel {
  final double rate;
  final int count;

  RatingModel({required this.count, required this.rate});
  factory RatingModel.fromJson(json) {
    return RatingModel(count: json["count"], rate: json['rate']);
  }
}
