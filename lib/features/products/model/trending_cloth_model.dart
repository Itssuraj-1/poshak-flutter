class TrendingClothModel {
  final String clothName;
  final String clothImage;
  final double rate;
  final double rating;
  final int ratingCount;
  bool isfaviorate;

  TrendingClothModel({
    required this.clothImage,
    required this.clothName,
    required this.rate,
    required this.rating,
    required this.ratingCount,
    this.isfaviorate = false,
  });
}
