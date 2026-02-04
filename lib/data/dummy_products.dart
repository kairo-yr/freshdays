import '../models/product.dart';

final List<Product> dummyProducts = [
  Product(
    id: 'p1',
    name: 'Watermelon',
    imagePath: 'assets/images/w.jpeg',
    price: 40,
    unit: Unit.kg,
  ),
  Product(
    id: 'p2',
    name: 'Mushrooms',
    imagePath: 'assets/images/mush.webp',
    price: 80,
    unit: Unit.gm,
    packSize: 200,
  ),
  Product(
    id: 'p3',
    name: 'Eggs',
    imagePath: 'assets/images/eggs.webp',
    price: 269,
    unit: Unit.pcs,
    packSize: 30,
  ),
];
