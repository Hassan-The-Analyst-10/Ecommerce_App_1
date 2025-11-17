class Product {
  final String id;
  final String name;
  final double price;
  final String imagePath;
  final String brand;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.brand,
  });
}

const demoProducts = [
  Product(
    id: '1',
    name: 'Nike Air Force 1 Green',
    price: 120.0,
    imagePath: 'assets/images/shoe.jpg',
    brand: 'Nike',
  ),
  Product(
    id: '2',
    name: 'Classic White Sneaker',
    price: 80.0,
    imagePath: 'assets/images/shoe2.jpg',
    brand: 'Urban',
  ),
  Product(
    id: '3',
    name: 'Sports Runner',
    price: 95.0,
    imagePath: 'assets/images/shoes2.jpg',
    brand: 'RunnerX',
  ),
];
