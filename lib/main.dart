import 'Entities/Product.dart';
import 'Entities/ProductManager.dart';

void main() {
  // 1. Hiển thị tất cả
  print('=== ALL PRODUCTS ===');
  ProductManager.getAll().forEach(print);

  // 2. ADD
  print('\n=== ADD ===');
  ProductManager.add(Product(id: 6, name: 'Chuột Razer', image: 'razer.png', price: 1200000));

  // 3. EDIT
  print('\n=== EDIT id=1 ===');
  ProductManager.edit(Product(id: 1, name: 'Laptop Dell XPS', image: 'dell_xps.png', price: 18000000));

  // 4. SEARCH theo tên
  print('\n=== SEARCH "samsung" ===');
  ProductManager.searchByName('samsung').forEach(print);

  // 5. SEARCH theo khoảng giá
  print('\n=== SEARCH 1tr - 3tr ===');
  ProductManager.searchByPriceRange(1000000, 3000000).forEach(print);

  // 6. SEARCH theo id
  print('\n=== SEARCH id=3 ===');
  print(ProductManager.searchById(3));

  // 7. FIND đắt nhất / rẻ nhất
  print('\n=== FIND ===');
  print('Đắt nhất : ${ProductManager.findMostExpensive()}');
  print('Rẻ nhất  : ${ProductManager.findCheapest()}');

  // 8. INCREASE PRICE +10%
  print('\n=== INCREASE PRICE +10% ===');
  ProductManager.increasePrice().forEach(print);

  // 9. Factory từ JSON
  print('\n=== FROM JSON ===');
  final p = Product.fromJson({
    'id': 7, 'name': 'iPad Pro', 'image': 'ipad.png', 'price': 22000000
  });
  print(p);

  // 10. SORT
  print('\n=== SORT GIÁ TĂNG DẦN ===');
  ProductManager.sortByPriceAsc().forEach(print);

  // 11. DELETE
  print('\n=== DELETE id=2 ===');
  ProductManager.delete(2);
  ProductManager.getAll().forEach(print);
}