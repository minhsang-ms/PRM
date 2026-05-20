import 'Product.dart';

class ProductManager {
  // dùng chung danh sách tĩnh từ Product
  static List<Product> get products => Product.productList;


  static void add(Product product) {
    products.add(product);
    print('✅ Đã thêm: $product');
  }


  static void edit(Product updated) {
    final index = products.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      products[index] = updated;
      print('✏️ Đã sửa: $updated');
    } else {
      print('❌ Không tìm thấy id = ${updated.id}');
    }
  }


  static void delete(int id) {
    products.removeWhere((p) => p.id == id);
    print('🗑️ Đã xóa id = $id');
  }


  static List<Product> searchByName(String keyword) {
    return products
        .where((p) => p.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }


  static List<Product> searchByPriceRange(double min, double max) {
    return products
        .where((p) => p.price >= min && p.price <= max)
        .toList();
  }


  static Product? searchById(int id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }


  static Product? findMostExpensive() {
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.price > b.price ? a : b);
  }


  static Product? findCheapest() {
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.price < b.price ? a : b);
  }

  static List<Product> increasePrice() {
    return products.map((p) => p.copyWith(price: p.price * 1.1)).toList();
  }


  static List<Product> sortByPriceAsc() {
    return [...products]..sort((a, b) => a.price.compareTo(b.price));
  }


  static List<Product> sortByPriceDesc() {
    return [...products]..sort((a, b) => b.price.compareTo(a.price));
  }


  static List<Product> getAll() => List.unmodifiable(products);
}