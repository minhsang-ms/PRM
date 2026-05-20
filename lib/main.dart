import 'Entities/product.dart';

void main() {
  print("Danh sách sản phẩm ban đầu:");
  Product.productList.forEach((p) => print(p));


  Product.add(Product(id: 4, name: "Tablet", image: "tablet.png", price: 500));
  print("\nSau khi thêm sản phẩm:");
  Product.productList.forEach((p) => print(p));


  Product.edit(Product(id: 2, name: "Smartphone X", image: "phone_x.png", price: 900));
  print("\nSau khi chỉnh sửa sản phẩm id 2:");
  Product.productList.forEach((p) => print(p));


  var productFound = Product.find(3);
  print("\nTìm sản phẩm id 3:");
  print(productFound ?? "Sản phẩm không tồn tại");


  var searchResults = Product.search("phone");
  print("\nTìm sản phẩm chứa 'phone':");
  searchResults.forEach((p) => print(p));


  Product.increasePrice();
  print("\nSau khi tăng giá 10%:");
  Product.productList.forEach((p) => print(p));


  var json = {'id': 5, 'name': 'Monitor', 'image': 'monitor.png', 'price': 300};
  var newProduct = Product.fromJson(json);
  print("\nSản phẩm tạo từ JSON:");
  print(newProduct);
}