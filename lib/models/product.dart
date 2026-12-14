class Product {
  final String id, name, category, description, image, specs;
  final int price, stock;
  const Product({required this.id, required this.name, required this.category,
    required this.description, required this.image, required this.specs,
    required this.price, required this.stock});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as String, name: json['name'] as String,
    category: json['category'] as String, description: json['description'] as String,
    image: json['image'] as String, specs: json['specs'] as String,
    price: json['price'] as int, stock: json['stock'] as int);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'category': category,
    'description': description, 'image': image, 'specs': specs,
    'price': price, 'stock': stock};
}

String money(int price) {
  final digits = price.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length-i)%3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return '${buffer.toString()} TL';
}
