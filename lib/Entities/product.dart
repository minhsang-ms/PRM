// lib/Entities/product.dart

class Product {
  // Thuộc tính
  int id;
  String name;
  String image;
  double price;

  // Constructor
  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  // Factory method: tạo Product từ JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }

  // Danh sách tĩnh sản phẩm mặc định
  static List<Product> productList = [
    Product(id: 1, name: "Laptop", image: "laptop.png", price: 1500),
    Product(id: 2, name: "Smartphone", image: "phone.png", price: 800),
    Product(id: 3, name: "Headphones", image: "headphones.png", price: 200),
  ];

  // Thêm sản phẩm
  static void add(Product product) {
    productList.add(product);
  }

  // Chỉnh sửa sản phẩm theo id
  static void edit(Product updatedProduct) {
    for (int i = 0; i < productList.length; i++) {
      if (productList[i].id == updatedProduct.id) {
        productList[i] = updatedProduct;
        break;
      }
    }
  }

  // Tìm sản phẩm theo id (nullable)
  static Product? find(int id) {
    try {
      return productList.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Tìm sản phẩm theo tên (search)
  static List<Product> search(String keyword) {
    return productList
        .where((product) => product.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  // Tăng giá 10% cho tất cả sản phẩm (sử dụng map declarative)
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