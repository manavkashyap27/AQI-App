class Plant {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String pollutantType;
  final String? category;
  final String? careLevel;
  final String? lightNeeds;
  final String? waterNeeds;

  Plant({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.pollutantType,
    this.category,
    this.careLevel,
    this.lightNeeds,
    this.waterNeeds,
  });
} 