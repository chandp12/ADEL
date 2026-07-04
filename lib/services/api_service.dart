import 'package:petshop_app/models/product_model.dart';

class ApiService {
  ApiService._internal();

  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'Royal Canin Kucing',
      description: 'Makanan premium kucing dengan nutrisi seimbang untuk bulu yang lembut dan energi optimal.',
      price: 85000,
      category: 'Makanan Kucing',
      stock: 12,
      ownerName: 'Budi Petshop',
      imageUrl: 'https://images.unsplash.com/photo-1518717758536-85ae29035b6d?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: 'p2',
      name: 'Makanan Anjing Puppy',
      description: 'Formula khusus puppy untuk pertumbuhan sehat dan rasa yang disukai anjing kecil.',
      price: 95000,
      category: 'Makanan Anjing',
      stock: 20,
      ownerName: 'Sari Petshop',
      imageUrl: 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: 'p3',
      name: 'Shampoo Perawatan Kucing',
      description: 'Shampoo lembut untuk membersihkan dan merawat bulu kucing tanpa membuat kulit kering.',
      price: 60000,
      category: 'Perawatan',
      stock: 8,
      ownerName: 'Petshop Center',
      imageUrl: 'https://images.unsplash.com/photo-1516972810927-80185027ca84?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  Future<List<Product>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List<Product>.from(_products);
  }

  Future<Product> addProduct(Product product) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _products.add(product);
    return product;
  }

  Future<Product> updateProduct(Product product) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final index = _products.indexWhere((item) => item.id == product.id);
    if (index >= 0) {
      _products[index] = product;
    }
    return product;
  }

  Future<void> deleteProduct(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _products.removeWhere((item) => item.id == id);
  }
}
