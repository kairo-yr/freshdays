enum Unit {
  kg,
  pcs,
  gm,
}

class Product {
  final String id;
  final String name;
  final String imagePath;

  // pricing
  final double price;       // total price shown
  final Unit unit;          // kg or pcs
  final int? packSize;      // e.g. 30 for eggs, null for fruits

  Product({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.unit,
    this.packSize,
  });

  /// Display-friendly price label
  String get priceLabel {
    if (packSize != null) {
      return '₹${price.toStringAsFixed(0)}/${packSize} ${unit.name}';
    }
    return '₹${price.toStringAsFixed(0)}/${unit.name}';
  }
}
