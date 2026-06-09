

class Product {

  int id;
  String name;
  String image;
  double price;


  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });


  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }


  static List<Product> productList = [
    Product(id: 1, name: "Laptop", image: "laptop.png", price: 1500),
    Product(id: 2, name: "Smartphone", image: "phone.png", price: 800),
    Product(id: 3, name: "Headphones", image: "headphones.png", price: 200),
  ];


  static void add(Product product) {
    productList.add(product);
  }


  static void edit(Product updatedProduct) {
    for (int i = 0; i < productList.length; i++) {
      if (productList[i].id == updatedProduct.id) {
        productList[i] = updatedProduct;
        break;
      }
    }
  }


  static Product? find(int id) {
    try {
      return productList.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }


  static List<Product> search(String keyword) {
    return productList
        .where((product) => product.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  
  static void increasePrice() {
    productList = productList
        .map((product) => Product(
      id: product.id,
      name: product.name,
      image: product.image,
      price: product.price * 1.10,
    ))
        .toList();
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, image: $image, price: $price)';
  }
}