class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final String description;

  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
  });

  static const List<Product> productList = [
    Product(
      id: 1,
      name: 'iPhone 15 Pro',
      image: 'assets/images/iphone.png',
      price: 999,
      description: 'Điện thoại cao cấp, thiết kế sang trọng, camera sắc nét.',
    ),
    Product(
      id: 2,
      name: 'Laptop Dell',
      image: 'assets/images/laptop.png',
      price: 1500,
      description: 'Laptop mạnh mẽ, phù hợp học tập, làm việc và giải trí.',
    ),
    Product(
      id: 3,
      name: 'Tablet',
      image: 'assets/images/tablet.png',
      price: 500,
      description: 'Máy tính bảng gọn nhẹ, thuận tiện học online và xem phim.',
    ),
    Product(
      id: 4,
      name: 'Smart Watch',
      image: 'assets/images/watch.png',
      price: 250,
      description: 'Đồng hồ thông minh hỗ trợ theo dõi sức khỏe hằng ngày.',
    ),
    Product(
      id: 5,
      name: 'Headphone',
      image: 'assets/images/headphone.png',
      price: 150,
      description: 'Tai nghe không dây âm thanh tốt, pin lâu, dễ sử dụng.',
    ),
    Product(
      id: 6,
      name: 'Camera',
      image: 'assets/images/camera.png',
      price: 700,
      description: 'Camera chất lượng cao, phù hợp chụp ảnh và quay video.',
    ),
  ];
}
