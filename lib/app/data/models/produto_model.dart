class ProdutoModel {
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final List<String> images;

  ProdutoModel(
    this.title,
    this.description,
    this.category,
    this.price,
    this.discountPercentage,
    this.rating,
    this.stock,
    this.tags,
    this.images,
  );

  factory ProdutoModel.fromMap(Map<String, dynamic> map) {
    return ProdutoModel(
      map['title'],
      map['description'],
      map['category'],
      map['price'] * 1.0,
      map['discountPercentage'] * 1.0,
      map['rating'] * 1.0,
      map['stock'],
      List<String>.from((map['tags']) as List),
      List<String>.from((map['images'] as List)),
    );
  }
}
