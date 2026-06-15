class Furniture {
  final String title;
  final String image;
  final double price;
  final String description;
  final String brand;
  final String material;
  final String color;
  final String category;
  final String model3D;
  final String id;
  final double? weight;
  final double? maxWeight;
  final double? width;
  final double? height;
  final double? depth;
  final String? dimension;

   Furniture({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.description,
    required this.model3D,
    required this.brand,
    required this.material,
    required this.color,
    required this.category,
    this.width,
    this.height,
    this.depth,
    this.weight,
    this.maxWeight,
    this.dimension,
  });


  factory Furniture.fromJson(Map<String, dynamic> json) {
    return Furniture(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      brand: json['brand'] ?? '',
      material: json['material'] ?? '',
      color: json['color'] ?? '',
      category: json['category'] ?? '',
      model3D: json['model_3d'] ?? '',
      width: json['width']?.toDouble(),
      height: json['height']?.toDouble(),
      depth: json['depth']?.toDouble(),
      weight: json['weight']?.toDouble(),
      maxWeight: json['maxWeight']?.toDouble(),
      dimension: json['dimension'],
    );
  }
}