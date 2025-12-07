class RecipeDetailsModel{
  final int id;
  final String title;
  final String image;
  final double rating;
  final String reviews;
  final String cookTime;
  bool isBookmarked;

  RecipeDetailsModel({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.cookTime,
    required this.isBookmarked,
  });

  factory RecipeDetailsModel.fromJson(Map<String, dynamic> json) {
    return RecipeDetailsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? '',
      cookTime: json['cook_time'] ?? '',
      isBookmarked: json['is_bookmarked'] ?? false,
    );
  }
}