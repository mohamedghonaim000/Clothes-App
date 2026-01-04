class Products {
  final int? id;
  final String? title;
  final double? price;
  final String? image;
  final String? description;
  final String? category;

  Products({
    this.id,
    this.title,
    this.price,
    this.image,
    this.description,
    this.category,
  });

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num?)?.toDouble(),
      image: json['image'],
      description: json['description'],
      category: json['category'],
    );
  }
}
