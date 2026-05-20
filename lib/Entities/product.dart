class Product {
  final int id;
  final String name;
  final String image;
  final double price;


  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });


  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id:    json['id'],
      name:  json['name'],
      image: json['image'],
      price: json['price'].toDouble(),
    );
  }


  Product copyWith({int? id, String? name, String? image, double? price}) {
    return Product(
      id:    id    ?? this.id,
      name:  name  ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
    );
  }


  Map<String, dynamic> toJson() => {
    'id':    id,
    'name':  name,
    'image': image,
    'price': price,
  };


  @override
  String toString() =>
      'Product(id: $id, name: $name, image: $image, price: ${price.toStringAsFixed(0)})';

  static List<Product> productList = [
    Product(id: 1, name: 'Laptop Dell',       image: 'dell.png',     price: 15000000),
    Product(id: 2, name: 'iPhone 15',          image: 'iphone.png',   price: 25000000),
    Product(id: 3, name: 'Samsung Galaxy',     image: 'samsung.png',  price: 12000000),
    Product(id: 4, name: 'Tai nghe Sony',      image: 'sony.png',     price: 2500000),
    Product(id: 5, name: 'Bàn phím Logitech',  image: 'logitech.png', price: 800000),
  ];
}